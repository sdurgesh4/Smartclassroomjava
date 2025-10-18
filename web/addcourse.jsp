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




        


        $(document).ready(function() {
    $('#frmaddcourse').formValidation({
       
        framework: 'bootstrap',
        
        icon: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        
        live:'disabled',
        fields: {
            
            txtcname: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
            
            txtcc: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
            
             txtduration: {
                validators: {
                    notEmpty: {},
                    digits: {}
                    
                }
            },
            txtfees: {
                validators: {
                    notEmpty: {},
                    digits: {},
                    greaterThan: {value:100,message:'Invalid value'}   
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
        
       
     
    </script>
    </head>
    <body>
        
 
       

        <div class="container-fluid" style="padding-top: 100px">
        <div class="row">
            <div class="col-md-offset-4 col-md-5">
                <legend style="border-bottom:2px solid">Add New Course</legend>
                 <form id="frmaddcourse" class="form-horizontal" action="AddCourse" method="post">
       <div class="panel panel-default">
  <div class="panel-heading" ><i class="fa fa-plus-square"></i>&nbsp Course Details</div>
  <div class="panel-body">
     
          
                    
          <div class="form-group">
                <label class="control-label col-md-3"   for="txtcname">Course Name:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtcname" name="txtcname">
                </div>
                    
           </div>
          
          <div class="form-group">
            <label class="control-label col-md-3"  for="txtcc">Course Contents:</label>
            <div class="col-md-6">
            <textarea class="form-control" rows="3" id="txtcc" name="txtcc"></textarea>
            </div>
          </div>          
            <div class="form-group">
                <label class="control-label col-md-3"   for="txtduration">Duration (months):</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtduration" name="txtduration"  maxlength="2">
                </div>
                    
           </div>        
          
          <div class="form-group">
                <label class="control-label col-md-3"   for="txtfees">Fees:</label>
                <div class="col-md-6">
                <input type="text" class="form-control" id="txtfees" name="txtfees">
                </div>
                    
           </div>
           
          
  </div>
       </div>
                     
           <div class="form-group"> 
            <div class="col-md-offset-4 col-md-6">
              <button type="submit" class="btn btn-info" ><i class="fa fa-plus-circle"></i> Add</button>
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
        <p>Course added successfully.</p>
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
        <p>Course with same name is already registered.</p>
      </div>
      <div class="modal-footer">
        
        <button type="button" class="btn btn-danger" data-dismiss="modal" >Close</button>
       
      </div>
    </div>

  </div>
</div>
    </body>
   
</html>
