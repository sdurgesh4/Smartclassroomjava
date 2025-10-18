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
 
        $.get("GetBookid",function(data, status){
       
        $("#txtbno").val(data);
    });
        
   
});

        


        $(document).ready(function() {
    $('#frmaddbook').formValidation({
       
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
  <div class="panel-heading" ><i class="fa fa-plus-square"></i>&nbsp Add New Book</div>
  <div class="panel-body">
      <form id="frmaddbook"   action="AddBook" method="post">
          
          <div class="form-group">
                <label  for="txtbno">Book No:</label>
               <input type="text"  class="form-control" id="txtbno" name="txtbno" readonly="true" >
          </div>
          
          <div class="form-group">
                <label  for="txttitle">Book Title:</label>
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
            <div class="col-md-offset-4 col-md-6">
              <button type="submit" class="btn btn-info btn-block" ><i class="fa fa-plus-circle"></i> Add Book</button>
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
        <p>Book added successfully.</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
      </div>
    </div>

  </div>
</div>
        
     


    </body>
   
</html>
