<%-- 
    Document   : clg_add
    Created on : 2 Jan, 2025, 5:44:43 PM
    Author     : lakum
--%>



<%@page contentType="text/html" pageEncoding="windows-1252"%>
<!DOCTYPE html>


<%@include file="examiner_header.jsp" %>
 <%
    
    int e_id=Integer.parseInt(request.getParameter("e_id"));
    
    pstmt1=conn.prepareStatement("select * from examiner_master where e_id=?");
    pstmt1.setInt(1,e_id);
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
                <form role="form" action="e_examiner_edit_code.jsp" method="post" enctype="multipart/form-data" >
                  <%
                      while(rs1.next())
                       {
                  %>
                    
                    
                    <div class="box-body">
                    <div class="form-group">
                      <label>Enter Examiner Name</label>
                       <input type="hidden" value="<%=rs1.getString(1)%>" name="e_id" >
                      <input type="text" class="form-control" value="<%=rs1.getString(2)%>" name="e_name" >
                    </div>
                        <div class="form-group">
                      <label>Enter Examiner Address</label>
                     <textarea class="form-control" rows="3" name="e_address"><%=rs1.getString(3)%></textarea>
                       </div>
                     <div class="form-group">
                      <label>Enter Examiner City</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(4)%>" name="e_city">
                    </div>
                      <div class="form-group">
                      <label>Enter Examiner Pincode</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(5)%>" name="e_pincode" >
                    </div>
                      <div class="form-group">
                      <label for="exampleInputEmail1">Enter Examiner Email</label>
                      <input type="email" class="form-control" value="<%=rs1.getString(6)%>" name="e_email"  >
                    </div>
                       <div class="form-group">
                      <label for="exampleInputPassword1">Enter Examiner Password </label>
                      <input type="password" class="form-control" value="<%=rs1.getString(7)%>" name="e_password" >
                    </div>
                     <div class="form-group">
                      <label>Enter Examiner Contact</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(8)%>" name="e_contact" >
                    </div>
                      <div class="form-group">
                      <label>Select Examiner Photo</label>
                      
                     <input type="hidden" name="old_photo" value="<%=rs1.getString(9)%>">
                     <img width="100px" height="100px" src="http://localhost:8080/qpds/e_photo/<%=rs1.getString(9)%>">
                     <input class="form-control" value="<%=rs1.getString(9)%>" type="file" name="e_photo"/>
                    </div>
                       <div class="form-group">
                      <label>Enter Examiner Code</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(10)%>" name="e_code" >
                    </div>
                       <div class="form-group">
                           <label for="exampleInputEmail1">Select Department Name</label>
                      <select class="form-control" name="dept_id">
                                                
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