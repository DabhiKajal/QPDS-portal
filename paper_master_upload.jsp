<%@ page import="javax.servlet.*,javax.servlet.http.*,java.io.*,java.nio.file.*,java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="connect.jsp" %>
<%@ page import="java.nio.file.*" %>
<%
    try {
        // File upload handling
        MultipartRequest mrequest = new MultipartRequest(request, "D:/typroject/qpds/web/paper_pdf", 5048576);

        File f = mrequest.getFile("fileinput"); // Retrieve the uploaded file
        String pdf = f.getName();              // Get the file name
        int paper_id = Integer.parseInt(mrequest.getParameter("paper_id"));

        // Update the database with the PDF file path
        String sql = "UPDATE paper_master SET paper_pdf = ? WHERE paper_id = ?";
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, "paper_pdf/" + pdf);  // Save the relative path to the database
        pstmt.setInt(2, paper_id);
        int rowsUpdated = pstmt.executeUpdate();

        if (rowsUpdated > 0) {
            // Redirect to paper_master.jsp with status and file link
            response.sendRedirect("paper_master.jsp?status=success&file=paper_pdf/" + pdf);
        } else {
            // Alert on failure to find the Paper ID
            out.print("<script>");
            out.print("alert('Upload failed! Paper ID not found.');");
            out.print("window.location.href='paper_master.jsp';");
            out.print("</script>");
        }
    } catch (Exception e) {
        e.printStackTrace();
        // Alert on error during upload
        out.print("<script>");
        out.print("alert('An error occurred while uploading. Please try again.');");
        out.print("window.location.href='paper_master.jsp';");
        out.print("</script>");
    }
%>
