<%-- 
    Document   : clg_add
    Created on : 2 Jan, 2025, 5:44:43 PM
    Author     : lakum
--%>



<%@page contentType="text/html" pageEncoding="windows-1252"%>
<!DOCTYPE html>
<%@include file="examiner_header.jsp"%>
 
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
                <form role="form" action="bankdetail_add_code.jsp" method="post" >
                  <div class="box-body">
                   
                       <div class="form-group">
                        <label>Examiner Name</label>
                        <select class="form-control" name="e_id" required> 
                            <option value="" disabled selected>Select Examiner</option>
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
                      <label>Enter Branch Name</label>
                      <input type="text" class="form-control" name="branch_name" required>
                    </div>
                         
                      <div class="form-group">
                      <label>Enter IFSC Code</label>
                      <input type="text" class="form-control" name="ifsc_code" required>
                    </div>
                        
                      <div class="form-group">
                      <label>Enter Account Number</label>
                      <input type="text" class="form-control" name="account_no" required>
                    </div>   
                         
                          <div class="form-group">
                      <label>Enter Your City</label>
                      <input type="text" class="form-control" name="city" required>
                    </div>   
                         
                          <div class="form-group">
                      <label>Enter PanCard Number</label>
                      <input type="text" class="form-control" name="pan_no" required>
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