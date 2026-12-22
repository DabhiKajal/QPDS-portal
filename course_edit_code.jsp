<%@include file="connect.jsp" %>
<% 
    int course_id=Integer.parseInt(request.getParameter("course_id"));
    String course_name=request.getParameter("course_name");
    String course_description=request.getParameter("course_description");
    int dept_id=Integer.parseInt(request.getParameter("dept_id"));
    
    pstmt=conn.prepareStatement("update course_master set course_name=?,course_description=?,dept_id=? where course_id=?");
    
    pstmt.setString(1,course_name);
    pstmt.setString(2,course_description);
    pstmt.setInt(3,dept_id);
    pstmt.setInt(4,course_id);
    
    int i=pstmt.executeUpdate();
    
    if(i==1)
    {
      response.sendRedirect("course_view.jsp");
    }
    else
    {
         out.println("<script type='text/javascript'>alert('Record Not Inserted');</script>");
    }
    
    pstmt.close();
    conn.close();
%>
