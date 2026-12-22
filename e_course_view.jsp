<%@include file="examiner_header.jsp" %>
<script>
            function deletedata(course_id)
            {
                if(confirm("Are you sure you want to delete this record?"))
                {
                        window.location.href="course_view.jsp?course_id="+course_id;
                }
            }
</script>   
<% 
           if(request.getParameter("course_id")!=null)
           {
           int course_id=Integer.parseInt(request.getParameter("course_id"));
           pstmt1=conn.prepareStatement("delete from course_master where course_id=?");
           pstmt1.setInt(1,course_id);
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
                    <th>Course ID</th>
                    <th>Course Name</th>
                    <th>Course Description</th>
                    <th>Select Department Name </th>
                    <th>Edit</th>
                    <th>Delete</th>
                    </tr>
                    <%
                        stmt1=conn.createStatement();
                        rs1=stmt1.executeQuery("select * from course_master");
                        while(rs1.next())
                        {
                    %>
                    <tr>
                        <td><%=rs1.getInt(1)%> </td>
                        <td><%=rs1.getString(2)%></td>
                        <td><%=rs1.getString(3)%></td>
                        <td>
                                                                      
                            <%
                            int dept_id=rs1.getInt(4);
                            pstmt1=conn.prepareStatement("select * from department_master where dept_id=?");
                            pstmt1.setInt(1,dept_id);
                            rs2=pstmt1.executeQuery();
                            while(rs2.next())
                            {
                                out.println(""+rs2.getString(2));
                            }
                            %>
                        </td>
                        
                        <% 
                         int course_id=rs1.getInt(1);
                       %> 
                        <td><a class="btn btn-success" href="course_edit.jsp?course_id=<%=rs1.getInt(1)%>">Edit</a></td>
                        <td><button class="btn btn-danger" onclick="deletedata(<%=course_id%>)">Delete</button></td>
                    </tr>
                    <%
                        }
                    %>    
                    
                  
                </table>
            </div>
            
        </div>
         </div>
</div>
<%@include file="footer.jsp" %>