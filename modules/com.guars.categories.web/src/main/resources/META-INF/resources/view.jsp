<%@ include file="/init.jsp" %>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<p>
    <b><liferay-ui:message key="comguarscategoriesweb.caption"/></b>
</p>

<portlet:resourceURL var="addCategoryURL" id="/add/Category"></portlet:resourceURL>
<div class="input-container">
    <label for="title">Category:</label>
    <input type="text" id="title" name="title">

    <label for="description">Description:</label>
    <textarea id="description" name="description"></textarea>

    <button id="addButton" onClick="categoryAdd();">Add Category</button>
</div>

<table border="1" id="dataTable">
    <thead>
        <tr>
            <th>Title</th>
            <th>Description</th>
        </tr>
    </thead>
    <tbody>
        <!-- Backend se data fetch hoke yahan dikhega -->
    </tbody>
</table>

<style>
    .input-container {
        display: flex;
        align-items: center;
        gap: 10px;
        margin-bottom: 10px;
        flex-wrap: wrap;
    }
    input, textarea {
        padding: 5px;
        width: 250px;
    }
    textarea {
        height: 40px;
        resize: none;
    }
    button {
        padding: 6px 12px;
        background-color: #007bff;
        color: white;
        border: none;
        cursor: pointer;
    }
    button:hover {
        background-color: #0056b3;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 10px;
    }
    th, td {
        border: 1px solid black;
        padding: 8px;
        text-align: left;
    }
    th {
        background-color: #f2f2f2;
    }
</style>

<Script>
function categoryAdd() {
    var title = $("#title").val();
    var description = $("#description").val();

    if (title.trim() === "" || description.trim() === "") {
        alert("Please fill both fields.");
        return;
    }

    $.ajax({
        url: "${addCategoryURL}",
        type: "POST",
        contentType: "application/json",  
        data: {
        	"<portlet:namespace/>title": title,
        	"<portlet:namespace/>description": description,
        },
        success: function(response) {
            alert("Category Added Successfully!");
            var newRow = "<tr><td>" + title + "</td><td>" + description + "</td></tr>";
            $("#dataTable tbody").append(newRow);
            $("#title").val("");
            $("#description").val("");
        },
        error: function(xhr) {
            alert("Error adding category: " + xhr.responseText);
        }
    });
}

</Script>
