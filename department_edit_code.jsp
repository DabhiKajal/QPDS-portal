<%@include file="connect.jsp" %>
<%
    int dept_id=Integer.parseInt(request.getParameter("dept_id"));
    String dept_name=request.getParameter("dept_name");
    String dept_description=request.getParameter("dept_description");
   
    pstmt=conn.prepareStatement("update department_master set dept_name=?,dept_description=? where dept_id=?");
   
    pstmt.setString(1,dept_name);
    pstmt.setString(2,dept_description);
    pstmt.setInt(3,dept_id);
   
    int i=pstmt.executeUpdate();
    
    if(i==1)
    {
       response.sendRedirect("department_view.jsp");
    }
    else
    {
         out.println("<script type='text/javascript'>alert('Record Not Inserted');</script>");
    }
    
    pstmt.close();
    conn.close();
    
    
    
%>








