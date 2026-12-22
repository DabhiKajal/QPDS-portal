<%-- Document : clg_profile Created on : 29 Jan, 2025, 3:01:32 PM Author : lakum --%> 

<%@page contentType="text/html" pageEncoding="windows-1252"%> 
<!DOCTYPE html>
<%@include file="clg_header.jsp"%>
<style>
body {
    font-family: Arial, sans-serif;
}

.bg {
    background-color: #B3C7F9;
    
}

.profile-card {
    background: #fff ;
    border-radius: 10px;
    text-align: center;
    padding: 20px;
    max-width: 1000px;
    margin: auto;
    box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
}

.profile-header {
    background: #000F5E;
    color: white;
    padding: 20px;
    border-top-left-radius: 10px;
    border-top-right-radius: 10px;
}

.profile-header h3 {
    margin: 0;
}

.profile-image {
    margin-top: 10px;
}

.profile-image img {
    width: 120px;
    height: 120px;
    border-radius: 50%;
    transition: transform 0.5s ease-in-out,box-shadow 0.10s;
}
.profile-image img:hover{
    transform: scale(1.2);
    box-shadow: 5px 5px 15px rgba(0,0,0,0.3);
}

.profile-stats {
    display: table;
    width: 100%;
    padding: 20px;
}

.profile-stats div {
    display: table-row;
}

.profile-stats div div {
    display: table-cell;
    width: 50%;
    padding: 10px;
    text-align: left;
}

.profile-stats h4, .profile-stats p {
    margin: 0;
}

.profile-stats h4 {
    font-size: 22px;
    color: #000;
}

.profile-stats p {
    color: #245269;
    font-size: 20px;
}
.up {
    color: white;
    font-size: 25px;
   
   text-transform: uppercase; 
}
.btn-custom{
  
    margin-left: 420px; 
    background-color: #000F5E;
    color: white;
    padding: 10px 20px;
    font-size: 22px;
    font-weight: bold;
    border:none;
    border-radius: 5px;
    cursor: pointer;
    transition: backgrond-color 0.4s,ease-in-out,transform 0.3s ease-in-out,box-shadow 0.3s ease-in-out
}
.btn-custom:hover{
    background-color:#333;
    transform: scale(1.1);
    box-shadow: 0 4px 10px rgba(0,0,0,0.3);
    
}
.btn-custom:active{
    transform: scale(0.95);
    background-color: #333;
}
</style>

<div class="profile-card">
    <div class="bg">
        <div class="profile-header">
            
            <% 
               Integer clg_id = (Integer) session.getAttribute("clg_id");
               if (clg_id != null) {
                   pstmt1 = conn.prepareStatement("SELECT * FROM clg_master WHERE clg_id = ?");
                   pstmt1.setInt(1, clg_id);
                   rs9 = pstmt1.executeQuery();

                   while (rs9.next()) {
            %>
            <h3 class="up"><%=rs9.getString(2)%></h3>
        </div>
        
        <div class="profile-image">
            <img width="120px" height="100px" src="http://localhost:8080/qpds/logo/<%= rs9.getString(12) %>">
        </div>
        <div class="profile-stats">
            <div>
                <div>
                    <h4>College Address:</h4>
                    <p><%=rs9.getString(3)%></p>
                </div>
                <div>
                    <h4>City:</h4>
                    <p><%=rs9.getString(4)%></p>
                </div>
            </div>
            <div>
                <div>
                    <h4>Pincode:</h4>
                    <p><%=rs9.getString(5)%></p>
                </div>
                <div>
                    <h4>Email:</h4>
                    <p><%=rs9.getString(6)%></p>
                </div>
            </div>
            <div>
                <div>
                    <h4>Password:</h4>
                    <p><%=rs9.getString(7)%></p>
                </div>
                <div>
                    <h4>Contact:</h4>
                    <p><%=rs9.getString(8)%></p>
                </div>
            </div>
            <div>
                <div>
                    <h4>Code:</h4>
                    <p><%=rs9.getString(9)%></p>
                </div>
                <div>
                    <h4>Principal Name:</h4>
                    <p><%=rs9.getString(10)%></p>
                </div>
            </div>
            <div>
                <div>
                    <h4>Principal Contact:</h4>
                    <p><%=rs9.getString(11)%></p>
                </div>
            </div>
               
                    <div><a class="btn-custom " href="c_clg_edit.jsp?clg_id=<%=rs9.getInt(1)%>">Edit</a></div>
                </div>    
                    <% 
                   }
               }
            %>
    </div>
</div>
</div>
<%@include file="footer.jsp"%>
