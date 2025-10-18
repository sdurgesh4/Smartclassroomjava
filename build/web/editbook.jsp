<%-- 
    Document   : addproduct
    Created on : Feb 22, 2017, 11:57:37 AM
    Author     : shruti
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
    $("#btn_reset").click(function(){
          $("#txttitle").val("");
            $("#txtbno").val("");
           $("#txtauthor").val("");
            $("#txtpublisher").val("");
            $("#txtedition").val("");
           $("#txtprice").val("");
           
           $("#txtbno").removeAttr("readonly");
           
    });
});

 
        
        $(document).ready(function(){
    $("#txtbno").keyup(function(){
       
        var l=$("#txtbno").val().length;
        var bno=$("#txtbno").val()
        if( l == 10)
        {
            $.get("GetBook?bno="+bno,function(data, status){
               
               if(data!="")
               {
                    var res = data.split("-");
                    $("#txttitle").val(res[0]);
                  $("#txtauthor").val(res[1]);
                     $("#txtpublisher").val(res[2]);
                    
                    $("#txtedition").val(res[3]);
                    $("#txtprice").val(res[4]);
                    
                    $("#txtbno").attr("readonly", "true");
                    $("#msg").text("");                    
                    

               }
               else
               {
                       $("#msg").text("Invalid Book No.");
               }
            
        
    });
        }
         else if(l>10)
            {
             //      alert('aa');
                $("#msg").text("Invalid Book No.");
                 $("#txttitle").val("");
                  $("#txtauthor").val("");
                   $("#txtpublisher").val("");
                   $("#txtprice").val("");
                   $("#txtedition").val("");
                   
            }
       
    });
});
        
      

        



        $(document).ready(function() {
    $('#frmeditbook').formValidation({
       
        framework: 'bootstrap',
        
        icon: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        
        live:'disabled',
        fields: {
            
            txttitle: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
            
            txtauthor: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
           txtpublisher: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
            txtedition: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
	   
	     txtprice: {
                validators: {
                    notEmpty: {
                        message: 'Value is required'
                        
                    },
		    digits:{},
		    greaterThan: {
                        value: 1,
                        message: 'The value must be greater than or equal to 1'
                    }
                 }
            }
     
        
        }
          
    });
});
        $(document).ready(function() {
            ${msg}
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
  <div class="panel-heading" ><i class="fa fa-plus-square"></i>&nbsp Edit Book</div>
  <div class="panel-body">
      <form id="frmeditbook" action="EditBook" method="post">
          
          <div class="form-group">
                <label  for="txtbno">Book No:</label>
               <input type="text"  class="form-control" id="txtbno" name="txtbno">
               <p id="msg" style="color:#a94442"></p>

          </div>
          
          <div class="form-group">
                <label  for="txtpname">Book Title:</label>
                <input type="text" class="form-control" id="txttitle" name="txttitle">
                    
           </div>
          
           <div class="form-group">
                <label  for="txtauthor">Author:</label>
                <input type="text" class="form-control" id="txtauthor" name="txtauthor">
                    
           </div>
          
           <div class="form-group">
                <label  for="txtpublisher">Publisher:</label>
                <input type="text" class="form-control" id="txtpublisher" name="txtpublisher">
                    
           </div>
          
           <div class="form-group">
                <label  for="txtedition">Edition:</label>
                <input type="text" class="form-control" id="txtedition" name="txtedition">
                    
           </div>
 
       
          <div class="form-group">
                <label  for="txtprice">Price:</label>
                
                     <div class="input-group">
                         <span class="input-group-addon"><i class="fa fa-rupee"></i></span>
                        <input type="text" class="form-control" id="txtprice" name="txtprice">
                    
                    </div>
                 
          </div>    
          <div class="form-group"> 
            <div class="col-md-offset-2 col-md-4">
              <button type="submit" class="btn btn-info btn-block" ><i class="fa fa-plus-circle"></i> Save</button>
            </div>
              <div class="col-md-4">
             <button type="button" id="btn_reset" class="btn btn-info btn-block" ><i class="fa fa-ban"></i> Reset</button>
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
        <h4 class="modal-title" >Success</h4>
      </div>
      <div class="modal-body">
        <p>Book details updated successfully.</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
      </div>
    </div>

  </div>
</div>
        
      


    </body>
    <div id="div1">
        
    </div>
</html>
