<%-- 
    Document   : home
    Created on : Jan 1, 2017, 12:19:18 AM
    Author     : Elphinstone
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Home</title>        
        
          <%@include file="head.jsp" %>
          <script>
      $(document).ready(function(){
       
       $('a[href="home.jsp"]').parent().addClass('active');
       var s='<%= session.getAttribute("A1")%>'
    
       if(s=='null')
           {
              $('#logindiv').css('display','')
           }
           else
               {
                   $('#logindiv').css('display','none')
               }
});
  $(document).ready(function() {
            ${msg}
        });

     $(document).ready(function() {
    $('#frmlogin').formValidation({
       
        framework: 'bootstrap',
        container:'popover',
        icon: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        
        live:'disabled',
        fields: {
             
            txtuserid: {
                validators: {
                    notEmpty:{
                         message: 'The emailid is required'
                    },
                    emailAddress: {message: 'Invalid emailid format'}
                }
            },
            
            txtpassword: {
                validators: {
                    notEmpty: {
                        message: 'The password value is required'
                        
                    },
                    identical: {
                        field: 'txtconfirmpassword',
                        message: 'The password and confirm password do not match'

                    }
                 }
            }
           
            
        }
          
    });
});

        </script>
        
    </head>
    <body>
      
     <%
        
        response.setHeader("Cache-Control","no-cache");
        response.setHeader("Cache-Control","no-store");
        
       
        %>

        <%
           session=request.getSession(true);
          
         %>

        <div class="container-fluid">
        <div class="row" style="padding-top: 100px">
             <div class="col-md-9">
                 <div class="container-fluid">
                     <div id="myCarousel" class="carousel slide" data-ride="carousel" >
                                                
                        <!-- Indicators -->
                        <ol class="carousel-indicators">
                          <li data-target="#myCarousel" data-slide-to="0" class="active"></li>
                          <li data-target="#myCarousel" data-slide-to="1"></li>
                          <li data-target="#myCarousel" data-slide-to="2"></li>
                          <li data-target="#myCarousel" data-slide-to="3"></li>
                          <li data-target="#myCarousel" data-slide-to="4"></li>
                        </ol>

                        <!-- Wrapper for slides -->
                        <div class="carousel-inner" role="listbox">
                            <div class="item active"  >
                            <img src="images/image1.jpg" alt="Chania" style="height:600px;width:100%">
                          </div>

                          <div class="item" >
                              <img src="images/image2.jpg" alt="Chania" style="height:600px;width:100%"> 
                          </div>

                          <div class="item">
                              <img src="images/image3.jpg" alt="Flower" style="height:600px;width:100%">
                          </div>
                          
                          <div class="item">
                              <img src="images/image4.jpg" alt="Flower" style="height:600px;width:100%">
                          </div>
                            
                          <div class="item">
                              <img src="images/image2.jpg" alt="Flower"  style="height:600px;width:100%">
                          </div>
                        </div>
    
                        <!-- Left and right controls -->
                        <a class="left carousel-control" href="#myCarousel" role="button" data-slide="prev">
                        <span class="glyphicon glyphicon-chevron-left" aria-hidden="true"  ></span>
                        <span class="sr-only">Previous</span>
                      </a>
                      <a class="right carousel-control" href="#myCarousel" role="button" data-slide="next">
                        <span class="glyphicon glyphicon-chevron-right " aria-hidden="true"  ></span>
                        <span class="sr-only">Next</span>
                      </a>
                </div>
            </div>
             </div>
            
               <div class="col-md-3" id="logindiv">
                 <div class="panel panel-primary" >
                     <div class="panel-heading" style="font-weight: bolder;"> Login </div>
                     <div class="panel-body">
                <form role="form" name="frmlogin" id="frmlogin" action="Login" method="post">
                    <div class="form-group">
                        <label for="txtuserid">Email address:</label>
                        <input type="text" class="form-control" name="txtuserid" placeholder="Enter first name" value="${fname}">
                    </div>
                    
                    <div class="form-group">
                        <label for="txtpassword">Password:</label>
                        <input type="password" class="form-control" name="txtpassword" placeholder="Enter password" onCopy="return false" onPaste="return false">
                    </div>
                    
                    <input type="hidden" id="check_cart" name="check_cart">

                    <div class="form-group text-center">
                        <button type="submit" class="btn btn-success"> <i class="fa fa-sign-in"></i> Login</button>
                    </div>
                    <a href="forgotpassword.jsp">Forgot Password</a>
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
      <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal">&times;</button>
        <h4 class="modal-title" style="color:red">Error</h4>
      </div>
      <div class="modal-body">
        <p style="color:red">Invalid UserID or Password</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
      </div>
    </div>

  </div>
</div>  

    </body>
</html>
