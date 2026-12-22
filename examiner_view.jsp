<%@include file="header.jsp" %>
<script>
            function deletedata(e_id)
            {
                if(confirm("Are you sure you want to delete this record?"))
                {
                        window.location.href="examiner_view.jsp?e_id="+e_id;
                }
            }
</script>   
<% 
           if(request.getParameter("e_id")!=null)
           {
           int e_id=Integer.parseInt(request.getParameter("e_id"));
           pstmt1=conn.prepareStatement("delete from examiner_master where e_id=?");
           pstmt1.setInt(1,e_id);
           pstmt1.executeUpdate();
           }
 %>

<div class="content-wrapper">
         <div class="container">
        <div class="row pad-botm">
            <div class="col-md-12">
                <h4 class="header-line"></h4>
            </div>
            <div class="col-md-12 table-responsive" >
                <table class="table table-bordered table-striped">
                    <tr>
                    <th>Examiner Id</th>
                    <th>Examiner Name</th>
                    <th>Examiner Address</th>
                    <th>Examiner City</th>
                    <th>Examiner Pincode</th>
                    <th>Examiner Email</th>
                    <th>Examiner Password</th>
                    <th>Examiner Contact</th>
                    <th>Examiner Photo</th>
                    <th>Examiner Code</th>
                    <th>Department</th>
                    
                    <th>Delete</th>
                    </tr>
                    <%
                        stmt1=conn.createStatement();
                        rs1=stmt1.executeQuery("select * from examiner_master");
                        while(rs1.next())
                        {
                    %>
                    <tr>
                        <td><%=rs1.getInt(1)%> </td>
                        <td><%=rs1.getString(2)%></td>
                        <td><%=rs1.getString(3)%></td>
                        <td><%=rs1.getString(4)%></td>
                        <td><%=rs1.getString(5)%></td>
                        <td><%=rs1.getString(6)%></td>
                        <td><%=rs1.getString(7)%></td>
                        <td><%=rs1.getString(8)%></td>
                        <td><img width="100px" height="100px" src="<%="http://localhost:8080/qpds/e_photo/"+rs1.getString(9)%>"></td>
                        <td><%=rs1.getString(10)%></td>
                        <td>
                            <%
                            int dept_id=rs1.getInt(11);
                            pstmt1=conn.prepareStatement("select * from department_master where dept_id=?");
                            pstmt1.setInt(1,dept_id);
                            rs2=pstmt1.executeQuery();
                            while(rs2.next())
                            {
                                out.println(""+rs2.getString(2)); 
                            }
                             int e_id=rs1.getInt(1);
                            %> 
                        </td>
                        
                   
                       
                        
                        <td><button class="btn btn-danger" onclick="deletedata(<%=e_id%>)">Delete</button></td>
                         </tr>
                  <%
                        }
                  %> 
                </table>
            </div>
            
        </div>
         </div>
</div>
<%@include file="footer.jsp" %>