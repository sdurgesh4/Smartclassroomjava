import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import java.text.SimpleDateFormat;
import p1.*;
import java.util.*;
import javax.mail.*;
import javax.mail.internet.*;

public class AssignCourse extends HttpServlet
{
    public void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
        PrintWriter pw=res.getWriter();
        res.setContentType("text/html");
        try
        {
        String sid=req.getParameter("txtstudent").trim();
        String cname=req.getParameter("txtcourse").trim();
        String mode=req.getParameter("txtmode").trim();
        String startdate=req.getParameter("txtstartdate").trim();
        String duedate=req.getParameter("txtduedate").trim();
        int feespaid=Integer.parseInt(req.getParameter("txtfeespaid").trim());
        int fees=Integer.parseInt(req.getParameter("txtfees").trim());
        int bal=Integer.parseInt(req.getParameter("txtbalance").trim());
        
        String t="Course: "+cname+"<br>Start Date: "+startdate+"<br>Total fees: "+fees+"<br>Fees paid: "+feespaid+"<br>Balance: "+bal+"<br>Due date: "+duedate+"<br>Payment mode: "+mode;
      
        
        Connection con=DB_Connection.get_DBConnection();
        
        PreparedStatement pst1=con.prepareStatement("Select emailid from students where sid=?");
        pst1.setString(1,sid );
       
        ResultSet rs=pst1.executeQuery();
        rs.next();
        String e=rs.getString(1);
                
        pst1=con.prepareStatement("insert into student_course values(?,?,?,?,?,?)");
        pst1.setString(1, sid);
        pst1.setString(2,cname);
        pst1.setString(3, new SimpleDateFormat("yyyy-MM-dd").format(new SimpleDateFormat("dd/MM/yyyy").parse(startdate)));
        pst1.setInt(4, fees);
        pst1.setInt(5, feespaid);
        pst1.setInt(6, bal);
       
        pst1.execute();
        
        pst1=con.prepareStatement("insert into student_payment values(?,?,?,?,?,?)");
        pst1.setString(1, sid);
        pst1.setString(2,cname);
        pst1.setString(3, new SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()));
        pst1.setInt(4,feespaid);//age
        pst1.setString(5,mode);//age
        if(duedate!=null)
        {
            pst1.setString(6, new SimpleDateFormat("yyyy-MM-dd").format(new SimpleDateFormat("dd/MM/yyyy").parse(duedate)));
        }
        else
        {
            pst1.setString(6, null);
        }
        pst1.execute();
        
        Properties p=new Properties();
        p.put("mail.smtp.starttls.enable","true");//here smtp donot get start security gets started
        p.put("mail.smtp.auth","true");
        p.put("mail.smtp.host","smtp.gmail.com");
        p.put("mail.smtp.port","587");

        Session s= Session.getDefaultInstance(p,new Authenticator()
        {
                protected PasswordAuthentication getPasswordAuthentication() 
                {
                        return new PasswordAuthentication(DB_Connection.SENDERS_EMAILID,DB_Connection.SENDERS_PASSWORD);
                }	
        });

        MimeMessage msg=new MimeMessage(s);//multipurpose internet mail extension mime
        msg.setFrom(new InternetAddress(DB_Connection.SENDERS_EMAILID));
        msg.addRecipient(Message.RecipientType.TO,new InternetAddress(e));//here type recipient email id
        msg.setSubject("Admission Confirmation");
        String m="<h3>We thank you for giving us an oppurtunity to serve you.</h3><br>Following are the details:<br/><br/>"+t;
        msg.setText(m,"UTF-8","html");
        Transport.send(msg);

        req.setAttribute("msg", "$('#modal-msg').modal('show');");
        RequestDispatcher rd=req.getRequestDispatcher("assigncourse.jsp");
        rd.forward(req, res);
                      
       
        }
        catch(Exception e)
        {
            pw.println(e);
           
        }

              
        
    }
}