<%-- 
    Document   : contactus
    Created on : Mar 19, 2016, 7:49:49 PM
    Author     : shruti
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
         <title>blueBUS</title>
         <%@include file="head.jsp" %>
           <script>
              $(document).ready(function(){
   
             $('a[href="contactus.jsp"]').parent().addClass('active');
        
});
         </script>
    </head>
    <body >
        
        
    <div class="row" >
        <div class="col-md-4 col-md-offset-3" style="padding-top: 30px">
        <div class="page-header"><h1>Customer support</h1></div>
       <div class="well">
           <i class="fa fa-envelope"></i> <b>Email</b><br/><br/>
           Please feel free to write to us on <a href="">rahulyadav70409@gmail .com</a>
       </div>
        
        <div class="well">
           <i class="fa fa-phone"></i> <b>Phone</b><br/><br/>
           Talk to us on our 24hrs help line <b> 7040978114 </b><br/>
           For complains call <b> 8082173711 </b><br/>
       </div>
        
        <div class="well">
           <i class="fa fa-home"></i> <b>Post</b><br/><br/>
           D.S. Road,Aasha Nagar,Thakur Complex,Kandivali(E),Mumbai-400 101<br/>
           
       </div>
        </div>
        <div class="col-md-4" style="padding-top:80px;">
        
        </div>
        
    </div>
    </body>
</html>
