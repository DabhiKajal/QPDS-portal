<%@page contentType="text/html" pageEncoding="windows-1252"%>
<!DOCTYPE html>
<%@include file="clg_header.jsp" %>


<%
    
    int clg_id=Integer.parseInt(request.getParameter("clg_id"));
    pstmt=conn.prepareStatement("select * from clg_master where clg_id=?");
    pstmt.setInt(1,clg_id);          
    rs1=pstmt.executeQuery();
%>
     
      <div class="content-wrapper">
        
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
                <form role="form" action="c_clg_edit_code.jsp" method="post"  enctype="multipart/form-data" >
                     <%
                      while(rs1.next())
                       {
                     %>
                  <div class="box-body">
                    <div class="form-group">
                      <label>Enter College Name</label>
                      <input type="hidden" value="<%=rs1.getString(1)%>" name="clg_id" >
                      <input type="text" class="form-control" value="<%=rs1.getString(2)%>" name="clg_name">
                    </div>
                       <div class="form-group">
                      <label>Enter College Address</label>
                      <textarea class="form-control" rows="3" name="clg_address"><%=rs1.getString(3)%></textarea>
                    </div>
                     <div class="form-group">
                      <label>Enter College City</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(4)%>" name="clg_city">
                    </div>
                      <div class="form-group">
                      <label>Enter College Pincode</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(5)%>"  name="clg_pincode">
                    </div>
                      <div class="form-group">
                      <label for="exampleInputEmail1">Enter College Email</label>
                      <input type="email" class="form-control" value="<%=rs1.getString(6)%>" id="exampleInputEmail1" name="clg_email">
                    </div>
                       <div class="form-group">
                      <label for="exampleInputPassword1">Enter College Password </label>
                      <input type="password" class="form-control" value="<%=rs1.getString(7)%>" id="exampleInputPassword1" name="clg_password">
                    </div>
                     <div class="form-group">
                      <label>Enter College Contact</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(8)%>"  name="clg_contact">
                    </div>
                      <div class="form-group">
                      <label>Enter College Code</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(9)%>"  name="clg_code">
                    </div>
                     <div class="form-group">
                      <label>Enter Principal Name</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(10)%>" name="principal_name">
                    </div>
                      <div class="form-group">
                      <label>Enter Principal Contact</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(11)%>"  name="principal_contact" >
                    </div>
                      <div class="form-group">
                      <label>Select College Logo</label>
                      
                     <input type="hidden" name="old_logo" value="<%=rs1.getString(12)%>">
                     <img width="100px" height="100px" src="http://localhost:8080/qpds/logo/<%=rs1.getString(12)%>">
                     <input class="form-control" value="<%=rs1.getString(12)%>" type="file" name="logo"/>
                    </div>
                      <div class="box-footer">
                    <button type="submit" class="btn btn-primary">Submit</button>
                  </div>
                    </div>
                  </div>
                      <%
                           }
                       %>
                </form>
              </div>
          </div>
                </section>
              </div><!-- /.box -->
<%@include file="footer.jsp" %>