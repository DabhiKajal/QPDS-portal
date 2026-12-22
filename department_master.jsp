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
                <form role="form" action="department_add_code.jsp" method="post" >
                  <div class="box-body">
                    <div class="form-group">
                      <label>Enter Department Name</label>
                      <input type="text" class="form-control" name="dept_name" >
                    </div>       
                       <div class="form-group">
                      <label>Enter Department Description</label>
                     <textarea class="form-control" rows="5" name="dept_description"></textarea>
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
      
             
              <!-- Form Element sizes -->
            


             
           
        


      <%@include file="footer.jsp" %>