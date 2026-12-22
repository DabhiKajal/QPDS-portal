
<%@include file="connect.jsp" %>

<%
    MultipartRequest mrequest = new MultipartRequest(request, "D:/typroject/qpds/web/logo", 5048576);
    File f = mrequest.getFile("logo");

    String clg_name = mrequest.getParameter("clg_name");
    String clg_address = mrequest.getParameter("clg_address");
    String clg_city = mrequest.getParameter("clg_city");
    String clg_pincode = mrequest.getParameter("clg_pincode");
    String clg_email = mrequest.getParameter("clg_email");
    String clg_password = mrequest.getParameter("clg_password");
    String clg_contact = mrequest.getParameter("clg_contact");
    String clg_code = mrequest.getParameter("clg_code");
    String principal_name = mrequest.getParameter("principal_name");
    String principal_contact = mrequest.getParameter("principal_contact");
    String logo = f.getName();

   

    pstmt = conn.prepareStatement("insert into clg_master(clg_name, clg_address, clg_city, clg_pincode, clg_email, clg_password, clg_contact, clg_code, principal_name, principal_contact, logo) values (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");

    pstmt.setString(1, clg_name);
    pstmt.setString(2, clg_address);
    pstmt.setString(3, clg_city);
    pstmt.setString(4, clg_pincode);
    pstmt.setString(5, clg_email);
    pstmt.setString(6, clg_password);
    pstmt.setString(7, clg_contact);
    pstmt.setString(8, clg_code);
    pstmt.setString(9, principal_name);
    pstmt.setString(10, principal_contact);
    pstmt.setString(11, logo);

    int i = pstmt.executeUpdate();

    if (i == 1)
    {
        response.sendRedirect("clg_view.jsp");
    }
    else
    {
        out.println("<script type='text/javascript'>alert('Record Not Inserted');</script>");
    }

    pstmt.close();
    conn.close();
%>