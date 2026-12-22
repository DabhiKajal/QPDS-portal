
<!DOCTYPE html>
<%@include file="examiner_header.jsp" %>


<%
    
    int bd_id=Integer.parseInt(request.getParameter("bd_id"));
    
    pstmt1=conn.prepareStatement("select * from examiner_bankdetail where bd_id=?");
    pstmt1.setInt(1,bd_id);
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
                  <h3 class="box-title"></h3>
                </div><!-- /.box-header -->
                <!-- form start -->
                <form role="form" action="bankdetail_edit_code.jsp" method="post" >
                     <%
                      while(rs1.next())
                       {
                     %>
                  <div class="box-body">
                       <div class="form-group">
                      <label>Select Examiner Name</label>
                        <input type="hidden" value="<%=rs1.getString(1)%>" name="bd_id" >
                       <select class="form-control" name="e_id"  requried>
                            <option value="" disabled selected>Select Examiner Name</option>
                       <%
                       stmt1=conn.createStatement();
                       rs2=stmt1.executeQuery("select * from examiner_master");
                         while(rs2.next())
                         {
                        %>
                       <option value="<%=rs2.getString("e_id")%>"><%=rs2.getString("e_name")%></option>    
                       <%
                         }
                        %>
                      </select>
                      </div> 
                      
                    
                      <label>Enter Branch Name</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(3)%>" name="branch_name">
                    </div>
                      
                      <div class="form-group">
                      <label>Enter IFSC Code</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(4)%>" name="ifsc_code">
                    </div>
                      
                       <div class="form-group">
                      <label>Enter Account no</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(5)%>" name="account_no">
                    </div>
                      
                      <div class="form-group">
                      <label>Enter City</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(6)%>" name="city">
                    </div>
                      
                      <div class="form-group">
                      <label>Enter pan no</label>
                      <input type="text" class="form-control" value="<%=rs1.getString(7)%>" name="pan_no">
                    </div>
                    
                     </div>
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