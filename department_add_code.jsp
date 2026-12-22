<%@include file="connect.jsp" %>
<%
    
   
 
    
    
    String dept_name=request.getParameter("dept_name");
    String dept_description=request.getParameter("dept_description");
    
    
    
    pstmt=conn.prepareStatement("insert into department_master(dept_name,dept_description)values(?,?)");
    
    pstmt.setString(1,dept_name);
    pstmt.setString(2,dept_description);
   
    
    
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
