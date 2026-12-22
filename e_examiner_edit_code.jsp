<%@include file="connect.jsp" %>
<%
    String e_photo="";  
   
    MultipartRequest mrequest=new MultipartRequest(request,"D:/typroject/qpds/web/e_photo",5048576);
    File f=mrequest.getFile("e_photo");
   
    
    if(f!=null)
    {
        e_photo=f.getName();
    }
    else
    {
            e_photo=mrequest.getParameter("old_photo");  
    }
    int e_id=Integer.parseInt(mrequest.getParameter("e_id"));
    String e_name=mrequest.getParameter("e_name");
    String e_address=mrequest.getParameter("e_address");
    String e_city=mrequest.getParameter("e_city");
    String e_pincode=mrequest.getParameter("e_pincode");
    String e_email=mrequest.getParameter("e_email");
    String e_password=mrequest.getParameter("e_password");
    String e_contact=mrequest.getParameter("e_contact");
    String e_code=mrequest.getParameter("e_code");
    
    int dept_id=Integer.parseInt(mrequest.getParameter("dept_id"));
    
    
    pstmt1=conn.prepareStatement("update examiner_master set e_name=?,e_address=?,e_city=?,e_pincode=?,e_email=?,e_password=?,e_contact=?,e_photo=?,e_code=?,dept_id=? where e_id=?");
    
    pstmt1.setString(1,e_name);
    pstmt1.setString(2,e_address);
    pstmt1.setString(3,e_city);
    pstmt1.setString(4,e_pincode);
    pstmt1.setString(5,e_email);
    pstmt1.setString(6,e_password);
    pstmt1.setString(7,e_contact);
    pstmt1.setString(8,e_photo);
    pstmt1.setString(9,e_code);
    pstmt1.setInt(10,dept_id);
    pstmt1.setInt(11,e_id);
    
    
    int i=pstmt1.executeUpdate();
    
    if(i==1)
    {
      response.sendRedirect("examiner_profile.jsp");
    }
    else
    {
         out.println("<script type='text/javascript'>alert('Record Not Inserted');</script>");
    }
    
    pstmt1.close();
    conn.close();
%>
