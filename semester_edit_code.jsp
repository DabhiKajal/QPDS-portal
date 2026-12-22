<%@include file="connect.jsp" %>
<%
    int semester_id=Integer.parseInt(request.getParameter("semester_id"));
    String semester_name=request.getParameter("semester_name");
    int course_id=Integer.parseInt(request.getParameter("course_id"));
     int dept_id=Integer.parseInt(request.getParameter("dept_id"));
    
    
    pstmt=conn.prepareStatement("update semester_master set semester_name=?,course_id=?,dept_id=? where semester_id=?");
   
    pstmt.setString(1,semester_name);
    pstmt.setInt(2,course_id);
    pstmt.setInt(3,dept_id);
    pstmt.setInt(4,semester_id);
    
    int i=pstmt.executeUpdate();
    
    if(i==1)
    {
       response.sendRedirect("semester_view.jsp");
    }
    else
    {
         out.println("<script type='text/javascript'>alert('Record Not Inserted');</script>");
    }
    
    pstmt.close();
    conn.close();
    
    
    
%>
