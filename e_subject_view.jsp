<%@include file="examiner_header.jsp" %>
<script>
            function deletedata(subject_id)
            {
                if(confirm("Are you sure you want to delete this record?"))
                {
                        window.location.href="subject_view.jsp?subject_id="+subject_id;
                }
            }
</script>   
<% 
           if(request.getParameter("subject_id")!=null)
           {
           int subject_id=Integer.parseInt(request.getParameter("subject_id"));
           pstmt1=conn.prepareStatement("delete from subject_master where subject_id=?");
           pstmt1.setInt(1,subject_id);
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
                    <th>Subject ID</th>
                    <th>Subject Name</th>
                    <th>Subject Description</th>
                    <th>Subject Code</th>
                    <th>Course</th>
                    <th>Department </th>
                    <th>Semester</th>
                    <th>Edit</th>
                    <th>Delete</th>
                    </tr>
                    <%
                        stmt1=conn.createStatement();
                        rs1=stmt1.executeQuery("select * from subject_master");
                        while(rs1.next())
                        {
                    %>
                    <tr>
                        <td><%=rs1.getInt(1)%> </td>
                        <td><%=rs1.getString(2)%></td>
                        <td><%=rs1.getString(3)%></td>
                        <td><%=rs1.getString(4)%></td>
                        <td>
                                                                      
                            <%
                            int course_id=rs1.getInt(5);
                            pstmt2=conn.prepareStatement("select * from course_master where course_id=?");
                            pstmt2.setInt(1,course_id);
                            rs3=pstmt2.executeQuery();
                            while(rs3.next())
                            {
                                out.println(""+rs3.getString(2));
                            }
                            %>
                        </td>
                        
                         <td>                                           
                            <%
                            int dept_id=rs1.getInt(6);
                            pstmt1=conn.prepareStatement("select * from department_master where dept_id=?");
                            pstmt1.setInt(1,dept_id);
                            rs2=pstmt1.executeQuery();
                            while(rs2.next())
                            {
                                out.println(""+rs2.getString(2));
                            }
                            
                            %>
                        </td>
                         <td>
                                                                      
                            <%
                            int semester_id=rs1.getInt(7);
                            pstmt2=conn.prepareStatement("select * from semester_master where semester_id=?");
                            pstmt2.setInt(1,semester_id);
                            rs3=pstmt2.executeQuery();
                            while(rs3.next())
                            {
                                out.println(""+rs3.getString(2));
                            }
                            int subject_id=rs1.getInt(1);
                            %>
                        </td>
                        
                           <td><a class="btn btn-success" href="subject_edit.jsp?subject_id=<%=rs1.getInt(1)%>">Edit</a></td>
                        <td><button class="btn btn-danger" onclick="deletedata(<%=subject_id%>)">Delete</button></td> 
                        
                        
                        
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