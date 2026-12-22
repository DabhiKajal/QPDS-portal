<%@include file="connect.jsp" %>
<%
    
   
 
    
    
    String course_name=request.getParameter("course_name");
    String course_description=request.getParameter("course_description");
    int dept_id=Integer.parseInt(request.getParameter("dept_id"));
    
     
    
    pstmt=conn.prepareStatement("insert into course_master(course_name,course_description,dept_id)values(?,?,?)");
    
    pstmt.setString(1,course_name);
    pstmt.setString(2,course_description);
    pstmt.setInt(3,dept_id);
    
    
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
