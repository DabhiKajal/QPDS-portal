    <%@include file="connect.jsp" %>
    
    <%@page import="java.text.SimpleDateFormat" %>
    <%@page import="java.util.Date" %>
    <%
   
    int dept_id=Integer.parseInt(request.getParameter("dept_id"));
    int course_id=Integer.parseInt(request.getParameter("course_id"));
    
    int semester_id=Integer.parseInt(request.getParameter("semester_id"));
    int subject_id=Integer.parseInt(request.getParameter("subject_id"));
   
    SimpleDateFormat sdf=new SimpleDateFormat("dd/MM/yyyy");
   
    String et_date=request.getParameter("et_date");
    SimpleDateFormat in=new SimpleDateFormat("yyyy-MM-dd");
    SimpleDateFormat op=new SimpleDateFormat("dd/MM/yyyy");
    Date date=in.parse(et_date);
    String fl=op.format(date);
    pstmt=conn.prepareStatement("insert into exam_time_table(et_name,dept_id,course_id,semester_id,subject_id,et_date)values(?,?,?,?,?,?)");
    pstmt.setString(1,et_name);
    pstmt.setInt(2,dept_id);
    pstmt.setInt(3,course_id);
    pstmt.setInt(4,semester_id);
    pstmt.setInt(5,subject_id);
    pstmt.setString(6,fl);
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
