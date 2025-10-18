import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import p1.*;
import java.text.*;
import java.util.*;
import javax.mail.*;
import javax.mail.internet.*;

public class IssueBook extends HttpServlet
{
    public void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
        PrintWriter pw=res.getWriter();
        res.setContentType("text/html");
        HttpSession hs=req.getSession(false);
        try
        {
        String id=req.getParameter("txtid").trim();
        String bno=req.getParameter("txtbno").trim();
        String title=req.getParameter("txttitle").trim();
        String issue_date=req.getParameter("txtissuedate").trim();
        String period=req.getParameter("txtperiod").trim();
        String return_date=req.getParameter("txtreturndate").trim();
       
       
        Connection con=DB_Connection.get_DBConnection();
       
              
            
        PreparedStatement pst=con.prepareStatement("insert into transaction(id,bno,issue_date,issue_for,return_date) values(?,?,?,?,?)");
        pst.setString(1,id);
        pst.setString(2,bno);
        pst.setString(3,new SimpleDateFormat("yyyy-MM-dd").format(new SimpleDateFormat("dd/MM/yyyy").parse(issue_date)));
        pst.setString(4,period);
        pst.setString(5,new SimpleDateFormat("yyyy-MM-dd").format(new SimpleDateFormat("dd/MM/yyyy").parse(return_date)));

        pst.executeUpdate();
        pst.close();

        pst=con.prepareStatement("update books set status=? where bno=?");
        pst.setString(1,"issued");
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
        msg.setSubject("Book Issued Confirmation");
        String m="<h3>We thank you for giving us an oppurtunity to serve you.</h3><br>Following are the details:<br/><br/>Book No.: "+bno+"<br>Title: "+title+"<br>Issue Date: "+issue_date+"<br>Return Date: "+ return_date+"<br>Issued for: "+period;
        msg.setText(m,"UTF-8","html");
        Transport.send(msg);
       
        req.setAttribute("msg", "$('#modal-msg').modal('show');");
        RequestDispatcher rd=req.getRequestDispatcher("issuebook.jsp");
        rd.forward(req, res);
                     
                                 
       
           
        }
        catch(Exception e)
        {
            pw.println(e);
        }
   }
}