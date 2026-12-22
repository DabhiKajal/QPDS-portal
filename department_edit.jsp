<%@page contentType="text/html" pageEncoding="windows-1252"%>
<!DOCTYPE html>
<%@include file="header.jsp" %>


<%
    
    int dept_id=Integer.parseInt(request.getParameter("dept_id"));
    
    pstmt1=conn.prepareStatement("select * from department_master where dept_id=?");
    pstmt1.setInt(1,dept_id);
    rs1=pstmt1.executeQuery();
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
                <form role="form" action="department_edit_code.jsp" method="post" >
                     <%
                      while(rs1.next())
                       {
                     %>
                  <div class="box-body">
                    <div class="form-group">
                      <label>Enter Department Name</label>
                      <input type="hidden" value="<%=rs1.getString(1)%>" name="dept_id" >
                      <input type="text" class="form-control" value="<%=rs1.getString(2)%>" name="dept_name">
                    </div>
                       <div class="form-group">
                      <label>Enter Department Description</label>
                      <textarea class="form-control" rows="5" name="dept_description" ><%=rs1.getString(3)%></textarea>
                    </div>
                     <div class="form-group">
                      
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