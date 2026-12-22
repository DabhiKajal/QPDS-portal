<%@include file="connect.jsp" %>
<%
   
    String semester_name=request.getParameter("semester_name");
    int course_id=Integer.parseInt(request.getParameter("course_id"));
    int dept_id=Integer.parseInt(request.getParameter("dept_id"));
    
     
    
    pstmt=conn.prepareStatement("insert into semester_master(semester_name,course_id,dept_id)values(?,?,?)");
    
    pstmt.setString(1,semester_name);
    pstmt.setInt(2,course_id);
    pstmt.setInt(3,dept_id);
    
    
    int i=pstmt.executeUpdate();
    
    if(i==1)
    {
        out.println("<script type='text/javascript'>alert('Record Inserted');</script>");
    }
    else
    {
         out.println("<script type='text/javascript'>alert('Record Not Inserted');</script>");
    }
    
    pstmt.close();
    conn.close();
%>

