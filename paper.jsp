<%-- 
    Document   : paper
    Created on : 13 Mar, 2025, 3:43:13 PM
    Author     : lakum
--%>

<%@include file="clg_header.jsp" %>     
      <div class="content-wrapper">
        <section class="content-header">
          </section>
        <section class="content">
          <div class="row"> 
            <div class="col-md-8">
              <div class="box box-primary">
                <div class="box-header">
                </div>
                <form role="form" action="getpaper.jsp" method="post" >
                  <div class="box-body">
                    <div class="form-group">
                     <label>Select The Last Date</label>
                      <input type="date" class="form-control" name="et_date" >
                    </div>  
                   <div class="box-footer">
                    <button type="submit" class="btn btn-primary">Search</button>
                  </div>
                   </div>
                  </div>
                </form>
              </div>
          </div>
           </section>
           </div>
  <%@include file="footer.jsp" %>