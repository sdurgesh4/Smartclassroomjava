<%-- 
    Document   : signup1
    Created on : Jan 9, 2017, 5:22:15 PM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Digital Library</title>
        <%@include file="head.jsp" %>
        <script>
              $(document).ready(function() {
            ${msg}
        });
            


         $(document).ready(function() {
          
              
               $("#document_table").load("GetBooks");
               
               
					
          
         });
         
         $(document).ready(function(){
  $("#txtsearch").on("keyup", function() {
    var value = $(this).val().toLowerCase();
    $("tbody tr").filter(function() {
      $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1)
    });
  });
});

 
        
 
        
       
        </script>
    </head>
    <body>
       
        <div class="row" style="padding-top:100px" >
         <div class="col-md-4 col-md-offset-4" >
           
             <legend style="border-bottom:2px solid">Download Book</legend>
             
             <div class="input-group"  >
    
          <input type="text" class="form-control" placeholder="Search" id="txtsearch" >
          <span class="input-group-addon"><i class="glyphicon glyphicon-search"></i></span>
                     </div>
                    
                    <table  class='table table-striped'><thead><tr><th>Name</th><th>Cost</th><th>Download</th></tr></thead>
                        <tbody id='document_table'>
                            
                        </tbody>
                    </table>
            
             
                
          
          
          
                               
            </div>
             
    </div>
      <div id="modal-msg" class="modal fade" role="dialog" style="padding-top: 200px">
  <div class="modal-dialog modal-sm">

    <!-- Modal content-->
    <div class="modal-content">
      <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal">&times;</button>
        <h4 class="modal-title" >Success</h4>
      </div>
      <div class="modal-body">
        <p>Document downloaded successfully.</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
      </div>
    </div>

  </div>
</div>
             
             <div id="modal-progress" class="modal fade" role="dialog" style="padding-top: 200px">
  <div class="modal-dialog modal-sm">

    <div class="modal-content">
      <div class="modal-header  bg-primary">
        
        <h4 class="modal-title" >Downloading Document....</h4>
      </div>
      <div class="modal-body">
        <div class="progress progress-striped active">
  <div class="progress-bar"  role="progressbar" aria-valuenow="100" aria-valuemin="0" aria-valuemax="100" style="width: 100%">
  </div>
      </div>
      
    </div>
    
     
    </div>
  </div>
             </div>
    </body>
</html>
