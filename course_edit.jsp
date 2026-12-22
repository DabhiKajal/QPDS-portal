<%-- 
    Document   : clg_add
    Created on : 2 Jan, 2025, 5:44:43 PM
    Author     : lakum
--%>



<%@page contentType="text/html" pageEncoding="windows-1252"%>
<!DOCTYPE html>
<%@include file="header.jsp" %>

 <%
    
    int course_id=Integer.parseInt(request.getParameter("course_id"));
    
    pstmt1=conn.prepareStatement("select * from course_master where course_id=?");
    pstmt1.setInt(1,course_id);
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
                <form role="form" action="course_edit_code.jsp" method="post" >
                      <%
                      while(rs1.next())
                       {
                      %>
                  <div class="box-body">
                    <div class="form-group">
                      <label>Enter Course Name</label>
                       <input type="hidden" value="<%=rs1.getString(1)%>" name="course_id" >
                      <input type="text" class="form-control" value="<%=rs1.getString(2)%>" name="course_name" >
                    </div>
                       <div class="form-group">
                      <label>Enter Course Description</label>
                     <textarea class="form-control" rows="3" name="course_description" ><%=rs1.getString(3)%></textarea>
                       </div>
                       <div class="form-group">
                                            <label>Select Department Name</label>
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
                      
                     </div>
                      <div class="box-footer">
                    <button type="submit" class="btn btn-primary">Submit</button>
                  </div>
                    </div>
                  </div><!-- /.box-body -->
                 <%
                          }
                 %>
                
                </form>
              </div>
          </div>
                </section>
              </div><!-- /.box -->

              <!-- Form Element sizes -->
            


             
           
        


      <%@include file="footer.jsp" %>