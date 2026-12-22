<%-- 
    Document   : clg_add
    Created on : 2 Jan, 2025, 5:44:43 PM
    Author     : lakum
--%>



<%@page contentType="text/html" pageEncoding="windows-1252"%>
<!DOCTYPE html>

<%@include file="header.jsp" %>
 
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
                <form role="form" action="examiner_order_add_code.jsp" method="post" >
                  <div class="box-body">
                     <div class="form-group">
                      <label>Select Examiner Name</label>
                      <select class="form-control" name="e_id" requried>
                            <option value="" disabled selected>Select Examiner Name</option>
                       <%
                       stmt1=conn.createStatement();
                       rs1=stmt1.executeQuery("select * from examiner_master");
                         while(rs1.next())
                         {
                        %>
                       <option value="<%=rs1.getString("e_id")%>"><%=rs1.getString("e_name")%></option>    
                       <%
                         }
                        %>
                      </select>
                      </div> 
                      
                      <div class="form-group">
                      <label>Select Department</label>
                      <select class="form-control" name="dept_id" required>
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
                        <label>Select Subject</label>
                        <select class="form-control" name="subject_id" required>
                            <option value="" disabled selected>Select Subject</option>
                        <%
                        stmt1=conn.createStatement();
                        rs1=stmt1.executeQuery("select * from subject_master");
                        while(rs1.next())
                        {
                         %>
                         <option value="<%=rs1.getString("subject_id")%>"><%=rs1.getString("subject_name")%></option>    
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
                        
                         <div class="form-group">
                     <label>Select The Last Date</label>
                      <input type="date" class="form-control" name="eo_lastdate" >
                    </div>
                      
                     </div>
                      <div class="box-footer">
                    <button type="submit" class="btn btn-primary">Submit</button>
                  </div>
                    </div>
                  </div><!-- /.box-body -->
             
                
                </form>
              </div>
             </section>
          </div>
               
              <!-- /.box -->

              <!-- Form Element sizes -->

      <%@include file="footer.jsp" %>