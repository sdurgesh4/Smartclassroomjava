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
        <title>B S INFTECHQ</title>
        <%@include file="head.jsp" %>
        <script>
              $(document).ready(function() {
            ${msg}
        });
            $(document).ready(function() {
    $('#frmuploadpdf').formValidation({
       
        framework: 'bootstrap',
         
        icon: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        
        live:'disabled',
        fields: {
             
             txtname: {
                validators: {
                    notEmpty:{
                         message: 'Value is required'
                    }
                }
            },
            txtfile: {
                validators: {
                    notEmpty: {
                        message: 'Please select a file'
                    },
                    file: {
                        extension: 'pdf',
                        type: 'application/pdf',
                        maxSize: 4294967296,   // 2048 * 1024
                        message: 'The selected file is not valid. Upload valid PDF file.'
                    }
                   
                }
            }
            
        }
          
    });
});

$(document).ready(function(){
            $("#txtfile").change(function(event){
                  
               
                    var tmppath1 = URL.createObjectURL($(this).get(0).files[0]);
                   
        var s=$("#txtfile").val().split("\\");
        $("#filename").text("Seleced file: "+s[s.length-1]);
                  
                    
            });
        });
        </script>
    </head>
    <body>
       
        <div class="row" style="padding-top:100px" >
         <div class="col-md-4 col-md-offset-4" >
           ${errormsg}
             <legend style="border-bottom:2px solid">Upload Document</legend>
                 <form id="frmuploadpdf"   action="UploadBook" method="post" enctype="multipart/form-data">
          
         <div class="form-group">
                <label  for="txtname">Book Name/Title:</label>
                <input type="text" class="form-control" id="txtname" name="txtname">
                    
           </div>
                     
            <div class="form-group">
                <label  for="txtfile">Select PDF file:</label>
                
                       <label class="btn btn-default" style="width:100%;height:35px">
                           Browse <input type="file" style="opacity:0;"  id="txtfile" name="txtfile"></input>
                        </label>
                <div id="filename" class="text-info"></div>
                     
                    
                       
                
          </div>
          <div class="form-group"> 
            <div class="col-md-offset-4 col-md-6">
              <button type="submit" class="btn btn-info" ><i class="fa fa-upload"></i> Upload</button>
            </div>
          </div>
          
          
      </form>                          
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
        <p>Book uploaded successfully.</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
      </div>
    </div>

  </div>
</div>
    </body>
</html>
