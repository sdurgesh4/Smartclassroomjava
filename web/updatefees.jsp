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
        <title>Training & Placement cell</title>
        <%@include file="head.jsp" %>
        
        <%@page import="java.util.*" %>

        
    <script>   
        $(document).ready(function(){
    $("#txtstudent").change(function(){  
        var n=$('option:selected', this).val()
       
         if(n!=''){
         $.get("GetStudentName?sid="+n,function(data, status){
            
                $("#txtname").val(data);    
                $.get("GetCourses1?n="+n,function(data, status){
       
        var res = data.split("-");
        
         $('#txtcourse').empty()
         var option = new Option("Select Course", "")
         $("#txtcourse").append(option);
        for (var i in res) 
        {
                if(res[i]!='')
                {
                    var option = new Option(res[i], res[i])
                    $("#txtcourse").append(option);
                }
            
           
        }
        
    });
        
   
        
        
            });   
         }
         else{
            
              $("#txtname").val('');
              $('#txtcourse').empty()
               var option = new Option("Select Course", "")
         $("#txtcourse").append(option);
         }
        
    });
    
     $("#txtcourse").change(function(){  
        var n=$('option:selected', this).val() 
        var n1=$('#txtstudent').val();
        
         if(n!=''){
         $.get("GetFees1?cname="+n+"&sid="+n1,function(data, status){
                var res = data.split("-");
                $("#txtfees").val(res[0]);
                $("#txtfeespaid").val(res[1])
                $("#txtbalance").val(res[2])
             
        
        
    });   
         }
         else{
              $("#txtfees").val('');
         }
        
    });
});

$(document).ready(function(){
$("#txtamt").keyup(function() {
   var f=$("#txtbalance").val();
   var p=$("#txtamt").val();
   if(f!='' && p!=''){
      
        $("#txtnewbalance").val(parseInt(f)-parseInt(p))
        if(parseInt(f)-parseInt(p)==0){
            
           $("#txtduedate").prop('disabled',true) 
        }
        else{
            $("#txtduedate").prop('disabled',false) 
        }
       if(parseInt(p)>parseInt(f)){
           $("#err1").text("Invalid value")
       }
       else{
           $("#err1").text("")
       }
       
   }
   else{
       $("#txtnewbalance").val(parseInt(f))
   }
});
});
        
 $(document).ready(function(){
   
        $.get("GetStudents1",function(data, status){
       
        var res = data.split("-");
        
        
        for (var i in res) 
        {
                if(res[i]!='')
                {
                    var option = new Option(res[i], res[i])
                    $("#txtstudent").append(option);
                }
            
           
        }
        
    });
    
     
});

    $(function () {
             
                $('#datetimepicker1').datetimepicker({
                    format: 'DD/MM/YYYY',                     
                     minDate:new Date()                    
                   
               }).on('dp.change', function(e) {
            $('#frmassigncourse').formValidation('revalidateField', 'txtstartdate');
           
        });
         });

            $(function () {
               var date = new Date()
               date.setDate(date.getDate() + 1)
              
                $('#datetimepicker2').datetimepicker({
                    format: 'DD/MM/YYYY',                     
                     minDate:new Date()                        
                   
                }).on('dp.change', function(e) {
            $('#frmassigncourse').formValidation('revalidateField', 'txtduedate');
           
        });
         });
 


        $(document).ready(function() {
    $('#frmassigncourse').formValidation({
       
        framework: 'bootstrap',
        
        icon: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        
        live:'disabled',
        fields: {
            
            txtstudent: {
                validators: {
                    notEmpty:{
                         message: 'Please select student'
                    }
                }
            },
            
            txtcourse: {
                validators: {
                    notEmpty:{
                         message: 'Please select course'
                    }
                }
            },
            txtamt: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    },
                    digits:{},
                    greaterThan:{value:0 ,message:"Invalid value"}
                }
            },
            txtmode: {
                validators: {
                    notEmpty:{
                         message: 'Please select mode'
                    }
                }
            },
             txtstartdate: {
                validators: {
                    notEmpty: {message: 'Please select start date'}                   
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
        
 
       

        <div class="container-fluid" style="padding-top: 100px">
        <div class="row">
            <div class="col-md-offset-4 col-md-5">
                <legend style="border-bottom:2px solid">Add New Student</legend>
                 <form id="frmassigncourse" class="form-horizontal" action="UpdateFees" method="post" >
       <div class="panel panel-default">
  <div class="panel-heading" ><i class="fa fa-plus-square"></i>&nbsp Course and Payment Details</div>
  <div class="panel-body">
     
         
         
          <div class="form-group">
                <label class="control-label col-md-3"   for="txtstudent">Student:</label>
                <div class="col-md-6">
                    <select class="form-control" id="txtstudent" name="txtstudent">
                        <option value="">Select Student</option>
                                             
                    </select>
                </div>                    
           </div> 
      <div class="form-group">
                <label class="control-label col-md-3"   for="txtname">Student name:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtname" name="txtname" readonly>
                </div>
                    
           </div>
      
          <div class="form-group">
                <label class="control-label col-md-3"   for="txtcourse">Course:</label>
                <div class="col-md-6">
                    <select class="form-control" id="txtcourse" name="txtcourse">
                        <option value="">Select Course</option>
                                             
                    </select>
                </div>                    
           </div> 
                  
            <div class="form-group">
                <label class="control-label col-md-3"   for="txtfees">Total Fees:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtfees" name="txtfees" readonly>
                </div>
                    
           </div> 
        <div class="form-group">
                <label class="control-label col-md-3"   for="txtfeespaid">Fees paid:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtfeespaid" name="txtfeespaid" readonly >
                <div id="err" style="color: #a94442;"></div>    
                </div>
                  
           </div>  
       

        <div class="form-group">
                <label class="control-label col-md-3"   for="txtbalance">Balance Fees:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtbalance" name="txtbalance" readonly >
                </div>
                    
           </div> 
        <div class="form-group">
                <label class="control-label col-md-3"   for="txtamt">Amount:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtamt" name="txtamt" >
                <div id="err1" style="color: #a94442;"></div>    
                </div>
                  
           </div> 
       <div class="form-group">
                <label class="control-label col-md-3"   for="txtnewbalance">New Balance:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtnewbalance" name="txtnewbalance" readonly >
                </div>
                    
           </div> 
           <div class="form-group">
                <label class="control-label col-md-3"   for="txtmode">Payment mode:</label>
                <div class="col-md-6">
                    <select class="form-control" id="txtmode" name="txtmode">
                        <option value="">Select Payment mode</option>
                        <option value="cash">Cash</option>
                        <option value="cheque">Cheque</option>
                        <option value="card">Card</option>
                                             
                    </select>
                </div>                    
           </div> 
          <div class="form-group">
                <label class="control-label col-md-3"   for="txtduedate">Balance Fees Due Date:</label>
                <div class="col-md-6">    
                       
                        <div class='input-group date' id='datetimepicker2' >
                    <input type='text' class="form-control" name="txtduedate" id="txtduedate" >
                    <span id="stt1"></span>
                    <span class="input-group-addon"  >
                        <span class="glyphicon glyphicon-calendar"  ></span>
                    </span>
                </div>
                      
          </div>
          </div>
                     
           
         
  </div>
       </div>
                     
           <div class="form-group"> 
            <div class="col-md-offset-4 col-md-6">
              <button type="submit" class="btn btn-info" ><i class="fa fa-plus-circle"></i> Update</button>
            </div>
          </div>
                     </form>
             
        </div>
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
        <p>Fees updated successfully</p>
      </div>
      <div class="modal-footer">
        
        <button type="button" class="btn btn-default" data-dismiss="modal" >Close</button>
       
      </div>
    </div>

  </div>
</div>
       
    </body>
   
</html>
