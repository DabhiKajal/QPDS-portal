
<%@include file="connect.jsp" %>
<%
     int subject_id=Integer.parseInt(request.getParameter("subject_id"));
    String subject_name=request.getParameter("subject_name");
    String subject_description=request.getParameter("subject_description");
    String subject_code=request.getParameter("subject_code");
    int course_id=Integer.parseInt(request.getParameter("course_id"));
    int dept_id=Integer.parseInt(request.getParameter("dept_id"));
    int semester_id=Integer.parseInt(request.getParameter("semester_id"));
    
     
    
    pstmt=conn.prepareStatement("update subject_master set subject_name=?,subject_description=?,subject_code=?,course_id=?,dept_id=?,semester_id=? where subject_id=?");
    
    pstmt.setString(1,subject_name);
    pstmt.setString(2,subject_description);
    pstmt.setString(3,subject_code);
    pstmt.setInt(4,course_id);
    pstmt.setInt(5,dept_id);
    pstmt.setInt(6,semester_id);
     pstmt.setInt(7,subject_id);
    
    
    int i=pstmt.executeUpdate();
    
    if(i==1)
    {
       response.sendRedirect("subject_view.jsp");
    }
    else
    {
         out.println("<script type='text/javascript'>alert('Record Not Inserted');</script>");
    }
    
    pstmt.close();
    conn.close();
%>
