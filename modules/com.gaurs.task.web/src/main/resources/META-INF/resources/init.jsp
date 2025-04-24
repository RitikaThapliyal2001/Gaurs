<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/portlet_2_0" prefix="portlet" %>
<%@ taglib uri="http://liferay.com/tld/aui" prefix="aui" %>
<%@ taglib uri="http://liferay.com/tld/portlet" prefix="liferay-portlet" %>
<%@ taglib uri="http://liferay.com/tld/theme" prefix="liferay-theme" %>
<%@ taglib uri="http://liferay.com/tld/ui" prefix="liferay-ui" %>

<liferay-theme:defineObjects />
<portlet:defineObjects />

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<!-- DataTables CSS -->
<link rel="stylesheet" href="https://cdn.datatables.net/2.2.2/css/dataTables.dataTables.css">
<!-- DataTables CDN -->
<script src="https://cdn.datatables.net/2.2.2/js/dataTables.js"></script> 

<!-- Resource URL to get ToDo Data -->
<portlet:resourceURL var="ToDoDataGettingUrl" id="/To/do/data/get" />
<div class="container-fluid">
    <div class="data-table-box">
        <table id="todo-list-table" class="dt-table display">
            <thead>
                <tr>
                    <th>Task</th>
                    <th>Status</th>
                    <th>Due Date</th>
                    <th>Create Date</th>
                </tr>
            </thead>
            <tbody>
            </tbody>
        </table>
    </div>
</div>

<script>
    function fetchToDoDataInTable() {
        const currentUserName = Liferay.ThemeDisplay.getUserName();

        $.ajax({
            type: "POST",
            url: "${ToDoDataGettingUrl}",
            success: function (response) {
                console.log("Fetched ToDo Data:", response);

                const todos = typeof response === "string" ? JSON.parse(response) : response;

                const table = $("#todo-list-table").DataTable();
                table.clear();

                const matchedTodos = todos.filter(todo =>
                    todo.assignTo && todo.assignTo.trim().toLowerCase() === currentUserName.trim().toLowerCase()
                );

                matchedTodos.forEach(todo => {
                    const task = todo.createToDos || "Not Available";
                    const status = "Open";
                    const dueDate = todo.dueDate ? formatDate(todo.dueDate) : "Not Available";
                    const createDate = todo.dateCreated ? formatDate(todo.dateCreated) : "Not Available";

                    table.row.add([task, status, dueDate, createDate]);
                });

                table.draw();
            },
            error: function (xhr, status, error) {
                console.error("Failed to fetch ToDo data:", error);
            }
        });
    }

    function formatDate(dateString) {
        if (!dateString) return "Invalid Date";
        const parts = dateString.split("T");
        return parts.length > 0 ? parts[0] : "Invalid Date";
    }

    $(document).ready(function () {
        // Initialize DataTable without unnecessary columnDefs for index 4
        const table = new DataTable('#todo-list-table', {
            columnDefs: [
                {
                    targets: [0],
                    orderData: [0, 1]
                },
                {
                    targets: [1],
                    orderData: [1, 0]
                }
            ]
        });

        fetchToDoDataInTable();
    });
</script>
