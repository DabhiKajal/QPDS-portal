
<%@include file="examiner_header.jsp" %>
<script>
            function deletedata(dept_id)
            {
                if(confirm("Are you sure you want to delete this record?"))
                {
                        window.location.href="department_view.jsp?dept_id="+dept_id;
                }
            }
</script>   
<% 
           if(request.getParameter("dept_id")!=null)
           {
           int clg_id=Integer.parseInt(request.getParameter("dept_id"));
           pstmt1=conn.prepareStatement("delete from department_master where dept_id=?");
           pstmt1.setInt(1,clg_id);
           pstmt1.executeUpdate();
           }
 %>

<div class="content-wrapper">
         <div class="container">
        <div class="row pad-botm">
            <div class="col-md-12">
                <h4 class="header-line">Sample Data View</h4>
            </div>
            <div class="col-md-12">
                <table class="table table-bordered table-striped table-responsive">
                    <tr>
                    <th>Department ID</th>
                    <th>Department Name</th>
                     <th>Department Description</th>
                    <th>Edit</th>
                    <th>Delete</th>
                    </tr>
                    <%
                        stmt1=conn.createStatement();
                        rs1=stmt1.executeQuery("select * from department_master");
                        while(rs1.next())
                        {
                    %>
                    <tr>
                        <td><%=rs1.getInt(1)%> </td>
                        <td><%=rs1.getString(2)%> </td>
                        <td><%=rs1.getString(3)%> </td>
                        
                        <% 
                         int dept_id=rs1.getInt(1);
                       %> 
                        <td><a class="btn btn-success" href="department_edit.jsp?dept_id=<%=rs1.getInt(1)%>">Edit</a></td>
                        <td><button class="btn btn-danger" onclick="deletedata(<%=dept_id%>)">Delete</button></td>
                        
                        <% 
                            }
                        %>
                  
                </table>
            </div>
            
        </div>
         </div>
</div>
<%@include file="footer.jsp" %>