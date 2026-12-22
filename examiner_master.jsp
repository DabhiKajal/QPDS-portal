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
                <form role="form" action="examiner_add_code.jsp" method="post" enctype="multipart/form-data" >
                  <div class="box-body">
                    <div class="form-group">
                      <label>Enter Examiner Name</label>
                      <input type="text" class="form-control" name="e_name" >
                    </div>
                        <div class="form-group">
                      <label>Enter Examiner Address</label>
                     <textarea class="form-control" rows="3" name="e_address"></textarea>
                       </div>
                     <div class="form-group">
                      <label>Enter Examiner City</label>
                      <input type="text" class="form-control" name="e_city">
                    </div>
                      <div class="form-group">
                      <label>Enter Examiner Pincode</label>
                      <input type="text" class="form-control" name="e_pincode" >
                    </div>
                      <div class="form-group">
                      <label for="exampleInputEmail1">Enter Examiner Email</label>
                      <input type="email" class="form-control" name="e_email"  >
                    </div>
                       <div class="form-group">
                      <label for="exampleInputPassword1">Enter Examiner Password </label>
                      <input type="password" class="form-control" name="e_password" >
                    </div>
                     <div class="form-group">
                      <label>Enter Examiner Contact</label>
                      <input type="text" class="form-control" name="e_contact" >
                    </div>
                      <div class="form-group">
                      <label>Select Examiner Photo</label>
                      
                      <input type="file" class="form-control" name="e_photo" >
                    </div>
                       <div class="form-group">
                      <label>Enter Examiner Code</label>
                      <input type="text" class="form-control" name="e_code" >
                    </div>
                       <div class="form-group">
                           <label for="exampleInputEmail1">Select Department Name</label>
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