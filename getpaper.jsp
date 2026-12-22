<%@include file="clg_header.jsp" %>
<div class="content-wrapper">
    <div class="container">
        <div class="row pad-botm">
            <div class="col-md-12">
              </div>
            <div class="col-md-12 table-responsive"   >
                <table class="table table-striped" style="border:solid white 5px;margin-top: 20px;"   >
                   <tr>
                        <th>Exam TimeTable Id</th>
                        <th>Exam Name</th>
                        <th>Department</th>
                        <th>Course</th>
                        <th>Semester</th>
                        <th>Subject Name</th>
                        <th>Exam Date</th>
                        <th>Download Paper</th>
                    </tr>
                    <%
                        
                        stmt1=conn.createStatement();
                        rs1=stmt1.executeQuery("select et_id,et_name,dept_id,course_id,semester_id,subject_id,et_date from exam_time_table where et_date='27/03/2025'");
                         while(rs1.next())
                             {
                                 int etid=rs1.getInt("et_id");
                                 String etname=rs1.getString("et_name");
                                int deptid=rs1.getInt("dept_id");
                                int courseid=rs1.getInt("course_id");
                                int semesterid=rs1.getInt("semester_id");
                                int subjectid=rs1.getInt("subject_id");
                                
                                 String etdate=rs1.getString("et_date");
                             
                                stmt2=conn.createStatement();
                                rs2=stmt2.executeQuery("SELECT paper_id,paper_pdf FROM paper_master where subject_id="+subjectid);
                                String pdflink="Not Available";
                                if(rs2.next()){
                                    pdflink="<a href='"+rs2.getString("paper_pdf")+"'target='_blank'>Download PDF </a>";
                                } 
                          %>
                          <tr>
                          <td><%=etid%></td>
                          <td><%=etname%></td>
                          <td><%=deptid%></td>
                          <td><%=courseid%></td>
                          <td><%=semesterid%></td>
                          <td><%=subjectid%></td>
                           <td><%=etdate%></td>
                           <td> <%=pdflink%></td>
                          </tr> 
                  <%
                        }


                  %> 
                </table>
            </div>
        </div>
         </div>
</div>
<%@include file="footer.jsp" %>