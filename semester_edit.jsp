<%-- 
    Document   : clg_add
    Created on : 2 Jan, 2025, 5:44:43 PM
    Author     : lakum
--%>


<%@include file="header.jsp"%>
<%@page contentType="text/html" pageEncoding="windows-1252"%>
<!DOCTYPE html>
<%
    
    int semester_id=Integer.parseInt(request.getParameter("semester_id"));
    
    pstmt1=conn.prepareStatement("select * from semester_master where semester_id=?");
    pstmt1.setInt(1,semester_id);
    rs1=pstmt1.executeQuery();
%>
 
      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
          
        </section>

        <!-- Main content -->
        <section class="content">
          <div class="row">
            <!-- left column -->
            <div class="col-md-8">
              <!-- general form elements -->
              <div class="box box-primary">
                <div class="box-header">
                 
                </div><!-- /.box-header -->
                <!-- form start -->
                <form role="form" action="semester_edit_code.jsp" method="post" >
                    <%
                        while(rs1.next())
                        {
                            %>
                        
                  <div class="box-body">
                    <div class="form-group">
                      <label>Enter Semester Name</label>
                      <input type="hidden" class="form-control" name="semester_id" value="<%=rs1.getString(1)%>">
                      <input type="text" class="form-control" name="semester_name"  value="<%=rs1.getString(2)%>">
                    </div>
                       <div class="form-group">
                        <label>Select Course</label>
                        <select class="form-control" name="course_id" required>
                            <option value="" disabled selected>Select Course</option>   
                        <%
                        stmt1=conn.createStatement();
                        rs1=stmt1.executeQuery("select * from course_master");
                        while(rs1.next())
                        {
                         %>
                         <option value="<%=rs1.getString("course_id")%>"><%=rs1.getString("course_name")%></option>    
                          <%
                         }
                         %>
                                                
                        </select>
                       </div>
                      <div class="form-group">
                      <label>Select Department</label>
                      <select class="form-control" name="dept_id" required >
                                 <option value="" disabled selected>Select Department</option>                
                                                <%
                                                    stmt1=conn.createStatement();
                                                    rs1=stmt1.executeQuery("select * from department_master");
                                                    while(rs1.next())
                                                    {
                                                %>
                                                <option value="<%=rs1.getString("dept_id")%>"><%=rs1.getString("dept_name")%></option>    
                                                <%
                                                    }
                                                %>
                                                
                                            </select>
                      </div> 
                     </div>
                      <div class="box-footer">
                    <button type="submit" class="btn btn-primary">Submit</button>
                  </div>
                                                <%
                                                    }
                                                    %>
                    </div>
                  </div><!-- /.box-body -->
             
                
                </form>
              </div>
          </div>
                </section>
              </div><!-- /.box -->

              <!-- Form Element sizes -->
            
      <%@include file="footer.jsp" %>