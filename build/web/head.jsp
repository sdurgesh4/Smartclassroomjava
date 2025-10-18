    <%-- 
    Document   : head
    Created on : Jan 9, 2017, 4:35:41 PM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
       <title>Digital Library</title>
       
       <link rel="stylesheet" href="bootstrap-3.3.7-dist/css/bootstrap.css"/>
        <link rel="stylesheet" href="bootstrap-3.3.7-dist/css/formValidation.css"/> <%--used for validation--%>
        <link rel="stylesheet" href="font-awesome-4.7.0/css/font-awesome.css"/> 
        <link rel="stylesheet" href="bootstrap-3.3.7-dist/css/breadcrumbs.css"/>
        <link rel="stylesheet" href="bootstrap-3.3.7-dist/css/bootstrap-datetimepicker.css"/>
        <link rel="stylesheet" href="bootstrap-3.3.7-dist/css/bootstrap-magnify.css">
        <link rel="stylesheet" href="bootstrap-3.3.7-dist/css/magnify.css">
        
         <script src="bootstrap-3.3.7-dist/js/jquery-3.1.1.js"></script>
         <script src="bootstrap-3.3.7-dist/js/jquery-1.12.0.js"></script>
         <script src="bootstrap-3.3.7-dist/js/bootstrap.js"></script>
         <script src="bootstrap-3.3.7-dist/js/moment.js"></script>
         <script src="bootstrap-3.3.7-dist/js/bootstrap-datetimepicker.js"></script>
         <script src="bootstrap-3.3.7-dist/js/formValidation.js"></script> <%--used for validation--%>
         <script src="bootstrap-3.3.7-dist/js/bootstrap_1.js"></script>  <%--used for validation--%>
         <script src="bootstrap-3.3.7-dist/js/bootstrap-magnify.js"></script>

         <style>
             .dropdown-toggle:hover {
    color:   white;
}
             </style>
         
        
       <script>
           
           $(document).ready(function(){
   
        $.get("GetProductType",function(data, status){
       
        var res = data.split("-");
        
      
        for (var i in res) 
        {
                if(res[i]!='')
                {
                 
                    $("#u1").append("<li><a href='displayproducts.jsp?txtsearch="+res[i]+"'>"+res[i]+"</a></li>");
                   
                }
            
           
        }
        
    });
        
   
});

           
             $(document).ready(function(){
                
                 
                  var m=window.location.pathname.substring(window.location.pathname.lastIndexOf("/")+1);
                  
                  if(m=='newuser.jsp' || m=='NewUserStudent' || m=='NewUserFaculty')

                  {
                         
                      $("#d1").hide();
                      
                   
                  }
                 
                  
           });



             

</script>
    </head>
    
    <body>
        
        
       
        
       <nav class="navbar navbar-inverse navbar-fixed-top " style="background-color: #286090;" >
  <div class="container-fluid" >
    <div class="navbar-header" >
      <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#myNavbar" >
        <span class="icon-bar"></span>
        <span class="icon-bar"></span>
        <span class="icon-bar"></span> 
      </button>
        <div style="" ><a class="navbar-brand" href="home.jsp" style="color:white;font-weight:bolder;font-size: 30px;"> AUDRA Classes</a></div>
    </div>
      <div class="collapse navbar-collapse" id="myNavbar"  >
      <ul class="nav navbar-nav">
        <li><a href="home.jsp" style="color:white">Home</a></li>
        <li><a href="aboutus.jsp" style="color:white">About us</a></li>
        <li><a href="contactus.jsp" style="color:white">Contact us</a></li> 
        <li><a href="feedback.jsp" style="color:white" >Feedback</a></li> 
        <li><a href="workwithus.jsp" style="color:white">Join us</a></li>
        <li><a href="searchbooks.jsp" style="color:white">Search Books</a></li>
        
       

      </ul>  
          <%
                if(session.getAttribute("A1")!=null && ((String)session.getAttribute("A1")).equalsIgnoreCase("admin@sc.com"))
                {
              %>
              
              <div class="col-md-2 col-md-offset-2" id="d2">
                  
            <a class="dropdown-toggle" style="color:whitesmoke" data-toggle="dropdown" href="#"><p style="text-align: center;cursor: pointer;"><i class="fa fa-2x fa-user-secret" ></i></p>
                <p style="text-align: center;font-size: 15px;font-weight: bolder;cursor: pointer">Hello,<%=session.getAttribute("A2") %> <i class="fa fa-angle-down"></i></p></a>
              <ul class="dropdown-menu dropdown-menu-right">
                  <li><a href="addstudent.jsp">Add Student</a></li>
                  <li><a href="viewstudents.jsp">View Student</a></li>
                  <li><a href="addcourse.jsp">Add Course</a></li>
                  <li><a href="viewcourse.jsp">View Course</a></li>
                  <li><a href="assigncourse.jsp">Assign Course</a></li>
                  <li><a href="updatefees.jsp">Update Fees</a></li>
                  <li><a href="viewbalancefees.jsp">View Balance fees</a></li>
                  
                  
                   <li><hr></hr></li>
                   <li><a href="changepassword.jsp" style="margin-top:-10px">Change Password</a></li>
                   
                   <li ><a href="signout.jsp" >Sign out</a></li>
            </ul>  
              </div> 
              <%
                }
                else if(session.getAttribute("A1")!=null)
                {
                    
              %>
               <div class="col-md-2 col-md-offset-2" id="d2">
                  
            <a class="dropdown-toggle" style="display:inline-block;color:whitesmoke" data-toggle="dropdown" href="#"><p style="text-align: center;cursor: pointer;"><i class="fa fa-2x fa-user-circle-o"></i></p>
                <p style="text-align: center;font-size: 15px;font-weight: bolder;cursor: pointer">Hello,<%=session.getAttribute("A2") %> <i class="fa fa-angle-down"></i></p></a>
              <ul class="dropdown-menu ">
                  <li><a href="addstudent.jsp">Add Student</a></li>
                  <li><a href="viewstudents.jsp">View Students</a></li>
                  <li><a href="addcourse.jsp">Add Course</a></li>
                  <li><a href="viewcourse.jsp">View Course</a></li>
                  <li><a href="assigncourse.jsp">Assign Course</a></li>
                  <li><a href="viewstudent.jsp">View Student</a></li>
                  <li><a href="viewfaculty.jsp">View Faculty</a></li>
                  <li><a href="viewfeedback.jsp">View Feedback</a></li>
                  <li><a href="issuebook.jsp">Issue Book</a></li>
                  <li><a href="returnbook.jsp">Return Book</a></li>
            </ul>  
              </div> 
             <% 
                }
                else
                {    
               %>
               
                  

      <!-- <ul class="nav navbar-nav navbar-right" >
        <li id="d1" ><a href="newuser.jsp" style="font-weight: bold;color: white"><i class="fa fa-user-plus"></i> Sign Up</a></li>
        
      </ul> -->
      <%
           }
      %>
     
        
  </div>
</nav>
        
      
        
    </body>
</html>
