<%-- 
    Document   : clg_add
    Created on : 2 Jan, 2025, 5:44:43 PM
    Author     : lakum
--%>


<%@include file="header.jsp"%>
<%@page contentType="text/html" pageEncoding="windows-1252"%>
<!DOCTYPE html>

 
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
                <form role="form" action="subject_add_code.jsp" method="post" >
                  <div class="box-body">
                    <div class="form-group">
                      <label>Enter Subject Name</label>
                      <input type="text" class="form-control" name="subject_name" required>
                    </div>
                      <div class="form-group">
                      <label>Enter Subject Description</label>
                      <textarea class="form-control" rows="3" name="subject_description" required ></textarea>
                    </div>
                      <div class="form-group">
                      <label>Enter Subject Code</label>
                      <input type="text" class="form-control" name="subject_code" required>
                       </div>
                       <div class="form-group">
                     
                        <label>Select Course</label>
                        <select class="form-control" name="course_id" required>
                         <option value="" disabled selected>Select Course </option>                       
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
                      <select class="form-control" name="dept_id" required>
                          <option value="" disabled selected>Select Department Name</option>
                                                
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
                 <div class="form-group">
                      <label>Select Semester</label>
                      <select class="form-control" name="semester_id" required>
                          <option value="" disabled selected>Select Semester</option>
                                                
                                                <%
                                                    stmt1=conn.createStatement();
                                                    rs1=stmt1.executeQuery("select * from semester_master");
                                                    while(rs1.next())
                                                    {
                                                %>
                                                <option value="<%=rs1.getString("semester_id")%>"><%=rs1.getString("semester_name")%></option>    
                                                <%
                                                    }
                                                %>
                                                
                                            </select>
                      </div>                                
                     </div>
                      <div class="box-footer">
                    <button type="submit" class="btn btn-primary">Submit</button>
                  </div>
                    </div>
                  </div><!-- /.box-body -->
             
                
                </form>
              </div>
          </div>
                </section>
              </div><!-- /.box -->

              <!-- Form Element sizes -->
            
      <%@include file="footer.jsp" %>