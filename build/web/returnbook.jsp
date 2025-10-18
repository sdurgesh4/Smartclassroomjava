<%-- 
    Document   : addproduct
    Created on : Feb 22, 2017, 11:57:37 AM
    Author     : shruti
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
       
        $(document).ready(function(){
           
            var fullDate = new Date()

            var twoDigitMonth = ((fullDate.getMonth()+1) >=10)? (fullDate.getMonth()+1) : '0' + (fullDate.getMonth()+1);
            var twoDigitDate = ((fullDate.getDate()) >= 10)? (fullDate.getDate()) : '0' + (fullDate.getDate());
            
            var currentDate = twoDigitDate + "/" + twoDigitMonth + "/" + fullDate.getFullYear();
            $("#txtactualreturndate").val(currentDate)
            
      });  
        
        $(document).ready(function(){
              
                $("#txtbno").keyup(function(){
                 var l=$("#txtbno").val().length;
                 var bno=$("#txtbno").val()
                 if( l == 10)
                {
          
                $.get("GetBookDetails?bno="+bno,function(data, status){
               
                    if(data!="")
                    {
                        var res = data.split("_");
                        $("#txttitle").val(res[0]);
                        $("#txtid").val(res[1]);
                        $("#txtissuedate").val(res[2]);
                        $("#txtreturndate").val(res[3]);
                        $("#txtdays").val(res[4]);
                        if(res[4]==0)
                        {
                            $("#txtfine").val('0');
                            $("#txtfine").attr('readonly',true);
                            $("#txtamt").val('0');
                        }
                             $("#msg").text(""); 
                        
                        
                    }
                    else
                    {
                        $("#msg").text("Book not issued"); 
                        $("#txttitle").val("");
                        $("#txtid").val("");
                        $("#txtissuedate").val("");
                        $("#txtreturndate").val("");
                        $("#txtdays").val("");
                    }
       
        
                });
                }
                 else if(l>10)
                {
             //      alert('aa');
                $("#msg").text("Invalid Book No.");
                 $("#txttitle").val("");
                 $("#txtid").val("");
                        $("#txtissuedate").val("");
                        $("#txtreturndate").val("");
                        $("#txtdays").val("");
                 
                   
                }
                 else if(l<10)
                {
                    $("#txttitle").val("");
                 $("#txtid").val("");
                        $("#txtissuedate").val("");
                        $("#txtreturndate").val("");
                        $("#txtdays").val("");
                 
                    
                }
        
   
        });
        
        $("#txtfine").keyup(function(){
            
            var days=$("#txtdays").val();
            var fine=$("#txtfine").val()
            
            var amt=days*fine;
            $("#txtamt").val(amt)
            
        
         });
    });
    

        


        $(document).ready(function() {
    $('#frmissuebook').formValidation({
       
        framework: 'bootstrap',
        
        icon: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        
        live:'disabled',
        fields: {
             txtid: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
            txtname: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
            
            txttitle: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
           txtperiod: {
                validators: {
                    notEmpty:{
                         message: 'Please select period'
                    }
                }
            }
        
        }
          
    });
});
        $(document).ready(function() {
            ${msg}
        });
        
        
        $(document).ready(function(){
            $("#txtperiod").click(function(event){
              
                var fullDate = new Date();
                var v= $(this).val();

                 if(v=='week')
                 {
                 
               
                    fullDate.setDate(fullDate.getDate()+7);
                 
                 }
                 else
                 {
                     fullDate.setMonth(fullDate.getMonth()+1);
                 }
                 var twoDigitMonth = ((fullDate.getMonth()+1) >=10)? (fullDate.getMonth()+1) : '0' + (fullDate.getMonth()+1);
                var twoDigitDate = ((fullDate.getDate()) >= 10)? (fullDate.getDate()) : '0' + (fullDate.getDate());
                  
                 var currentDate = twoDigitDate + "/" + twoDigitMonth + "/" + fullDate.getFullYear();
                 $("#txtreturndate").val(currentDate)
                    
            });
        });
     
    </script>
    </head>
    <body>
        
        <%
        
        response.setHeader("Cache-Control","no-cache");
        response.setHeader("Cache-Control","no-store");
        if((String)session.getAttribute("A1")==null)
               {
            response.sendRedirect("home.jsp");
            return;
               }
       
        %>

        <div class="container-fluid" style="padding-top: 80px">
        <div class="row">
            <div class="col-md-offset-4 col-md-4">
       <div class="panel panel-info">
  <div class="panel-heading" ><i class="fa fa-plus-square"></i>&nbsp Return Book</div>
  <div class="panel-body">
      <form id="frmissuebook"   action="ReturnBook" method="post">
          
          <div class="form-group">
                <label  for="txtbno">Book No:</label>
               <input type="text"  class="form-control" id="txtbno" name="txtbno"  >
                <p id="msg" style="color:#a94442"></p>
          </div>
          
          <div class="form-group">
                <label  for="txttitle">Book Title:</label>
                <input type="text" class="form-control" id="txttitle" name="txttitle" readonly="true"  >
                    
           </div>
          
          <div class="form-group">
                <label  for="txtid">Rollno/Faculty ID:</label>
               <input type="text"  class="form-control" id="txtid" name="txtid" readonly="true" >
          </div>
             
           <div class="form-group">
                <label  for="txtissuedate">Issue Date:</label>
                <input type="text" class="form-control" id="txtissuedate" name="txtissuedate" readonly="true">
                    
           </div>
                    
          
           <div class="form-group">
                <label  for="txtreturndate">Original Return Date:</label>
                <input type="text" class="form-control" id="txtreturndate" name="txtreturndate" readonly="true" readonly="true" >
                    
           </div>
          
          <div class="form-group">
                <label  for="txtactualreturndate">Actual Return Date:</label>
                <input type="text" class="form-control" id="txtactualreturndate" name="txtactualreturndate" readonly="true" readonly="true" >
                    
           </div>
          <div class="form-group">
                <label  for="txtdays">Extra Days:</label>
                <input type="text" class="form-control" id="txtdays" name="txtdays" readonly="true"  >
                    
           </div>
          <div class="form-group">
                <label  for="txtfine">Fine/Day:</label>
                <input type="text" class="form-control" id="txtfine" name="txtfine"   >
                    
           </div>
          <div class="form-group">
                <label  for="txttotal">Total fine amt to be paid:</label>
                <input type="text" class="form-control" id="txtamt" name="txtamt" readonly="true"   >
                    
           </div>
 
          <div class="form-group"> 
            <div class="col-md-offset-4 col-md-6">
              <button type="submit" class="btn btn-info btn-block" ><i class="fa fa-plus-circle"></i> Submit</button>
            </div>
          </div>
          
          
      </form>
  </div>
</div>
            </div>
        </div>
        </div>

<div id="modal-msg" class="modal fade" role="dialog" style="padding-top: 200px">
  <div class="modal-dialog modal-sm">

    <!-- Modal content-->
    <div class="modal-content">
      <div class="modal-header bg-success">
        <button type="button" class="close" data-dismiss="modal">&times;</button>
        <h4 class="modal-title " >Success</h4>
      </div>
      <div class="modal-body">
        <p>Book returned successfully.</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
      </div>
    </div>

  </div>
</div>
        
     


    </body>
   
</html>
