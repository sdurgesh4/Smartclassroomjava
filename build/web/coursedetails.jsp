<%-- 
    Document   : displaytrucks
    Created on : Mar 11, 2017, 6:15:17 PM
    Author     : Administrator
  <%
        
        response.setHeader("Cache-Control","no-cache");
        response.setHeader("Cache-Control","no-store");
        if((String)session.getAttribute("A1")==null)
               {
            response.sendRedirect("home.jsp");
            return;
               }
       
        %>

--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <%@include file="head.jsp" %>
        
       
        <script>
            $(document).ready(function() {
          
              
               $("#products_table").load("CourseDetails?sid="+"<%=request.getParameter("sid")%>");
               
					
          
         });
         
         $(document).ready(function(){
  $("#txtsearch").on("keyup", function() {
    var value = $(this).val().toLowerCase();
    $("tbody tr").filter(function() {
      $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1)
    });
  });
});

$(document).ready(function(){
            $('body').on('click','#btn_delete',function(){
               
            $('#modal-msg').modal('show');
            currentRow=$(this).closest("tr");
            sid=currentRow.find("td:eq(0)").text();             
                
            });
        });
        
$(document).ready(function(){
    $( "#btn_del" ).click(function() {
        $("#products_table").load("DeleteStudent?sid="+sid);
    });
});
        </script>
    </head>
    <body>
    

        <div class="container" style="padding-top: 100px">
            <div class="row">
                <div class="col-md-offset-2 col-md-8">
                    <div class="alert alert-success"> <strong>Details of student: <%=request.getParameter("sid")%></strong> </div>
                     <div class="input-group">
    
          <input type="text" class="form-control" placeholder="Search" id="txtsearch">
          <span class="input-group-addon"><i class="glyphicon glyphicon-search"></i></span>
                     </div>
                    <br/>
                    
                    <table  class='table table-striped'><thead><tr><th>Course Name</th><th>Start Date</th><th>Fees</th><th>Fees paid</th><th>Balance</th><th>Payment Details</th></tr></thead>
                        <tbody id='products_table'>
                            
                        </tbody>
                    </table>
                  
                  
        </div>
            </div>
        </div>
        
        
        <div id="modal-msg" class="modal fade" role="dialog" style="padding-top: 200px">
  <div class="modal-dialog modal-sm">

    <!-- Modal content-->
    <div class="modal-content">
      <div class="modal-header  bg-danger">
        <button type="button" class="close" data-dismiss="modal">&times;</button>
        <h4 class="modal-title text-danger" >Delete</h4>
      </div>
      <div class="modal-body">
        <p>Are you sure you want to delete the selected student?</p>
      </div>
      <div class="modal-footer" style="text-align: center">
        <button type="button" id="btn_del" class="btn btn-danger " data-dismiss="modal">Yes</button>
        <button type="button" class="btn btn-danger" data-dismiss="modal" >No</button>
      
      </div>
    </div>

  </div>
</div>
       
    </body>
</html>
