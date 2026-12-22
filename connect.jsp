<%@page import="java.sql.*" %>
<%@page import="javax.sql.*" %>


<%@page import="com.oreilly.servlet.MultipartRequest" %>
<%@page import="java.io.File"%>

<%!Connection conn; %>
<%!PreparedStatement pstmt,pstmt1,pstmt2; %>
<%!ResultSet rs,rs0,rs1,rs2,rs3,rs4,rs5,rs6,rs7,rs8,rs9,rs10; %>
<%!Statement stmt,stmt0,stmt1,stmt2,stmt3,stmt4,stmt5,stmt6,stmt7;%>


<%
    Class.forName("com.mysql.jdbc.Driver");
    conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/qpds_db","root","");
%>