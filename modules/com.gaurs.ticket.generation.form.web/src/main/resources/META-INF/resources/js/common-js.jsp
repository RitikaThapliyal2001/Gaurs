<portlet:resourceURL var="ticketGenerationAppUrl" id="/ticket/generation/app"></portlet:resourceURL>
<portlet:resourceURL var="ticketDetailGettingURL" id="/ticket/detail/getting"></portlet:resourceURL>
<portlet:resourceURL var="ticketUpdateDataURL" id="/ticket/update/Data"></portlet:resourceURL>
<portlet:resourceURL var="gettingDistinctCategory" id="/getting/distinct/Data"></portlet:resourceURL>
<portlet:resourceURL var="searchTicketsURL" id="/getting/search/Data"></portlet:resourceURL>
<portlet:resourceURL var="filterTicketCalenderGettingURL" id="/filter/ticket/calender/search/Data"></portlet:resourceURL>

<% if(friendlyURL.equals("ticket-generation")){ %>   

<script>
 
	$(document).on('submit', '#ticketForm', function(event) {
	    event.preventDefault();
	 
	    if (!this.checkValidity()) {
	        return;
	    }
	 
	    ticketGeneration();
	});

  function ticketGeneration() {
      var applicantName = $("#name").val().trim();
      var emailTicket = $("#emailTicket").val().trim();
      var departmentName = $("#department").val();
      var description = $("#ticketTitle").val().trim();
      var referenceNumber = $("#reference_number").val().trim();
      
      $.ajax({
          type: "POST",
          url: "${ticketGenerationAppUrl}",
          data: {
              "<portlet:namespace/>applicantName": applicantName,
              "<portlet:namespace/>emailTicket": emailTicket,
              "<portlet:namespace/>departmentName": departmentName,
              "<portlet:namespace/>description": description,
              "<portlet:namespace/>referenceNumber": referenceNumber,
          },

          success: function (data) {
              var parsedData = JSON.parse(data);
              var nameofDepartment = parsedData.departmentName;
              var reference_Number = parsedData.referenceNumber;
              var nameofApplicant = parsedData.applicantName;
              $(".popup-item #applicant_name").text(nameofApplicant);
              $(".popup-item #department_name").text(nameofDepartment);
              $(".popup-item #reference_number").text(reference_Number);
             
              $('#successPopup').addClass('show');

              resetFields();
          },
          error: function (data) { },
      });
  }
  
	  function resetFields() {
	      $("#name").val('');
	      $("#emailTicket").val('');
	      $("#department").val('');
	      $("#ticketTitle").val('');
	  }
	  
	  $(document).on('click', '#closePopup', function() {
		    $('#successPopup').removeClass('show');
		});
	  
	  $(document).on('input', '#ticketTitle', function() {
		    var maxLength = 255;
		    var currentLength = $(this).val().length;
		    var remaining = maxLength - currentLength;
		    $('#charCount').text(remaining);

		    if (remaining < 0) {
		        $(this).val($(this).val().substring(0, maxLength));
		        $('#charCount').text(0);
		    }
		});


	
 </script>

  <%}%>
  
   <%if(friendlyURL.equals("ticket-admin")){ %>
   
        <Script>
        
        $(document).ready(function () {
        	populateFilters();
            ticketDetailGetting();
        });
                                

     let currentPage = 1;
     let totalPages = 1;

     function ticketDetailGetting() {
         $.ajax({
             type: "POST",
             url: "${ticketDetailGettingURL}",
             data: {
                 "<portlet:namespace/>page": currentPage,
             },
             success: function (response) {
                 var parsedData = JSON.parse(response);

                 $("#dataTable").empty();
                 let startEntry = (currentPage - 1) * 5 + 1; // Assuming 5 entries per page
                 let endEntry = startEntry + parsedData.jsonAray.length - 1;
                 let totalEntries = parsedData.totalEntries; // Get total entries from backend


                 if (parsedData.jsonAray.length === 0) {
                	 startEntry=0;
                     // No data found case
                 	$("#dataTable").append(`<div class="recent-ticket-list text-center">
                             <svg width="400" height="560" viewBox="0 0 123 104" fill="none"
                                 xmlns="http://www.w3.org/2000/svg">
                                 <path
                                     d="M2.99976 18.68H6.28976V10.53C6.29302 9.74786 6.60161 8.99792 7.14976 8.44C7.70938 7.87967 8.46785 7.56334 9.25976 7.56H12.4898V3C12.4898 2.20435 12.8058 1.44129 13.3684 0.87868C13.9311 0.31607 14.6941 0 15.4898 0L51.7098 0C52.5054 0 53.2685 0.31607 53.8311 0.87868C54.3937 1.44129 54.7098 2.20435 54.7098 3V7.56H102.87C103.657 7.56331 104.411 7.87577 104.97 8.43C105.524 8.98878 105.836 9.74298 105.84 10.53V18.67H109.18C109.975 18.67 110.738 18.9861 111.301 19.5487C111.864 20.1113 112.18 20.8744 112.18 21.67C112.175 21.8646 112.155 22.0585 112.12 22.25L108.93 45.69C112.884 48.347 116.185 51.866 118.584 55.9823C120.983 60.0987 122.418 64.7053 122.78 69.4558C123.142 74.2064 122.423 78.9772 120.676 83.4098C118.929 87.8424 116.2 91.8213 112.695 95.0473C109.189 98.2734 104.997 100.663 100.435 102.036C95.8726 103.409 91.0585 103.73 86.3544 102.974C81.6503 102.219 77.1786 100.407 73.2755 97.6751C69.3724 94.9429 66.1395 91.3615 63.8198 87.2H13.9998C13.0009 87.2011 12.0118 87.0039 11.0898 86.62C10.1534 86.247 9.29782 85.697 8.56976 85C7.8649 84.2944 7.29248 83.4679 6.87976 82.56C6.45091 81.6379 6.17723 80.6513 6.06976 79.64L-0.000236336 22C-0.0843257 21.2098 0.148534 20.4185 0.647235 19.7998C1.14594 19.1812 1.86973 18.7856 2.65976 18.7H2.96976L2.99976 18.68ZM98.3898 58.31H98.2298L94.1498 62.39L91.3498 65.19L84.4798 58.31C84.1811 58.0198 83.7812 57.8575 83.3648 57.8575C82.9484 57.8575 82.5484 58.0198 82.2498 58.31L77.9298 62.63C77.6379 62.9257 77.4742 63.3245 77.4742 63.74C77.4742 64.1555 77.6379 64.5543 77.9298 64.85L84.8098 71.73L77.9298 78.6C77.6372 78.8974 77.4733 79.2978 77.4733 79.715C77.4733 80.1322 77.6372 80.5326 77.9298 80.83L82.2598 85.15C82.5555 85.4419 82.9543 85.6056 83.3698 85.6056C83.7853 85.6056 84.1841 85.4419 84.4798 85.15L91.3498 78.27L93.2598 80.18L97.4898 84.41L98.2298 85.15C98.5255 85.4419 98.9242 85.6056 99.3398 85.6056C99.7553 85.6056 100.154 85.4419 100.45 85.15L104.78 81C105.044 80.7295 105.204 80.3734 105.23 79.9958C105.255 79.6182 105.145 79.2438 104.92 78.94H104.78L100.7 74.86L97.8998 72.07L99.8098 70L104 65.74L104.74 65C105.032 64.7043 105.195 64.3055 105.195 63.89C105.195 63.4745 105.032 63.0757 104.74 62.78L100.41 58.45C100.139 58.1853 99.7832 58.0258 99.4056 58.0001C99.028 57.9745 98.6536 58.0843 98.3498 58.31H98.3898ZM103.29 42.7L105.74 24.64H6.26976L11.9998 79C12.0357 79.3445 12.1234 79.6816 12.2598 80C12.3856 80.2887 12.5616 80.5528 12.7798 80.78C12.9423 80.939 13.132 81.0677 13.3398 81.16C13.5378 81.2347 13.7481 81.272 13.9598 81.27H61.2598C59.4864 75.5644 59.3708 69.4724 60.9262 63.7036C62.4816 57.9348 65.6442 52.7267 70.0454 48.686C74.4466 44.6452 79.9054 41.9382 85.7858 40.8802C91.6661 39.8222 97.7261 40.4567 103.26 42.71L103.29 42.7ZM12.2298 13.51V18.66L99.8698 17.73V13.51H51.7098C50.9141 13.51 50.1511 13.1939 49.5884 12.6313C49.0258 12.0687 48.7098 11.3056 48.7098 10.51V6H18.4298V10.59C18.4298 11.3856 18.1137 12.1487 17.5511 12.7113C16.9885 13.2739 16.2254 13.59 15.4298 13.59L12.2298 13.51Z"
                                     fill="#EFEFEF"></path>
                             </svg>
                             <p class="recent-heading">No Tickets Data found</p>
                         </div>`); 
                 } else {

                 	$.each(parsedData.jsonAray, function (index, entry) {
                 	    if (entry.dueDate) {
                 	        var dateTimeString = entry.dueDate;
                 	        var onlyDate = dateTimeString.substring(0, 10);
                 	    }
                 	    if (entry.createdDate) {
                 	        var dateTime = entry.createdDate;
                 	        var createDate = dateTime.substring(0, 10);
                 	        
                 	       var today = new Date().toISOString().substring(0, 10);
                 	       var isOverdue = onlyDate < today;
                 	    }


                 	    var priorityClass = "";
                 	    if (entry.priority === "Low") {
                 	        priorityClass = "low";
                 	    } else if (entry.priority === "Normal") {
                 	        priorityClass = "normal";
                 	    } else if (entry.priority === "High") {
                 	        priorityClass = "high";
                 	    } else if (entry.priority === "Open") {
                 	        priorityClass = "open";
                 	    }

                 	    // **Dynamically Generating "Assigned To" Options**
                 	    var assignedOptions = "<option value='' " + (!entry.assignedTo ? 'selected' : '') + ">Please Select</option>";
                 	    
                 	    $.each(parsedData.userNames, function(index, user) {
                 	        assignedOptions += "<option value='" + user.name + "' " + (entry.assignedTo == user.name ? 'selected' : '') + ">" + user.name + "</option>";
                 	    });

                 	    var newCard = "<div class='task-card " + priorityClass + "' id='taskCard'>" +
                 	        "<div class='task-left'>" +
                 	        "<div class='user-info'>" +
                 	        "<span class='user-name'>" + entry.nameOfApplicant + "</span> <span class='user-id'>#" + entry.referenceNumber + "</span>" +
                 	        "<span class='department'><strong>Department :</strong> " + entry.departmentName + "</span>" +
                 	        "</div>" +
                 	        "<div class='task-details'>" +
                 	        "<span class='task-title'>Description" + (isOverdue ? " <span class='overdue-label' style='color: red; font-weight: bold;'>Overdue</span>" : "") + "</span>" +
                 	        "<p>" + entry.description + "</p>" +
                 	        "</div>" +
                 	        "</div>" +
                 	        "<div class='task-right'>" +
                 	        "<div class='dates'>" +
                 	        "<span><strong>Created Date :</strong> " + createDate + "</span>" +
                 	        "<p class='mb-0 due-date'><strong>Due Date:</strong> \
                 	            <input type='date' value='" + onlyDate + "' onchange=\"ticketUpdateData('" + entry.id + "', 'dueDate', this.value)\"/> \
                 	        </p>" +
                 	        "</div>" +
                 	        "<div class='controls'>" +
                 	        "<div class='boxes'>" +
                 	        "<label for='priority'><strong>Priority :</strong></label>" +
                 	        "<select id='mySelect' onchange=\"ticketUpdateData('" + entry.id + "', 'priority', this.value);changeBackgroundColor(this,this.value);\" class='select-box'>" +
                 	        "<option " + (entry.priority == 'Low' ? 'selected' : '') + ">Low</option>" +
                 	        "<option " + (entry.priority == 'Normal' ? 'selected' : '') + ">Normal</option>" +
                 	        "<option " + (entry.priority == 'High' ? 'selected' : '') + ">High</option>" +
                 	        "</select>" +
                 	        "<label for='status1' class='mr-2'><strong>Ticket Status :</strong></label>" +
                 	        "<select id='status1' onchange=\"ticketUpdateData('" + entry.id + "', 'ticketStatus', this.value)\" class='dropdown status-dropdown'>" +
                 	        "<option " + (entry.ticketStatus == 'Open' ? 'selected' : '') + ">Open</option>" +
                 	        "<option " + (entry.ticketStatus == 'In Progress' ? 'selected' : '') + ">In Progress</option>" +
                 	        "<option " + (entry.ticketStatus == 'Resolved' ? 'selected' : '') + ">Resolved</option>" +
                 	        "<option " + (entry.ticketStatus == 'Closed' ? 'selected' : '') + ">Closed</option>" +
                 	        "</select>" +
                 	        "</div>" +
                 	        "</div>" +
                 	        "<div class='assigned-box'>" +
                 	        "<label for='assigned1' class='mr-2'><strong>Assigned To :</strong></label>" +
                 	        "<select id='assigned1' onchange=\"ticketUpdateData('" + entry.id + "', 'assignedTo', this.value)\" class='dropdown assigned-dropdown'>" +
                 	        assignedOptions + 
                 	        "</select>" +
                 	        "</div>" +
                 	        "</div>" +
                 	        "</div>";

                 	    $("#dataTable").append(newCard);
                 	    var selectBox = $("#dataTable").find(".task-card:last .select-box");
                 	    changeBackgroundColor(selectBox[0], entry.priority);
                 	});

                 }
                 
                 totalPages = parsedData.totalPages;  // Set the total pages from the backend

                 $("#entryCount").empty();
                 $("#entryCount").html("<p class='dt-info px-0'>Showing " + startEntry + " to " + endEntry + " of " + totalEntries + " entries</p>");

                 // Display pagination controls
                 updatePaginationControls();
             },
             error: function (xhr) {
             }
         });
     }
     
     let currentPage2 = 1;
     let totalPages2 = 1;
     
     $(document).on("change", "#status", function () {
    	    currentPage2 = 1;
    	    filterTicketCalenderGetting();
    	});

     function filterTicketCalenderGetting() {
            let dateRange = $("#status").val(); // Get selected date range
    	    let startDate = "";
    	    let endDate = "";

    	    let today = new Date();
    	    let firstDayOfMonth = new Date(today.getFullYear(), today.getMonth(), 1);
    	    let lastDayOfLastMonth = new Date(today.getFullYear(), today.getMonth(), 0);
    	    
    	    if (dateRange === "this_month") {
    	        startDate = firstDayOfMonth.toLocaleDateString('en-CA'); 
    	        endDate = today.toLocaleDateString('en-CA'); 
    	    } else if (dateRange === "last_month") {
    	        startDate = new Date(today.getFullYear(), today.getMonth() - 1, 1).toLocaleDateString('en-CA'); 
    	        endDate = lastDayOfLastMonth.toLocaleDateString('en-CA'); 
    	    } else if (dateRange === "last_three_months") {
    	        startDate = new Date(today.getFullYear(), today.getMonth() - 2, 1).toLocaleDateString('en-CA'); 
    	        endDate = today.toLocaleDateString('en-CA'); 
    	    } else if (dateRange === "last_Six_months") {
    	        startDate = new Date(today.getFullYear(), today.getMonth() - 5, 1).toLocaleDateString('en-CA'); 
    	        endDate = today.toLocaleDateString('en-CA'); 
    	    } else if (dateRange === "last_One_Year") {
    	        startDate = new Date(today.getFullYear() - 1, today.getMonth(), 1).toLocaleDateString('en-CA'); 
    	        endDate = today.toLocaleDateString('en-CA'); 
    	    }


         $.ajax({
             type: "POST",
             url: "${filterTicketCalenderGettingURL}",
             data: {
                 "<portlet:namespace/>page": currentPage2,
                 "<portlet:namespace/>startDate": startDate, 
                 "<portlet:namespace/>endDate": endDate
             },
             success: function (response) {
                 var parsedData = JSON.parse(response);

                 $("#dataTable").empty();
                 let startEntry = (currentPage2 - 1) * 5 + 1; // Assuming 5 entries per page
                 let endEntry = startEntry + parsedData.jsonAray.length - 1;
                 let totalEntries = parsedData.totalEntries; // Get total entries from backend


                 if (parsedData.jsonAray.length === 0) {
                	 startEntry=0;
                     // No data found case
                 	$("#dataTable").append(`<div class="recent-ticket-list text-center">
                             <svg width="400" height="560" viewBox="0 0 123 104" fill="none"
                                 xmlns="http://www.w3.org/2000/svg">
                                 <path
                                     d="M2.99976 18.68H6.28976V10.53C6.29302 9.74786 6.60161 8.99792 7.14976 8.44C7.70938 7.87967 8.46785 7.56334 9.25976 7.56H12.4898V3C12.4898 2.20435 12.8058 1.44129 13.3684 0.87868C13.9311 0.31607 14.6941 0 15.4898 0L51.7098 0C52.5054 0 53.2685 0.31607 53.8311 0.87868C54.3937 1.44129 54.7098 2.20435 54.7098 3V7.56H102.87C103.657 7.56331 104.411 7.87577 104.97 8.43C105.524 8.98878 105.836 9.74298 105.84 10.53V18.67H109.18C109.975 18.67 110.738 18.9861 111.301 19.5487C111.864 20.1113 112.18 20.8744 112.18 21.67C112.175 21.8646 112.155 22.0585 112.12 22.25L108.93 45.69C112.884 48.347 116.185 51.866 118.584 55.9823C120.983 60.0987 122.418 64.7053 122.78 69.4558C123.142 74.2064 122.423 78.9772 120.676 83.4098C118.929 87.8424 116.2 91.8213 112.695 95.0473C109.189 98.2734 104.997 100.663 100.435 102.036C95.8726 103.409 91.0585 103.73 86.3544 102.974C81.6503 102.219 77.1786 100.407 73.2755 97.6751C69.3724 94.9429 66.1395 91.3615 63.8198 87.2H13.9998C13.0009 87.2011 12.0118 87.0039 11.0898 86.62C10.1534 86.247 9.29782 85.697 8.56976 85C7.8649 84.2944 7.29248 83.4679 6.87976 82.56C6.45091 81.6379 6.17723 80.6513 6.06976 79.64L-0.000236336 22C-0.0843257 21.2098 0.148534 20.4185 0.647235 19.7998C1.14594 19.1812 1.86973 18.7856 2.65976 18.7H2.96976L2.99976 18.68ZM98.3898 58.31H98.2298L94.1498 62.39L91.3498 65.19L84.4798 58.31C84.1811 58.0198 83.7812 57.8575 83.3648 57.8575C82.9484 57.8575 82.5484 58.0198 82.2498 58.31L77.9298 62.63C77.6379 62.9257 77.4742 63.3245 77.4742 63.74C77.4742 64.1555 77.6379 64.5543 77.9298 64.85L84.8098 71.73L77.9298 78.6C77.6372 78.8974 77.4733 79.2978 77.4733 79.715C77.4733 80.1322 77.6372 80.5326 77.9298 80.83L82.2598 85.15C82.5555 85.4419 82.9543 85.6056 83.3698 85.6056C83.7853 85.6056 84.1841 85.4419 84.4798 85.15L91.3498 78.27L93.2598 80.18L97.4898 84.41L98.2298 85.15C98.5255 85.4419 98.9242 85.6056 99.3398 85.6056C99.7553 85.6056 100.154 85.4419 100.45 85.15L104.78 81C105.044 80.7295 105.204 80.3734 105.23 79.9958C105.255 79.6182 105.145 79.2438 104.92 78.94H104.78L100.7 74.86L97.8998 72.07L99.8098 70L104 65.74L104.74 65C105.032 64.7043 105.195 64.3055 105.195 63.89C105.195 63.4745 105.032 63.0757 104.74 62.78L100.41 58.45C100.139 58.1853 99.7832 58.0258 99.4056 58.0001C99.028 57.9745 98.6536 58.0843 98.3498 58.31H98.3898ZM103.29 42.7L105.74 24.64H6.26976L11.9998 79C12.0357 79.3445 12.1234 79.6816 12.2598 80C12.3856 80.2887 12.5616 80.5528 12.7798 80.78C12.9423 80.939 13.132 81.0677 13.3398 81.16C13.5378 81.2347 13.7481 81.272 13.9598 81.27H61.2598C59.4864 75.5644 59.3708 69.4724 60.9262 63.7036C62.4816 57.9348 65.6442 52.7267 70.0454 48.686C74.4466 44.6452 79.9054 41.9382 85.7858 40.8802C91.6661 39.8222 97.7261 40.4567 103.26 42.71L103.29 42.7ZM12.2298 13.51V18.66L99.8698 17.73V13.51H51.7098C50.9141 13.51 50.1511 13.1939 49.5884 12.6313C49.0258 12.0687 48.7098 11.3056 48.7098 10.51V6H18.4298V10.59C18.4298 11.3856 18.1137 12.1487 17.5511 12.7113C16.9885 13.2739 16.2254 13.59 15.4298 13.59L12.2298 13.51Z"
                                     fill="#EFEFEF"></path>
                             </svg>
                             <p class="recent-heading">No Tickets Data found</p>
                         </div>`); 
                 } else {

                 	$.each(parsedData.jsonAray, function (index, entry) {
                 	    if (entry.dueDate) {
                 	        var dateTimeString = entry.dueDate;
                 	        var onlyDate = dateTimeString.substring(0, 10);
                 	    }
                 	    if (entry.createdDate) {
                 	        var dateTime = entry.createdDate;
                 	        var createDate = dateTime.substring(0, 10);
                 	        
                 	        var today = new Date().toISOString().substring(0, 10);
                 	        var isOverdue = onlyDate < today;
                 	    }


                 	    var priorityClass = "";
                 	    if (entry.priority === "Low") {
                 	        priorityClass = "low";
                 	    } else if (entry.priority === "Normal") {
                 	        priorityClass = "normal";
                 	    } else if (entry.priority === "High") {
                 	        priorityClass = "high";
                 	    } else if (entry.priority === "Open") {
                 	        priorityClass = "open";
                 	    }

                 	    // **Dynamically Generating "Assigned To" Options**
                 	    var assignedOptions = "<option value='' " + (!entry.assignedTo ? 'selected' : '') + ">Please Select</option>";
                 	    
                 	    $.each(parsedData.userNames, function(index, user) {
                 	        assignedOptions += "<option value='" + user.name + "' " + (entry.assignedTo == user.name ? 'selected' : '') + ">" + user.name + "</option>";
                 	    });

                 	    var newCard = "<div class='task-card " + priorityClass + "' id='taskCard'>" +
                 	        "<div class='task-left'>" +
                 	        "<div class='user-info'>" +
                 	        "<span class='user-name'>" + entry.nameOfApplicant + "</span> <span class='user-id'>#" + entry.referenceNumber + "</span>" +
                 	        "<span class='department'><strong>Department :</strong> " + entry.departmentName + "</span>" +
                 	        "</div>" +
                 	        "<div class='task-details'>" +
                 	        "<span class='task-title'>Description" + (isOverdue ? " <span class='overdue-label' style='color: red; font-weight: bold;'>Overdue</span>" : "") + "</span>" +
                	        "<p>" + entry.description + "</p>" +
                 	        "</div>" +
                 	        "</div>" +
                 	        "<div class='task-right'>" +
                 	        "<div class='dates'>" +
                 	        "<span><strong>Created Date :</strong> " + createDate + "</span>" +
                 	        "<p class='mb-0 due-date'><strong>Due Date:</strong> \
                 	            <input type='date' value='" + onlyDate + "' onchange=\"ticketUpdateData('" + entry.id + "', 'dueDate', this.value)\"/> \
                 	        </p>" +
                 	        "</div>" +
                 	        "<div class='controls'>" +
                 	        "<div class='boxes'>" +
                 	        "<label for='priority'><strong>Priority :</strong></label>" +
                 	        "<select id='mySelect' onchange=\"ticketUpdateData('" + entry.id + "', 'priority', this.value);changeBackgroundColor(this,this.value);\" class='select-box'>" +
                 	        "<option " + (entry.priority == 'Low' ? 'selected' : '') + ">Low</option>" +
                 	        "<option " + (entry.priority == 'Normal' ? 'selected' : '') + ">Normal</option>" +
                 	        "<option " + (entry.priority == 'High' ? 'selected' : '') + ">High</option>" +
                 	        "</select>" +
                 	        "<label for='status1' class='mr-2'><strong>Ticket Status :</strong></label>" +
                 	        "<select id='status1' onchange=\"ticketUpdateData('" + entry.id + "', 'ticketStatus', this.value)\" class='dropdown status-dropdown'>" +
                 	        "<option " + (entry.ticketStatus == 'Open' ? 'selected' : '') + ">Open</option>" +
                 	        "<option " + (entry.ticketStatus == 'In Progress' ? 'selected' : '') + ">In Progress</option>" +
                 	        "<option " + (entry.ticketStatus == 'Resolved' ? 'selected' : '') + ">Resolved</option>" +
                 	        "<option " + (entry.ticketStatus == 'Closed' ? 'selected' : '') + ">Closed</option>" +
                 	        "</select>" +
                 	        "</div>" +
                 	        "</div>" +
                 	        "<div class='assigned-box'>" +
                 	        "<label for='assigned1' class='mr-2'><strong>Assigned To :</strong></label>" +
                 	        "<select id='assigned1' onchange=\"ticketUpdateData('" + entry.id + "', 'assignedTo', this.value)\" class='dropdown assigned-dropdown'>" +
                 	        assignedOptions + 
                 	        "</select>" +
                 	        "</div>" +
                 	        "</div>" +
                 	        "</div>";

                 	    $("#dataTable").append(newCard);
                 	    var selectBox = $("#dataTable").find(".task-card:last .select-box");
                 	    changeBackgroundColor(selectBox[0], entry.priority);
                 	});

                 }
                 
                 totalPages2 = parsedData.totalPages;  // Set the total pages from the backend

                 $("#entryCount").empty();
                 $("#entryCount").html("<p class='dt-info px-0'>Showing " + startEntry + " to " + endEntry + " of " + totalEntries + " entries</p>");

                 // Display pagination controls
                 updatePaginationControls2();
             },
             error: function (xhr) {
             }
         });
     }
     
     function updatePaginationControls2() {
         $("#pagination").empty(); // Clear existing buttons

         // "Previous" Button
         if (currentPage2 > 1) {
             let newPageCount = currentPage2 - 1;
             var prevButton = $(
                `<button class="dt-paging-button mr-0">
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M15 18l-6-6 6-6"></path>
                </svg>
                Previous
            </button>`

             );
             prevButton.on("click", function () {
                 changePage2(newPageCount);
             });
             $("#pagination").append(prevButton);
         }

         // "Next" Button
         if (currentPage2 < totalPages2) {
             let newPageCount = currentPage2 + 1;
             var nextButton = $(
                `<button class="dt-paging-button mr-0">
                Next
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M9 18l6-6-6-6"></path>
                </svg>
            </button>`
             
             );
             nextButton.on("click", function () {
                 changePage2(newPageCount);
             });
             $("#pagination").append(nextButton);
         }
     }

     function changePage2(page) {
         currentPage2 = page;
         filterTicketCalenderGetting();  // Reload data for the new page
     }
     
     function updatePaginationControls() {
    $("#pagination").empty(); // Clear existing buttons

    // "Previous" Button
    if (currentPage > 1) {
        let newPageCount = currentPage - 1;
        var prevButton = $(
            `<button class="dt-paging-button mr-0">
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M15 18l-6-6 6-6"></path>
                </svg>
                Previous
            </button>`
        );
        prevButton.on("click", function () {
            changePage(newPageCount);
        });
        $("#pagination").append(prevButton);
    }

    // "Next" Button
    if (currentPage < totalPages) {
        let newPageCount = currentPage + 1;
        var nextButton = $(
            `<button class="dt-paging-button mr-0">
                Next
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M9 18l6-6-6-6"></path>
                </svg>
            </button>`
        );
        nextButton.on("click", function () {
            changePage(newPageCount);
        });
        $("#pagination").append(nextButton);
    }
}

     function changePage(page) {
         currentPage = page;
         ticketDetailGetting();  // Reload data for the new page
     }

     function populateFilters() {
 	    $.ajax({
 	        type: "POST",
 	        url: "${gettingDistinctCategory}",  
 	        success: function (data) {
 	            let response = jQuery.parseJSON(data);
 	            let distinctData = response.data;  

 	            // Dropdown Mapping
 	            let fieldToSelectId = {
 	                "departmentName": "departmentFilter",
 	                "priority": "priorityFilter",
 	                "ticketStatus": "statusFilter",
 	                "assignedTo": "assignedToFilter",
 	                "referenceNumber": "ticketIdFilter",
 	                "nameOfApplicant": "userNameFilter"
 	            };

 	            // Loop through each field and populate the respective dropdown
 	            $.each(fieldToSelectId, function (fieldName, selectId) {
 	                let $select = $("#" + selectId);
 	                $select.empty().append("<option value=''>Please Select</option>");

 	                if (distinctData[fieldName]) {
 	                    $.each(distinctData[fieldName], function (index, value) {
 	                        $select.append("<option value='" + value.trim() + "'>" + value.trim() + "</option>");
 	                    });
 	                }
 	            });

 	        },
 	        error: function () {
 	        }
 	    });
 	}
     
     let currentPage1 = 1;
     let totalPages1 = 1;

     function searchTickets() {
         let user = $('#userNameFilter').val();
         let dept = $('#departmentFilter').val();
         let priority = $('#priorityFilter').val();
         let status = $('#statusFilter').val();
         let assigned = $('#assignedToFilter').val();
         let ticketId = $('#ticketIdFilter').val();

         $.ajax({
             type: "POST",
             url: "${searchTicketsURL}",
             data: {
                 "<portlet:namespace/>userName": user,
                 "<portlet:namespace/>department": dept,
                 "<portlet:namespace/>priority": priority,
                 "<portlet:namespace/>status": status,
                 "<portlet:namespace/>assignedTo": assigned,
                 "<portlet:namespace/>ticketId": ticketId,
                 "<portlet:namespace/>page": currentPage1
             },
             success: function (response) {
             	  var parsedData = JSON.parse(response);

                 $("#dataTable").empty();
                 let startEntry = (currentPage1 - 1) * 5 + 1; // Assuming 5 entries per page
                 let endEntry = startEntry + parsedData.jsonAray.length - 1;
                 let totalEntries = parsedData.totalEntries; // Get total entries from backend

               /*   var reversedArray = parsedData.reverse(); */

                 if (parsedData.jsonAray.length === 0) {
                	 startEntry=0;
                     // No data found case
                 	$("#dataTable").append(`<div class="recent-ticket-list text-center">
                             <svg width="400" height="560" viewBox="0 0 123 104" fill="none"
                                 xmlns="http://www.w3.org/2000/svg">
                                 <path
                                     d="M2.99976 18.68H6.28976V10.53C6.29302 9.74786 6.60161 8.99792 7.14976 8.44C7.70938 7.87967 8.46785 7.56334 9.25976 7.56H12.4898V3C12.4898 2.20435 12.8058 1.44129 13.3684 0.87868C13.9311 0.31607 14.6941 0 15.4898 0L51.7098 0C52.5054 0 53.2685 0.31607 53.8311 0.87868C54.3937 1.44129 54.7098 2.20435 54.7098 3V7.56H102.87C103.657 7.56331 104.411 7.87577 104.97 8.43C105.524 8.98878 105.836 9.74298 105.84 10.53V18.67H109.18C109.975 18.67 110.738 18.9861 111.301 19.5487C111.864 20.1113 112.18 20.8744 112.18 21.67C112.175 21.8646 112.155 22.0585 112.12 22.25L108.93 45.69C112.884 48.347 116.185 51.866 118.584 55.9823C120.983 60.0987 122.418 64.7053 122.78 69.4558C123.142 74.2064 122.423 78.9772 120.676 83.4098C118.929 87.8424 116.2 91.8213 112.695 95.0473C109.189 98.2734 104.997 100.663 100.435 102.036C95.8726 103.409 91.0585 103.73 86.3544 102.974C81.6503 102.219 77.1786 100.407 73.2755 97.6751C69.3724 94.9429 66.1395 91.3615 63.8198 87.2H13.9998C13.0009 87.2011 12.0118 87.0039 11.0898 86.62C10.1534 86.247 9.29782 85.697 8.56976 85C7.8649 84.2944 7.29248 83.4679 6.87976 82.56C6.45091 81.6379 6.17723 80.6513 6.06976 79.64L-0.000236336 22C-0.0843257 21.2098 0.148534 20.4185 0.647235 19.7998C1.14594 19.1812 1.86973 18.7856 2.65976 18.7H2.96976L2.99976 18.68ZM98.3898 58.31H98.2298L94.1498 62.39L91.3498 65.19L84.4798 58.31C84.1811 58.0198 83.7812 57.8575 83.3648 57.8575C82.9484 57.8575 82.5484 58.0198 82.2498 58.31L77.9298 62.63C77.6379 62.9257 77.4742 63.3245 77.4742 63.74C77.4742 64.1555 77.6379 64.5543 77.9298 64.85L84.8098 71.73L77.9298 78.6C77.6372 78.8974 77.4733 79.2978 77.4733 79.715C77.4733 80.1322 77.6372 80.5326 77.9298 80.83L82.2598 85.15C82.5555 85.4419 82.9543 85.6056 83.3698 85.6056C83.7853 85.6056 84.1841 85.4419 84.4798 85.15L91.3498 78.27L93.2598 80.18L97.4898 84.41L98.2298 85.15C98.5255 85.4419 98.9242 85.6056 99.3398 85.6056C99.7553 85.6056 100.154 85.4419 100.45 85.15L104.78 81C105.044 80.7295 105.204 80.3734 105.23 79.9958C105.255 79.6182 105.145 79.2438 104.92 78.94H104.78L100.7 74.86L97.8998 72.07L99.8098 70L104 65.74L104.74 65C105.032 64.7043 105.195 64.3055 105.195 63.89C105.195 63.4745 105.032 63.0757 104.74 62.78L100.41 58.45C100.139 58.1853 99.7832 58.0258 99.4056 58.0001C99.028 57.9745 98.6536 58.0843 98.3498 58.31H98.3898ZM103.29 42.7L105.74 24.64H6.26976L11.9998 79C12.0357 79.3445 12.1234 79.6816 12.2598 80C12.3856 80.2887 12.5616 80.5528 12.7798 80.78C12.9423 80.939 13.132 81.0677 13.3398 81.16C13.5378 81.2347 13.7481 81.272 13.9598 81.27H61.2598C59.4864 75.5644 59.3708 69.4724 60.9262 63.7036C62.4816 57.9348 65.6442 52.7267 70.0454 48.686C74.4466 44.6452 79.9054 41.9382 85.7858 40.8802C91.6661 39.8222 97.7261 40.4567 103.26 42.71L103.29 42.7ZM12.2298 13.51V18.66L99.8698 17.73V13.51H51.7098C50.9141 13.51 50.1511 13.1939 49.5884 12.6313C49.0258 12.0687 48.7098 11.3056 48.7098 10.51V6H18.4298V10.59C18.4298 11.3856 18.1137 12.1487 17.5511 12.7113C16.9885 13.2739 16.2254 13.59 15.4298 13.59L12.2298 13.51Z"
                                     fill="#EFEFEF"></path>
                             </svg>
                             <p class="recent-heading">No matching tickets found</p>
                         </div>`); 
                 } else {

                 	  $.each(parsedData.jsonAray, function (index, entry) {
                         if (entry.dueDate) {
                             var dateTimeString = entry.dueDate;
                             var onlyDate = dateTimeString.substring(0, 10);
                         }
                         if (entry.createdDate) {
                             var dateTime = entry.createdDate;
                             var createDate = dateTime.substring(0, 10);
                             
                             var today = new Date().toISOString().substring(0, 10);
                   	         var isOverdue = onlyDate < today;
                         }


                         var priorityClass = "";
                         if (entry.priority === "Low") {
                             priorityClass = "low";
                         } else if (entry.priority === "Normal") {
                             priorityClass = "normal";
                         } else if (entry.priority === "High") {
                             priorityClass = "high";
                         } else if (entry.priority === "Open") {
                             priorityClass = "open";
                         }

                         var assignedOptions = "<option value='' " + (!entry.assignedTo ? 'selected' : '') + ">Please Select</option>";
                 	    
                 	    $.each(parsedData.userNames, function(index, user) {
                 	        assignedOptions += "<option value='" + user.name + "' " + (entry.assignedTo == user.name ? 'selected' : '') + ">" + user.name + "</option>";
                 	    });

                         var newCard = "<div class='task-card " + priorityClass + "' id='taskCard'>" +
                             "<div class='task-left'>" +
                             "<div class='user-info'>" +
                             "<span class='user-name'>" + entry.nameOfApplicant + "</span> <span class='user-id'>#" + entry.referenceNumber + "</span>" +
                             "<span class='department'><strong>Department :</strong> " + entry.departmentName + "</span>" +
                             "</div>" +
                             "<div class='task-details'>" +
                             "<span class='task-title'>Description" + (isOverdue ? " <span class='overdue-label' style='color: red; font-weight: bold;'>Overdue</span>" : "") + "</span>" +
                  	          "<p>" + entry.description + "</p>" +
                             "</div>" +
                             "</div>" +
                             "<div class='task-right'>" +
                             "<div class='dates'>" +
                             "<span><strong>Created Date :</strong> " + createDate + "</span>" +


                             "<p class='mb-0 due-date'><strong>Due Date:</strong> \
      <input type='date' value='" + onlyDate + "' onchange=\"ticketUpdateData('" + entry.id + "', 'dueDate', this.value)\"/> \
  </p>" +
                             "</div>" +
                             "<div class='controls'>" +
                             "<div class='boxes'>" +
                             "<label for='priority'><strong>Priority :</strong></label>" +
                             "<select id='mySelect' onchange=\"ticketUpdateData('" + entry.id + "', 'priority', this.value);changeBackgroundColor(this,this.value);\" class='select-box'>" +
                             "<option " + (entry.priority == 'Low' ? 'selected' : '') + ">Low</option>" +
                             "<option " + (entry.priority == 'Normal' ? 'selected' : '') + ">Normal</option>" +
                             "<option " + (entry.priority == 'High' ? 'selected' : '') + ">High</option>" +
                             "</select>" +
                             "<label for='status1'class='mr-2'><strong>Ticket Status :</strong></label>" +
                             "<select  id='status1' onchange=\"ticketUpdateData('" + entry.id + "', 'ticketStatus', this.value)\" class='dropdown status-dropdown'>" +
                             "<option " + (entry.ticketStatus == 'Open' ? 'selected' : '') + ">Open</option>" +
                             "<option " + (entry.ticketStatus == 'In Progress' ? 'selected' : '') + ">In Progress</option>" +
                             "<option " + (entry.ticketStatus == 'Resolved' ? 'selected' : '') + ">Resolved</option>" +
                             "<option " + (entry.ticketStatus == 'Closed' ? 'selected' : '') + ">Closed</option>" +
                             "</select>" +
                             "</div>" +
                             "</div>" +
                             "<div class='assigned-box'>" +
                 	        "<label for='assigned1' class='mr-2'><strong>Assigned To :</strong></label>" +
                 	        "<select id='assigned1' onchange=\"ticketUpdateData('" + entry.id + "', 'assignedTo', this.value)\" class='dropdown assigned-dropdown'>" +
                 	        assignedOptions + 
                 	        "</select>" +
                 	        "</div>" +
                             "</div>" +
                             "</div>";

                         $("#dataTable").append(newCard);
                         var selectBox = $("#dataTable").find(".task-card:last .select-box");
                         changeBackgroundColor(selectBox[0], entry.priority);
                     });
                 }
                 
                 totalPages1 = parsedData.totalPages;  // Set the total pages from the backend

                 $("#entryCount").empty();
                 $("#entryCount").html("<p class='dt-info px-0'>Showing " + startEntry + " to " + endEntry + " of " + totalEntries + " entries</p>");
                 // Display pagination controls
                 updatePaginationControls1();
             },

             error: function (xhr) {
             }
         });
     }


     function updatePaginationControls1() {
         $("#pagination").empty(); // Clear existing buttons

         // "Previous" Button
         if (currentPage1 > 1) {
         	let newPageCount1 = currentPage1 - 1;
             var prevButton = $(
                `<button class="dt-paging-button mr-0">
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M15 18l-6-6 6-6"></path>
                </svg>
                Previous
            </button>`

             );
             prevButton.on("click", function () {
                 changePage1(newPageCount1);
             });
             $("#pagination").append(prevButton);
         }

         // "Next" Button
         if (currentPage1 < totalPages1) {
         	let newPageCount1 = currentPage1 + 1;
             var nextButton = $(
                `<button class="dt-paging-button mr-0">
                Next
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M9 18l6-6-6-6"></path>
                </svg>
            </button>`
             );
             nextButton.on("click", function () {
                 changePage1(newPageCount1);
             });
             $("#pagination").append(nextButton);
         }
     }

     function changePage1(page) {
         currentPage1 = page;
         searchTickets();  // Reload data for the new page
     }

     function ticketUpdateData(id, fieldName, data) {
         $.ajax({
             type: "POST",
             url: "${ticketUpdateDataURL}",
             data: {
                 "<portlet:namespace/>id": id,
                 "<portlet:namespace/>fieldName": fieldName,
                 "<portlet:namespace/>data": data,
             },
             success: function (response) {
            	 Liferay.Util.openToast({message: "Task updated successfully", type: 'success'});
             },
             error: function (xhr) {
             }
         });
     }

     function changeBackgroundColor(element, selectedValue) {
         // Find the parent task card
         var taskCard = element.closest('.task-card');


         // Select the relevant elements inside the task card
         var selectBox = taskCard.querySelector('.select-box');
         var statusBox = taskCard.querySelector('.status-dropdown');
         var assignedBox = taskCard.querySelector('.assigned-dropdown');

         // Reset previous background and classes
         taskCard.classList.remove("high", "low", "normal", "open");

         selectBox.style.backgroundColor = "";
         statusBox.style.backgroundColor = "";
         assignedBox.style.backgroundColor = "";

         // Apply styles based on selected value
         if (selectedValue === "High") {
             selectBox.style.backgroundColor = "var(--warning)";
             statusBox.style.backgroundColor = "var(--warning)";
             assignedBox.style.backgroundColor = "var(--warning)";
             selectBox.style.color = "var(--white)";
             statusBox.style.color = "var(--white)";
             assignedBox.style.color = "var(--white)";
             taskCard.classList.add("high");
         } else if (selectedValue === "Low") {
             selectBox.style.backgroundColor = "var(--primary)";
             statusBox.style.backgroundColor = "var(--primary)";
             assignedBox.style.backgroundColor = "var(--primary)";
             selectBox.style.color = "var(--white)";
             statusBox.style.color = "var(--white)";
             assignedBox.style.color = "var(--white)";
             taskCard.classList.add("low");
         } else if (selectedValue === "Normal") {
             selectBox.style.backgroundColor = "var(--gray-100)";
             statusBox.style.backgroundColor = "var(--gray-100)";
             assignedBox.style.backgroundColor = "var(--gray-100)";
             selectBox.style.color = "var(--black)";
             statusBox.style.color = "var(--black)";
             assignedBox.style.color = "var(--black)";
             taskCard.classList.add("normal");
            }
        //   else if (selectedValue === "Open") {
        //      selectBox.style.backgroundColor = "#00BAFF";
        //      statusBox.style.backgroundColor = "#00BAFF";
        //      assignedBox.style.backgroundColor = "#00BAFF";
        //      selectBox.style.color = "var(--white)";
        //      statusBox.style.color = "var(--white)";
        //      assignedBox.style.color = "var(--white)";
        //      taskCard.classList.add("open");
        //  }
     }


</Script>

   <%} %>
