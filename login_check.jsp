<%@ include file="connect.jsp" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    // Check university login
    pstmt1 = conn.prepareStatement("SELECT * FROM university_master WHERE university_email=? AND university_password=?");
    pstmt1.setString(1, username);
    pstmt1.setString(2, password);

    rs1 = pstmt1.executeQuery();
    if (rs1.next()) {
        session.setAttribute("username", username);
        
        response.sendRedirect("university_home.jsp");
    } 
    else {
        // Check college login
        pstmt1 = conn.prepareStatement("SELECT * FROM clg_master WHERE clg_email=? AND clg_password=?");
        pstmt1.setString(1, username);
        pstmt1.setString(2, password);

        rs1 = pstmt1.executeQuery();
        if (rs1.next()) {
            session.setAttribute("username", username);
            session.setAttribute("clg_id", rs1.getInt("clg_id"));
            response.sendRedirect("clg_home.jsp");
        } else {
           
            pstmt1 = conn.prepareStatement("SELECT * FROM examiner_master WHERE e_email=? AND e_password=?");
            pstmt1.setString(1, username);
            pstmt1.setString(2, password);

            rs1 = pstmt1.executeQuery();
            if (rs1.next()) {
                session.setAttribute("username", username);
                session.setAttribute("e_id", rs1.getInt("e_id")); 
                response.sendRedirect("examiner_home.jsp");
            } else {
               
                response.sendRedirect("index1.jsp");
            }
        }
    }
%>
