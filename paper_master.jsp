<%-- 
    Document   : paper_master
    Created on : 6 Mar, 2025, 3:25:14 PM
    Author     : lakum
--%>

<%@include file="examiner_header.jsp" %>

<div class="content-wrapper">
    <div class="container">
        <div class="row pad-botm">
            <div class="col-md-12">
               
            </div>
            <div class="col-md-12 table-responsive"   >
                <table class="table table-striped" style="border:solid white 5px;margin-top: 20px;"   >
                    <tr>
                        <th>Paper Id</th>
                        <th>Examiner Order Id</th>
                        <th>Examiner Name</th>
                        <th>Department</th>
                        <th>Course</th>
                        <th>Semester</th>
                        <th>Subject Name</th>
                        <th>Subject Code</th>
                        <th>Submit Before</th>
                        <th>Upload Paper</th>
                        <th>Status</th>
                    </tr>
                    <% 
                    String q = "SELECT p.paper_id, o.eo_id, e.e_name, d.dept_name, c.course_name, s.semester_name, sub.subject_name, sub.subject_code, o.eo_lastdate, p.paper_pdf " +
                               "FROM paper_master p " +
                               "JOIN examiner_order_master o ON p.e_id = o.e_id " +
                               "JOIN examiner_master e ON o.e_id = e.e_id " +
                               "JOIN department_master d ON o.dept_id = d.dept_id " +
                               "JOIN course_master c ON o.course_id = c.course_id " +
                               "JOIN semester_master s ON o.semester_id = s.semester_id " +
                               "JOIN subject_master sub ON o.subject_id = sub.subject_id " +
                               "WHERE p.e_id = ?";
                    pstmt1 = conn.prepareStatement(q);
                    pstmt1.setInt(1, examiner_id);
                    rs1 = pstmt1.executeQuery();
                    while (rs1.next()) { 
                    %>
                    <tr>
                        <td><%= rs1.getInt("paper_id") %></td>
                        <td><%= rs1.getString("eo_id") %></td>
                        <td><%= rs1.getString("e_name") %></td>
                        <td><%= rs1.getString("dept_name") %></td>
                        <td><%= rs1.getString("course_name") %></td>
                        <td><%= rs1.getString("semester_name") %></td>
                        <td><%= rs1.getString("subject_name") %></td>
                        <td><%= rs1.getString("subject_code") %></td>
                        <td><%= rs1.getString("eo_lastdate") %></td>
                       <td>
    <form action="paper_master_upload.jsp" method="post" enctype="multipart/form-data">
        <input type="file" id="fileinput_<%= rs1.getInt("paper_id") %>" accept="application/pdf" name="fileinput">
        <input type="hidden" name="paper_id" value="<%= rs1.getInt("paper_id") %>">
        <button type="submit" class="btn btn-info">Upload</button>
    </form>
</td>
<td id="status_<%= rs1.getInt("paper_id") %>">
    <% if (rs1.getString("paper_pdf") != null) { %>
        <a href="<%= rs1.getString("paper_pdf") %>" target="_blank">View PDF</a> - 
        <%= new File(rs1.getString("paper_pdf")).getName() %>
    <% } else { %>
        Not Uploaded
    <% } %>
</td>
                    </tr>
                    <% } %>
                </table>
            </div>
        </div>
    </div>
</div>

<script>
function uploadFile(input, paperId) 
{
    var file = input.files[0];

    if (!file) {
        alert("Please select a file.");
        return;
    }

    var formData = new FormData();
    formData.append("pdf_file", file);
    formData.append("paper_id", paperId);

    var xhr = new XMLHttpRequest();
    xhr.open("POST", "paper_master_upload.jsp", true);
    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4 && xhr.status === 200) {
            document.getElementById("status_" + paperId).innerHTML = xhr.responseText;
        }
    };
    xhr.send(formData);
}
document.addEventListener("DOMContentLoaded", function () {
        const urlParams = new URLSearchParams(window.location.search); // Parse the URL
        const fileParam = urlParams.get("file"); // Get the 'file' parameter
        const paperIdParam = urlParams.get("paper_id"); // Get the 'paper_id' parameter

        if (fileParam && paperIdParam) {
            const inputElement = document.getElementById("fileinput_" + paperIdParam);
            const statusElement = document.getElementById("status_" + paperIdParam);

            if (inputElement && statusElement) {
                // Populate the file input with the uploaded file name
                const dataTransfer = new DataTransfer();
                const fileName = fileParam.split("/").pop(); // Extract just the file name
                const file = new File([""], fileName, { type: "application/pdf" });
                dataTransfer.items.add(file);
                inputElement.files = dataTransfer.files;

                // Update the status column to display the file link and name
                const filePath = fileParam;
                statusElement.innerHTML = `<a href="${filePath}" target="_blank">View PDF</a> - ${fileName}`;
            }
        }
    });
</script>

<%@include file="footer.jsp" %>

