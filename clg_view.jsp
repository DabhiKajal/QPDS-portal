
<%@include file="header.jsp" %>

<script>
            function deletedata(clg_id)
            {
                if(confirm("Are you sure you want to delete this record?"))
                {
                        window.location.href="clg_view.jsp?clg_id="+clg_id;
                }
            }
</script>   
<% 
           if(request.getParameter("clg_id")!=null)
           {
           int clg_id=Integer.parseInt(request.getParameter("clg_id"));
           pstmt1=conn.prepareStatement("delete from clg_master where clg_id=?");
           pstmt1.setInt(1,clg_id);
           pstmt1.executeUpdate();
           }
 %>


<div class="content-wrapper">
         <div class="container">
        <div class="row pad-botm">
            <div class="col-md-12">
                <h4 class="header-line"></h4>
            </div>
            <div class="col-md-12 table-responsive">
                <table class="table table-bordered table-striped">
                    <tr>
                    <th>College Id</th>
                    <th>College Name</th>
                    <th>College Address</th>
                    <th>College City</th>
                    <th>College Pincode</th>
                    <th>College Email</th>
                    <th>College Password</th>
                    <th>College Contact</th>
                    <th>College Code</th>
                    <th>Principal Name</th>
                    <th>Principal Contact</th>
                    <th>College Logo</th>
                    <th>Edit</th>
                    <th>Delete</th>
                    </tr>
                    <%
                        stmt1=conn.createStatement();
                        rs1=stmt1.executeQuery("select * from clg_master");
                        while(rs1.next())
                        {
                    %>
                    <tr>
                        <td><%=rs1.getInt(1)%></td>
                        <td><%=rs1.getString(2)%></td>
                        <td><%=rs1.getString(3)%></td>
                        <td><%=rs1.getString(4)%></td>
                        <td><%=rs1.getString(5)%></td>
                        <td><%=rs1.getString(6)%></td>
                        <td><%=rs1.getString(7)%></td>
                        <td><%=rs1.getString(8)%></td>
                        <td><%=rs1.getString(9)%></td>
                        <td><%=rs1.getString(10)%></td>
                        <td><%=rs1.getString(11)%></td>
                        <td><img width="100px" height="100px" src="<%="http://localhost:8080/qpds/logo/"+rs1.getString(12)%>"></td>
                       <% 
                         int clg_id=rs1.getInt(1);
                       %> 
                        <td><a class="btn btn-success" href="clg_edit.jsp?clg_id=<%=rs1.getInt(1)%>">Edit</a></td>
                        <td><button class="btn btn-danger" onclick="deletedata(<%=clg_id%>)">Delete</button></td>
                        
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