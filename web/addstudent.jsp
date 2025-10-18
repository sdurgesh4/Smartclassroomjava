<%-- 
    Document   : addproduct
    Created on : Feb 22, 2017, 11:57:37 AM
    Author     : 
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
 
        $.get("GetStudentid",function(data, status){
      
        $("#txtpcode").val(data);
      
    });
        
   
});

        
function call()
        {
            if(parseInt($("#txtpic").get(0).files.length)==0)
            {
                
                return false;
            }
            else
                {
                    return true;
                }
        }

        $(document).ready(function() {
    $('#frmaddstudent').formValidation({
       
        framework: 'bootstrap',
        
        icon: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        
        live:'disabled',
        fields: {
            
            txtpname: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
            
            txtaddress: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
            txtclass: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
            txtemailid: {
                validators: {
                    notEmpty:{
                         message: 'The emailid is required'
                    },
                    emailAddress: {message: 'Invalid emailid format'}
                }
            },
             txtmobile: {
                validators: {
                    notEmpty: {},
                    digits: {},
                    phone: {
                        country: 'IN'
                    }
                }
            },
            txtage: {
                validators: {
                    notEmpty: {},
                    digits: {}                    
                }
            },
           
            txtgender: {
                validators: {
                    notEmpty: {message: 'Please select gender'}
                                       
                }
            },
            
            txtpic: {
                validators: {
                    callback: {
                  
                        callback: function(value, validator, $field) {                                              
                            
                                return {
                                    valid: call(),
                                    message:'Please select an image'
                                }   
                        }
                }
            }   
        }
        }
          
    });
});
        $(document).ready(function() {
            ${msg}
        }); 
         $(document).ready(function() {
            ${msg1}
        }); 
        
        $(document).ready(function(){
            $("#txtpic").change(function(event){
                  
                    var tmppath1 = URL.createObjectURL($(this).get(0).files[0]);
                                       
                    $("#img1").fadeIn("fast").attr('src',tmppath1 )
                    
            });
        });
     
    </script>
    </head>
    <body>
        
 
       

        <div class="container-fluid" style="padding-top: 100px">
        <div class="row">
            <div class="col-md-offset-4 col-md-5">
                <legend style="border-bottom:2px solid">Add New Student</legend>
                 <form id="frmaddstudent" class="form-horizontal" action="AddStudent" method="post" enctype="multipart/form-data">
       <div class="panel panel-default">
  <div class="panel-heading" ><i class="fa fa-plus-square"></i>&nbsp Personal Details</div>
  <div class="panel-body">
     
          
          <div class="form-group">
                <label class="control-label col-md-3" for="txtpcode">Student Code:</label>
                <div class="col-md-6">
                    <input type="text"  class="form-control" id="txtpcode" name="txtpcode" readonly="true" >
                </div>
          </div>
          
          <div class="form-group">
                <label class="control-label col-md-3"   for="txtpname">Student Name:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtpname" name="txtpname">
                </div>
                    
           </div>
           <div class="form-group">
                <label class="control-label col-md-3"   for="txtage">Age:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtage" name="txtage">
                </div>
                    
           </div> 
          <div class="form-group">
                <label class="control-label col-md-3"   for="txtgender">Gender:</label>
                <div class="col-md-6">
                    <select class="form-control" id="txtgender" name="txtgender">
                        <option value="">Select Gender</option>
                        <option value="male">Male</option>
                        <option value="female">Female</option>
                        <option value="others">Others</option>                       
                    </select>
                </div>                    
           </div> 
          <div class="form-group">
            <label class="control-label col-md-3"  for="txtaddress">Address:</label>
            <div class="col-md-6">
            <textarea class="form-control" rows="3" id="txtdesc" name="txtaddress"></textarea>
            </div>
          </div>          
            <div class="form-group">
                <label class="control-label col-md-3"   for="txtmobile">Mobile:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtmobile" name="txtmobile"  maxlength="10">
                </div>
                    
           </div>        
          
          <div class="form-group">
                <label class="control-label col-md-3"   for="txtemailid">Email ID:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtemailid" name="txtemailid">
                </div>
                    
           </div>
            <div class="form-group">
                <label class="control-label col-md-3"   for="txtclass">Class:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtclass" name="txtclass">
                </div>
                    
           </div>
          <div class="form-group">
                <label class="control-label col-md-3" for="txtpic">Select pic:</label>
                <div class="col-md-6">
                       <label class="btn btn-default" style="width:100%;height:35px">
                           Browse <input type="file" style="opacity:0;"  id="txtpic" name="txtpic"></input>
                        </label>
                     <img id="img1" class="zoom" style="width:75px;height: 75px;">
                </div> 
                       
           </div> 
  </div>
       </div>
                     
           <div class="form-group"> 
            <div class="col-md-offset-4 col-md-6">
              <button type="submit" class="btn btn-info" ><i class="fa fa-plus-circle"></i> Add Student</button>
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
        <p>Student added successfully.</p>
      </div>
      <div class="modal-footer">
        
        <button type="button" class="btn btn-default" data-dismiss="modal" >Close</button>
       
      </div>
    </div>

  </div>
</div>
        <div id="modal-msg1" class="modal fade" role="dialog" style="padding-top: 200px">
  <div class="modal-dialog modal-sm">

    <!-- Modal content-->
    <div class="modal-content">
      <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal">&times;</button>
        <h4 class="modal-title" >Error</h4>
      </div>
      <div class="modal-body">
        <p>Student with same emailid id already registered.</p>
      </div>
      <div class="modal-footer">
        
        <button type="button" class="btn btn-danger" data-dismiss="modal" >Close</button>
       
      </div>
    </div>

  </div>
</div>
    </body>
   
</html>
