<portlet:resourceURL var="gettingLatestTicketDataURL" id="/getting/latest/ticket/data"></portlet:resourceURL>
<portlet:resourceURL var="getProjectCategoryDataURL" id="/get/project/category/data"></portlet:resourceURL>

<script>
$(document).ready(function() {
	fetchProjectCategoryData();
	gettingLatestTicketData();
});

function gettingLatestTicketData(){
	 debugger;
	    $.ajax({
	        type: "POST",
	        url: "${gettingLatestTicketDataURL}",
	        data: {},
	        success: function (response) {
	        	debugger;
	        	   var parsedData = JSON.parse(response);
		            console.log("Parsed Data:", parsedData.jsonAray);
		            var ticketBody = $('.ticket-body');
		            ticketBody.empty(); // Clear old data

		            var reversedArray = parsedData.jsonAray.reverse();
		            if (reversedArray.length === 0) {
		                // No data found case
		             	ticketBody.append(`<div class="recent-ticket-list text-center">
                            <svg width="400" height="560" viewBox="0 0 123 104" fill="none"
                                xmlns="http://www.w3.org/2000/svg">
                                <path
                                    d="M2.99976 18.68H6.28976V10.53C6.29302 9.74786 6.60161 8.99792 7.14976 8.44C7.70938 7.87967 8.46785 7.56334 9.25976 7.56H12.4898V3C12.4898 2.20435 12.8058 1.44129 13.3684 0.87868C13.9311 0.31607 14.6941 0 15.4898 0L51.7098 0C52.5054 0 53.2685 0.31607 53.8311 0.87868C54.3937 1.44129 54.7098 2.20435 54.7098 3V7.56H102.87C103.657 7.56331 104.411 7.87577 104.97 8.43C105.524 8.98878 105.836 9.74298 105.84 10.53V18.67H109.18C109.975 18.67 110.738 18.9861 111.301 19.5487C111.864 20.1113 112.18 20.8744 112.18 21.67C112.175 21.8646 112.155 22.0585 112.12 22.25L108.93 45.69C112.884 48.347 116.185 51.866 118.584 55.9823C120.983 60.0987 122.418 64.7053 122.78 69.4558C123.142 74.2064 122.423 78.9772 120.676 83.4098C118.929 87.8424 116.2 91.8213 112.695 95.0473C109.189 98.2734 104.997 100.663 100.435 102.036C95.8726 103.409 91.0585 103.73 86.3544 102.974C81.6503 102.219 77.1786 100.407 73.2755 97.6751C69.3724 94.9429 66.1395 91.3615 63.8198 87.2H13.9998C13.0009 87.2011 12.0118 87.0039 11.0898 86.62C10.1534 86.247 9.29782 85.697 8.56976 85C7.8649 84.2944 7.29248 83.4679 6.87976 82.56C6.45091 81.6379 6.17723 80.6513 6.06976 79.64L-0.000236336 22C-0.0843257 21.2098 0.148534 20.4185 0.647235 19.7998C1.14594 19.1812 1.86973 18.7856 2.65976 18.7H2.96976L2.99976 18.68ZM98.3898 58.31H98.2298L94.1498 62.39L91.3498 65.19L84.4798 58.31C84.1811 58.0198 83.7812 57.8575 83.3648 57.8575C82.9484 57.8575 82.5484 58.0198 82.2498 58.31L77.9298 62.63C77.6379 62.9257 77.4742 63.3245 77.4742 63.74C77.4742 64.1555 77.6379 64.5543 77.9298 64.85L84.8098 71.73L77.9298 78.6C77.6372 78.8974 77.4733 79.2978 77.4733 79.715C77.4733 80.1322 77.6372 80.5326 77.9298 80.83L82.2598 85.15C82.5555 85.4419 82.9543 85.6056 83.3698 85.6056C83.7853 85.6056 84.1841 85.4419 84.4798 85.15L91.3498 78.27L93.2598 80.18L97.4898 84.41L98.2298 85.15C98.5255 85.4419 98.9242 85.6056 99.3398 85.6056C99.7553 85.6056 100.154 85.4419 100.45 85.15L104.78 81C105.044 80.7295 105.204 80.3734 105.23 79.9958C105.255 79.6182 105.145 79.2438 104.92 78.94H104.78L100.7 74.86L97.8998 72.07L99.8098 70L104 65.74L104.74 65C105.032 64.7043 105.195 64.3055 105.195 63.89C105.195 63.4745 105.032 63.0757 104.74 62.78L100.41 58.45C100.139 58.1853 99.7832 58.0258 99.4056 58.0001C99.028 57.9745 98.6536 58.0843 98.3498 58.31H98.3898ZM103.29 42.7L105.74 24.64H6.26976L11.9998 79C12.0357 79.3445 12.1234 79.6816 12.2598 80C12.3856 80.2887 12.5616 80.5528 12.7798 80.78C12.9423 80.939 13.132 81.0677 13.3398 81.16C13.5378 81.2347 13.7481 81.272 13.9598 81.27H61.2598C59.4864 75.5644 59.3708 69.4724 60.9262 63.7036C62.4816 57.9348 65.6442 52.7267 70.0454 48.686C74.4466 44.6452 79.9054 41.9382 85.7858 40.8802C91.6661 39.8222 97.7261 40.4567 103.26 42.71L103.29 42.7ZM12.2298 13.51V18.66L99.8698 17.73V13.51H51.7098C50.9141 13.51 50.1511 13.1939 49.5884 12.6313C49.0258 12.0687 48.7098 11.3056 48.7098 10.51V6H18.4298V10.59C18.4298 11.3856 18.1137 12.1487 17.5511 12.7113C16.9885 13.2739 16.2254 13.59 15.4298 13.59L12.2298 13.51Z"
                                    fill="#EFEFEF"></path>
                            </svg>
                            <p class="recent-heading">Recent Tickets list is empty</p>
                        </div>`); 
		            } else {
		            $.each(reversedArray, function (index, entry) {
		                var createdDate = entry.createdDate ? entry.createdDate.substring(0, 10) : '';
		                var dueDate = (entry.dueDate && entry.dueDate !== "") ? entry.dueDate.substring(0, 10) : 'Not Available';

		                var priorityClass = "";
		                if (entry.priority === "Low") {
		                    priorityClass = "low-priority";
		                } else if (entry.priority === "Normal") {
		                    priorityClass = "normal-priority";
		                } else if (entry.priority === "High") {
		                    priorityClass = "high-priority";
		                }

		                var ticketHTML = 
		                    '<div class="task-container">' +
		                        '<div class="task-header">' +
		                            '<div class="task-left">' +
		                                '<strong>' + entry.nameOfApplicant + '</strong>' +
		                                '<span class="task-id ml-2">#' + entry.referenceNumber + '</span>' +
		                            '</div>' +
		                            '<div class="task-middle">' +
		                                '<strong>Department :</strong> <span class="task-id">' + entry.departmentName + '</span>' +
		                            '</div>' +
		                            '<div class="task-right">' +
		                                '<p class="mb-0"><strong>Created Date :</strong> <span class="task-date">' + createdDate + '</span></p>' +
		                                '<p class="mb-0 pl-4"><strong>Due Date :</strong> <span class="task-date">' + dueDate + '</span></p>' +
		                            '</div>' +
		                        '</div>' +
		                        '<div class="task-body">' +
		                            '<ul class="task-title">' +
		                                '<li><strong>Task Title:</strong></li>' +
		                                '<li class="' + priorityClass + ' ml-4">' + entry.priority + '</li>' +
		                            '</ul>' +
		                            '<p class="task-description">' + entry.description + '</p>' +
		                        '</div>' +
		                    '</div>';

		                    ticketBody.append(ticketHTML);
		            });
	        }
		        
	        },
	        error: function (xhr) {
	            alert("Error fetching categories: " + xhr.responseText);
	        }
	    });
	}


//chart data dynamically

//  Global Color Cache for Categories
// 🛠️ Try to load existing colors from localStorage
 var colorCache = JSON.parse(localStorage.getItem("colorCache")) || {};  
 
function fetchProjectCategoryData() {
    $.ajax({
        url: '${getProjectCategoryDataURL}',  
        type: 'POST',
        success: function(response) {
        	debugger;
            console.log("Raw API Response:", response);

            // Convert response to JSON if needed
            if (typeof response === "string") {
                try {
                    response = JSON.parse(response);
                } catch (e) {
                    console.error("Error parsing JSON response:", e);
                    return;
                }
            }

            console.log("Parsed Response:", response);

            if (!response.categoryCounts || !Array.isArray(response.categoryCounts)) {
                console.error("categoryCounts is missing or not an array");
                return;
            }

            var fixedColorMap = {
                "Residential": "#F6F6F6",
                "Premium": "#FFAE4C",
                "Commercial": "#262262",
                "Retail": "#BD1BBA",
                "Town Ship": "#4C76FF",
                "Luxury": "#73BD1B"
            };

            var dynamicLabels = [];
            var dynamicData = [];
            var dynamicColors = [];

            response.categoryCounts.forEach(function(categoryObj) {
                if (!categoryObj.projectCategory || typeof categoryObj.projectTitleCount !== "number") {
                    console.warn("Skipping invalid category object:", categoryObj);
                    return;
                }

                dynamicLabels.push(categoryObj.projectCategory);
                dynamicData.push(categoryObj.projectTitleCount);

                // ✅ Fixed or Cached Color Handling
                if (fixedColorMap.hasOwnProperty(categoryObj.projectCategory)) {
                    dynamicColors.push(fixedColorMap[categoryObj.projectCategory]);
                } else if (colorCache.hasOwnProperty(categoryObj.projectCategory)) {
                    dynamicColors.push(colorCache[categoryObj.projectCategory]);
                } else {
                    // 🎨 Generate random color and store in cache + localStorage
                    var newColor = "#" + Math.floor(Math.random() * 16777215).toString(16).padStart(6, '0');
                    colorCache[categoryObj.projectCategory] = newColor;
                    dynamicColors.push(newColor);
                }
            });

            // 🛠️ Save updated colorCache to localStorage
            localStorage.setItem("colorCache", JSON.stringify(colorCache));

            console.log("Final Chart Data:", { labels: dynamicLabels, data: dynamicData, colors: dynamicColors });

            var ctx = document.getElementById('projectCategoryChart').getContext('2d');
            var ctx = document.getElementById('projectCategoryChart').getContext('2d');
            new Chart(ctx, {
                type: 'doughnut',
                data: {
                    labels: dynamicLabels,
                    datasets: [{
                        data: dynamicData,
                        backgroundColor: dynamicColors,
                        borderWidth: 1,
                        hoverOffset: 22
                    }]
                },
                options: {  // ✅ Correct Placement
                    responsive: true,  
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            display: false  // ✅ Legend hide karne ke liye
                        }
                    }
                }
            });
            
            console.log("Updating Legend...");
            console.log("Legend Categories:", dynamicLabels);
            console.log("Legend Colors:", dynamicColors);
            
            updateLegend(dynamicLabels, dynamicColors);

        },
        error: function(xhr) {
            console.error("Error fetching category data:", xhr.responseText);
        }
    });
}
 
 


function updateLegend(categories, colors) {
    var legendHTML = "";
    
    categories.forEach(function(category, index) {
        // Har naye row ke liye `<ul>` open karna
        if (index % 3 === 0) {
            legendHTML += "<ul>";
        }

        legendHTML += "<li><span style='background-color: " + colors[index] + ";'></span>" + category + "</li>";

        // 3rd item ke baad `<ul>` close karna
        if ((index + 1) % 3 === 0 || index === categories.length - 1) {
            legendHTML += "</ul>";
        }
    });

    $(".legend-container").html(legendHTML);
}





</script>