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
           
            var fullDate = new Date()

            var twoDigitMonth = ((fullDate.getMonth()+1) >=10)? (fullDate.getMonth()+1) : '0' + (fullDate.getMonth()+1);
            var twoDigitDate = ((fullDate.getDate()) >= 10)? (fullDate.getDate()) : '0' + (fullDate.getDate());
            
            var currentDate = twoDigitDate + "/" + twoDigitMonth + "/" + fullDate.getFullYear();
            $("#txtissuedate").val(currentDate)
            
      });  
        
        $(document).ready(function(){
             $("#txtid").keyup(function(){
                 
                 var id=$("#txtid").val()
                
                $.get("GetUser?id="+id,function(data, status){
                
                    if(data!="")
                    {
                        $("#txtname").val(data);
                    }
                    else
                    {
                        $("#txtname").val("");
                    }
       
        
                });
           });
                
                $("#txtbno").keyup(function(){
                 var l=$("#txtbno").val().length;
                 var bno=$("#txtbno").val()
                 if( l == 10)
                {
          
                $.get("GetBook?bno="+bno,function(data, status){
               
                    if(data!="")
                    {
                        var res = data.split("-");
                        
                        if(res[5].trim()=='issued')
                        {
                            
                          $("#msg").text("Book already issued to someone"); 
                          $("#txttitle").val("");
                        }
                        else
                        {
                            $("#txttitle").val(res[0]);
                             $("#msg").text(""); 
                        }
                        
                    }
                    else
                    {
                        $("#txttitle").val("");
                    }
       
        
                });
                }
                 else if(l>10)
            {
             //      alert('aa');
                $("#msg").text("Invalid Book No.");
                 $("#txttitle").val("");
                 
                   
            }
        
   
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
  <div class="panel-heading" ><i class="fa fa-plus-square"></i>&nbsp Issue Book</div>
  <div class="panel-body">
      <form id="frmissuebook"   action="IssueBook" method="post">
          
          <div class="form-group">
                <label  for="txtid">Rollno/Faculty ID:</label>
               <input type="text"  class="form-control" id="txtid" name="txtid" >
          </div>
          
          <div class="form-group">
                <label  for="txtname">Name:</label>
                <input type="text" class="form-control" id="txtname" name="txtname" readonly="true" >
                    
           </div>
          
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
                <label  for="txtissuedate">Issue Date:</label>
                <input type="text" class="form-control" id="txtissuedate" name="txtissuedate" readonly="true">
                    
           </div>
          
           <div class="form-group">
                <label  for="txtperiod">Select Period:</label>
                <select class="form-control" id="txtperiod" name="txtperiod">
                    <option value="">Select Period</option>
                    <option value="week">1 Week</option>
                    <option value="month">1 Month</option>
                </select>
         
           </div>
          
           <div class="form-group">
                <label  for="txtreturndate">Return Date:</label>
                <input type="text" class="form-control" id="txtreturndate" name="txtreturndate" readonly="true" >
                    
           </div>
 
       
         
          
          <div class="form-group"> 
            <div class="col-md-offset-4 col-md-6">
              <button type="submit" class="btn btn-info btn-block" ><i class="fa fa-plus-circle"></i> Issue</button>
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
        <p>Book issued successfully.</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
      </div>
    </div>

  </div>
</div>
        
     


    </body>
   
</html>
