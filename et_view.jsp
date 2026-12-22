<%-- 
    Document   : et_view
    Created on : 13 Mar, 2025, 3:17:34 PM
    Author     : lakum
--%>

<%@include file="header.jsp" %>

<div class="content-wrapper">
    <div class="container">
        <div class="row pad-botm">
            <div class="col-md-12">
               
            </div>
            <div class="col-md-12 table-responsive"   >
                <table class="table table-striped" style="border:solid white 5px;margin-top: 20px;"   >
                    <tr>
                        
                        <th>Exam TimeTable Id</th>
                        <th>Exam Name</th>
                        <th>Department</th>
                        <th>Course</th>
                        <th>Semester</th>
                        <th>Subject Name</th>
                        <th>Exam Date</th>
                        
                       
                    </tr>
              <%
                        stmt1=conn.createStatement();
                        rs1=stmt1.executeQuery("select * from exam_time_table");
                        while(rs1.next())
                        {
                    %>
                    <tr>
                        <td><%=rs1.getInt(1)%> </td>
                        <td><%=rs1.getString(2)%> </td>
                         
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
                            rs3=pstmt1.executeQuery();
                            while(rs3.next())
                            {
                                out.println(""+rs3.getString(2));
                            }
                            %>
                        </td>
                       
                        
                         <td>
                                                                      
                            <%
                            int semester_id=rs1.getInt(5);
                            pstmt1=conn.prepareStatement("select * from semester_master where semester_id=?");
                            pstmt1.setInt(1,semester_id);
                            rs4=pstmt1.executeQuery();
                            while(rs4.next())
                            {
                                out.println(""+rs4.getString(2));
                            }
                            %>
                        </td>
                         <td>
                                                                      
                            <%
                            int subject_id=rs1.getInt(6);
                            pstmt1=conn.prepareStatement("select * from subject_master where subject_id=?");
                            pstmt1.setInt(1,subject_id);
                            rs3=pstmt1.executeQuery();
                            while(rs3.next())
                            {
                                out.println(""+rs3.getString(2));
                            }
                            %>
                        </td>
                       
                        <td><%=rs1.getString(7)%> </td>
                       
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