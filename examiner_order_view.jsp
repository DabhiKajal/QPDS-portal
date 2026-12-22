<%@include file="header.jsp" %>
<script>
            function deletedata(eo_id)
            {
                if(confirm("Are you sure you want to delete this record?"))
                {
                        window.location.href="examiner_order_view.jsp?eo_id="+eo_id;
                }
            }
</script>   
<% 
           if(request.getParameter("eo_id")!=null)
           {
           int eo_id=Integer.parseInt(request.getParameter("eo_id"));
           pstmt1=conn.prepareStatement("delete from examiner_order_master where eo_id=?");
           pstmt1.setInt(1,eo_id);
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
                    <th>Examiner Order ID</th>
                    <th>Examiner Name</th>                  
                    <th>Department Name </th>
                    <th>Course Name</th>
                    <th>Subject Name</th>
                    <th>Semester</th>
                    <th>Select Last Date</th>
                    <th>Edit</th>
                    <th>Delete</th>
                    </tr>
                    <%
                        stmt1=conn.createStatement();
                        rs1=stmt1.executeQuery("select * from examiner_order_master");
                        while(rs1.next())
                        {
                    %>
                    <tr>
                        <td><%=rs1.getInt(1)%> </td>
                         <td>
                                                                      
                            <%
                            int e_id=rs1.getInt(2);
                            pstmt1=conn.prepareStatement("select * from examiner_master where e_id=?");
                            pstmt1.setInt(1,e_id);
                            rs2=pstmt1.executeQuery();
                            while(rs2.next())
                            {
                                out.println(""+rs2.getString(2));
                            }
                            %>
                        </td>
                         <td>
                                                                      
                            <%
                            int dept_id=rs1.getInt(3);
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
                            int course_id=rs1.getInt(4);
                            pstmt1=conn.prepareStatement("select * from course_master where course_id=?");
                            pstmt1.setInt(1,course_id);
                            rs2=pstmt1.executeQuery();
                            while(rs2.next())
                            {
                                out.println(""+rs2.getString(2));
                            }
                            %>
                        </td>
                        <td>
                                                                      
                            <%
                            int subject_id=rs1.getInt(5);
                            pstmt1=conn.prepareStatement("select * from subject_master where subject_id=?");
                            pstmt1.setInt(1,subject_id);
                            rs3=pstmt1.executeQuery();
                            while(rs3.next())
                            {
                                out.println(""+rs3.getString(2));
                            }
                            %>
                        </td>
                        
                         <td>
                                                                      
                            <%
                            int semester_id=rs1.getInt(6);
                            pstmt1=conn.prepareStatement("select * from semester_master where semester_id=?");
                            pstmt1.setInt(1,semester_id);
                            rs2=pstmt1.executeQuery();
                            while(rs2.next())
                            {
                                out.println(""+rs2.getString(2));
                            }
                            %>
                        </td>
                       
                        <td><%=rs1.getString(8)%> </td>
                       
                        <% 
                         int eo_id=rs1.getInt(1);
                       %> 
                        <td><a class="btn btn-success" href="examiner_order_edit.jsp?eo_id=<%=rs1.getInt(1)%>">Edit</a></td>
                        <td><button class="btn btn-danger" onclick="deletedata(<%=eo_id%>)">Delete</button></td>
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