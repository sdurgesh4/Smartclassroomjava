import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import p1.*;
import java.text.*;
import java.util.*;
import javax.mail.*;
import javax.mail.internet.*;

public class ReturnBook extends HttpServlet
{
    public void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
        PrintWriter pw=res.getWriter();
        res.setContentType("text/html");
        HttpSession hs=req.getSession(false);
        try
        {
       
        String bno=req.getParameter("txtbno").trim();
        String id=req.getParameter("txtid").trim();
        String title=req.getParameter("txttitle").trim();
        String days=req.getParameter("txtdays").trim();
        String fine=req.getParameter("txtfine").trim();
        String amt=req.getParameter("txtamt").trim();
        String return_date=req.getParameter("txtactualreturndate").trim();
        String issue_date=req.getParameter("txtissuedate").trim();
        String return_date1=req.getParameter("txtreturndate").trim();
       
       
        Connection con=DB_Connection.get_DBConnection();
       
              
            
        PreparedStatement pst=con.prepareStatement("update transaction set actual_return_date=?, extra_days=?,fineperday=?,total=?,payment_mode=? where bno=? and actual_return_date is ?");
        pst.setString(1,new SimpleDateFormat("yyyy-MM-dd").format(new SimpleDateFormat("dd/MM/yyyy").parse(return_date)));
        pst.setInt(2,Integer.parseInt(days));
        pst.setInt(3,Integer.parseInt(fine));
        pst.setInt(4,Integer.parseInt(amt));
        pst.setString(5,"cash");
        pst.setString(6,bno);
        pst.setString(7,null);
               
        pst.executeUpdate();
        pst.close();

        pst=con.prepareStatement("update books set status=? where bno=?");
        pst.setString(1,"Library");
        pst.setString(2,bno);
        pst.executeUpdate();
        pst.close();
        
         PreparedStatement pst1=con.prepareStatement("Select emailid from student where rollno=? union Select emailid from faculty where fid=? ");
        pst1.setString(1,id );
         pst1.setString(2,id );
        ResultSet rs=pst1.executeQuery();
        rs.next();
        String e=rs.getString(1);
            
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
        msg.setSubject("Book Return Confirmation");
        String m="<h2>We thank you for returning the book.</h2><b>Following are the details:</b><br/><br/>Book No.: "+bno+"<br>Title: "+title+"<br>Issue Date: "+issue_date+"<br>Original Return Date: "+ return_date1+"<br>Actual Return Date: "+ return_date+"<br>Extra Days: "+ days+"<br>Fine per day: "+fine+"<br>Total amt paid: "+ amt+"<br>Payment mode: cash";                                               
        msg.setText(m,"UTF-8","html");
        Transport.send(msg);
       
        req.setAttribute("msg", "$('#modal-msg').modal('show');");
        RequestDispatcher rd=req.getRequestDispatcher("returnbook.jsp");
        rd.forward(req, res);
                     
                                 
       
           
        }
        catch(Exception e)
        {
            pw.println(e);
        }
   }
}