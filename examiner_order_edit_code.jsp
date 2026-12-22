    <%@include file="connect.jsp" %>
    
    <%@page import="java.text.SimpleDateFormat" %>
    <%@page import="java.util.Date" %>
    <%
        
    int eo_id=Integer.parseInt(request.getParameter("eo_id"));    
    int e_id=Integer.parseInt(request.getParameter("e_id"));
    int dept_id=Integer.parseInt(request.getParameter("dept_id"));
    int course_id=Integer.parseInt(request.getParameter("course_id"));
    int subject_id=Integer.parseInt(request.getParameter("subject_id"));
    int semester_id=Integer.parseInt(request.getParameter("semester_id"));
   
    SimpleDateFormat sdf=new SimpleDateFormat("dd/MM/yyyy");
    String cdate=sdf.format(new Date());
    
    String eo_lastdate=request.getParameter("eo_lastdate");
    
    SimpleDateFormat in=new SimpleDateFormat("yyyy-MM-dd");
    
    SimpleDateFormat op=new SimpleDateFormat("dd/MM/yyyy");
    Date date=in.parse(eo_lastdate);
    
    String fl=op.format(date);  
    
    pstmt=conn.prepareStatement("update examiner_order_master set e_id=?,dept_id=?,course_id=?,subject_id=?,semester_id=?,eo_date=?,eo_lastdate=? where eo_id=?");
    
    pstmt.setInt(1,e_id);
    pstmt.setInt(2,dept_id);
    pstmt.setInt(3,course_id);
    pstmt.setInt(4,subject_id);
    pstmt.setInt(5,semester_id);
    pstmt.setString(6,cdate);
    pstmt.setString(7,fl);
    pstmt.setInt(8,eo_id);
    
     int i=pstmt.executeUpdate();
     
     if(i==1)
    {
       response.sendRedirect("examiner_order_view.jsp");
    }
    else
    {
         out.println("<script type='text/javascript'>alert('Record Not Inserted');</script>");
    }
   
    pstmt.close();
    conn.close();
%>
