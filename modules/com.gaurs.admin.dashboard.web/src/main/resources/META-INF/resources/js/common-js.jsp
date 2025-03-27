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