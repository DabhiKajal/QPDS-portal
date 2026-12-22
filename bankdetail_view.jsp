<%@include file="examiner_header.jsp" %>
<script>
    function deletedata(bd_id) {
        if(confirm("Are you sure you want to delete this record?")) {
            window.location.href = "bankdetail_view.jsp?bd_id=" + bd_id;
        }
    }
</script>
<%
    // Check if bd_id is passed for deletion
    if (request.getParameter("bd_id") != null) {
        int bd_id = Integer.parseInt(request.getParameter("bd_id"));
        pstmt1 = conn.prepareStatement("DELETE FROM examiner_bankdetail WHERE bd_id = ?");
        pstmt1.setInt(1, bd_id);
        pstmt1.executeUpdate();
    }
%>
<div class="content-wrapper">
    <div class="container">
        <div class="row pad-botm">
            <div class="col-md-12">
                <h4 class="header-line"></h4>
            </div>
            <div class="col-md-12">
                <table class="table table-bordered table-striped table-responsive">
                    <tr>
                        <th>Bank Detail ID</th>
                        <th>Examiner Name</th>
                        <th>Bank Name</th>
                        <th>IFSC Code</th>
                        <th>Account Number</th>
                        <th>City</th>
                        <th>PAN Number</th>
                        <th>Edit</th>
                        <th>Delete</th>
                    </tr>
                    <%
                        // Use the examiner_id from the session
                        if (examiner_id != 0) {
                            pstmt1 = conn.prepareStatement("SELECT * FROM examiner_bankdetail WHERE e_id = ?");
                            pstmt1.setInt(1, examiner_id);
                            rs1 = pstmt1.executeQuery();
                            while (rs1.next()) {
                    %>
                    <tr>
                        <td><%= rs1.getInt(1) %></td>
                        <td>
                            <%
                                pstmt2 = conn.prepareStatement("SELECT * FROM examiner_master WHERE e_id = ?");
                                pstmt2.setInt(1, rs1.getInt(2));
                                rs3 = pstmt2.executeQuery();
                                while (rs3.next()) {
                                    out.println(rs3.getString(2));
                                }
                            %>
                        </td>
                        <td><%= rs1.getString(3) %></td>
                        <td><%= rs1.getString(4) %></td>
                        <td><%= rs1.getString(5) %></td>
                        <td><%= rs1.getString(6) %></td>
                        <td><%= rs1.getString(7) %></td>
                        <td><a class="btn btn-success" href="bankdetail_edit.jsp?bd_id=<%= rs1.getInt(1) %>">Edit</a></td>
                        <td><button class="btn btn-danger" onclick="deletedata(<%= rs1.getInt(1) %>)">Delete</button></td>
                    </tr>
                    <%
                            }
                        } else {
                            out.println("<tr><td colspan='9'>No details available for the logged-in user.</td></tr>");
                        }
                    %>
                </table>
            </div>
        </div>
    </div>
</div>
<%@include file="footer.jsp" %>
