<%@include file="connect.jsp" %>
<%
   
  
    int e_id=Integer.parseInt(request.getParameter("e_id"));
      String branch_name=request.getParameter("branch_name");
      String ifsc_code=request.getParameter("ifsc_code");
      String account_no=request.getParameter("account_no");
       String city=request.getParameter("city");
        String pan_no=request.getParameter("pan_no");
      int bd_id=Integer.parseInt(request.getParameter("bd_id"));
   
    
                                  
    
    pstmt=conn.prepareStatement("update examiner_bankdetail set e_id=?,branch_name=?,ifsc_code=?,account_no=?,city=?,pan_no=? where bd_id=?");
    
  
    pstmt.setInt(1,e_id);
    pstmt.setString(2,branch_name);
    pstmt.setString(3,ifsc_code);
    pstmt.setString(4,account_no);
    pstmt.setString(5,city);
    pstmt.setString(6,pan_no);
     pstmt.setInt(7,bd_id);
   
    
    
    int i=pstmt.executeUpdate();
    
    if(i==1)
    {
        response.sendRedirect("bankdetail_view.jsp");
    }
    else
    {
         out.println("<script type='text/javascript'>alert('Record Not Inserted');</script>");
    }
    
    pstmt.close();
    conn.close();
%>

