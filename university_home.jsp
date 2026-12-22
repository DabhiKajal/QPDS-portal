
<%@include file="header.jsp" %>

<div class="contact_section1" height="100%">
     
    <div class="container1" height="100%">
        <center>  <h1 class="f1">Admin Dashboard</h1></center>
        <br>
        <div style="margin-left: 300px">
           
                        <%
                
                        stmt1=conn.createStatement();
                        rs1=stmt1.executeQuery("SELECT COUNT(*) FROM subject_master");
                        if (rs1.next()) {
                      %>
    <div class="box_3 col-4 " style="margin-top:20px;">
        <center><img src="s1.png" height="100px" width="100px" style="margin:10px;" ></center>
        <a href="subject_view.jsp">
            <h4 class="food_text">Subject</h4>
            <p align="center" class="p"><%= rs1.getInt(1) %></p>
        </a>
    </div>
    <% } %>
    </div>
    
     <%               
                        stmt2=conn.createStatement();
                        rs2=stmt2.executeQuery("SELECT COUNT(*) FROM course_master");
                        if (rs2.next()) {
                      %>
    <div class="box_1 col-4" style="margin-top:20px;">
        <center><img src="course_logo1.jpg" height="90px" width="90px" style="margin:10px;"></center>
        <a href="course_view.jsp">
            <h4 class="food_text">Course</h4>
            <p align="center"><%= rs2.getInt(1) %></p>
        </a>
    </div>
    <% } %>
      
     
            
            <%
                
                        stmt3=conn.createStatement();
                        rs3=stmt3.executeQuery("SELECT COUNT(*) FROM department_master");
                        if (rs3.next()) {
                      %>
    <div class="box_1 col-4" style="margin-top:20px;">
        <center><img src="department.jpg" height="90px" width="90px" style="margin:10px;"></center>
        <a href="department_view.jsp">
            <h4 class="food_text">Department</h4>
            <p align="center"><%= rs3.getInt(1) %></p>
        </a>
    </div>
    <% } %>
    
    <%
         stmt7=conn.createStatement();
         rs7=stmt7.executeQuery("SELECT COUNT(*) FROM clg_master");
         if (rs7.next()) {
                      %>
    <div class="box_1 col-4" style="margin-top:20px;">
        <center><img src="collage.png" height="90px" width="90px" style="margin:10px;"></center>
        <a href="clg_view.jsp">
            <h4 class="food_text">College</h4>
            <p align="center"><%= rs7.getInt(1) %></p>
        </a>
    </div>
    <% } %>
    
     </div>
</div>
     
      <div class="container1" height="100%"  >
        <div style="margin-left:300px">
     <%
                
                        stmt4=conn.createStatement();
                        rs4=stmt4.executeQuery("SELECT COUNT(*) FROM semester_master");
                        if (rs4.next()) {
                      %>
    <div class="box_2 col-3" style="margin-top:0px;margin-bottom: 100px;">
        <center><img src="sem2.png" height="90px" width="90px" style="margin:10px;"></center>
        <a href="semester_view.jsp">
            <h4 class="food_text">Semester</h4>
            <p align="center"><%= rs4.getInt(1) %></p>
        </a>
    </div>
    <% } %>
    
    
     <%
                stmt5=conn.createStatement();
                        rs5=stmt5.executeQuery("SELECT COUNT(*) FROM examiner_master");
                        if (rs5.next()) {
                      %>
    <div class="box_2 col-3" style="margin-top:0px;">
        <center><img src="examiner.png" height="90px" width="90px" style="margin:10px;"></center>
        <a href="examiner_view.jsp">
            <h4 class="food_text">Examiner</h4>
            <p align="center"><%= rs5.getInt(1) %></p>
        </a>
    </div>
    <% } %>
    
    
     <%
         stmt6=conn.createStatement();
         rs6=stmt6.executeQuery("SELECT COUNT(*) FROM examiner_order_master");
         if (rs6.next()) {
                      %>
    <div class="box_2 col-3" style="margin-top:0px;">
        <center><img src="ex2.png" height="90px" width="90px" style="margin:10px;"></center>
        <a href="examiner_order_view.jsp">
            <h4 class="food_text">Examiner Order</h4>
            <p align="center"><%= rs6.getInt(1) %></p>
        </a>
    </div>
    <% } %>
    
     <%
         stmt7=conn.createStatement();
         rs7=stmt7.executeQuery("SELECT COUNT(*) FROM exam_time_table");
         if (rs7.next()) {
                      %>
    <div class="box_3 col-3" style="margin-top:0px;">
        <center><img src="et3.jpg" height="100px" width="100px" style="margin:10px;"></center>
        <a href="et_view.jsp">
            <h4 class="food_text">Exam Time-Table</h4>
            <p align="center"><%= rs7.getInt(1) %></p>
        </a>
    </div>
    <% } %>
                
                
                
        </div>
    </div>
</div>
    
<%@include file="footer.jsp" %>