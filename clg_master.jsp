<%@page contentType="text/html" pageEncoding="windows-1252"%>
<!DOCTYPE html>
<%@include file="header.jsp" %>
 


     
      <div class="content-wrapper">
        
        <section class="content-header">
          
        </section>

        <!-- Main content -->
        <section class="content">
          <div class="row">
            <!-- left column -->
            <div class="col-md-12">
              <!-- general form elements -->
              <div class="box box-primary">
                <div class="box-header">
                  
                </div><!-- /.box-header -->
                <!-- form start -->
                <form role="form" action="clg_add_code.jsp" method="post" enctype="multipart/form-data" >
                  <div class="box-body">
                    <div class="form-group">
                      <label>Enter College Name</label>
                      <input type="text" class="form-control" name="clg_name" required>
                    </div>
                       <div class="form-group">
                      <label>Enter College Address</label>
                      <textarea class="form-control" rows="3" name="clg_address" required ></textarea>
                    </div>
                     <div class="form-group">
                      <label>Enter College City</label>
                      <input type="text" class="form-control" name="clg_city" required >
                    </div>
                      <div class="form-group">
                      <label>Enter College Pincode</label>
                      <input type="text" class="form-control"  name="clg_pincode" required >
                    </div>
                      <div class="form-group">
                      <label for="exampleInputEmail1">Enter College Email</label>
                      <input type="email" class="form-control" id="exampleInputEmail1" name="clg_email" required >
                    </div>
                       <div class="form-group">
                      <label for="exampleInputPassword1">Enter College Password </label>
                      <input type="password" class="form-control" id="exampleInputPassword1" name="clg_password" required >
                    </div>
                     <div class="form-group">
                      <label>Enter College Contact</label>
                      <input type="text" class="form-control"  name="clg_contact" required>
                    </div>
                      <div class="form-group">
                      <label>Enter College Code</label>
                      <input type="text" class="form-control"  name="clg_code" required>
                    </div>
                     <div class="form-group">
                      <label>Enter Principal Name</label>
                      <input type="text" class="form-control" name="principal_name" required>
                    </div>
                      <div class="form-group">
                      <label>Enter Principal Contact</label>
                      <input type="text" class="form-control"  name="principal_contact" required>
                    </div>
                       <div class="form-group">
                      <label>Select College Photo</label>                      
                      <input type="file" class="form-control" name="logo" >
                    </div>
                      <div class="box-footer">
                    <button type="submit" class="btn btn-primary">Submit</button>
                  </div>
                      
                    </div>
                    </form>
                  </div><!-- /.box-body -->
             
                
                
              </div>
          </div>
                </section>
              </div><!-- /.box -->

              <!-- Form Element sizes -->
            


             
           
        


      <%@include file="footer.jsp" %>