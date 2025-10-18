import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import p1.*;

public class EditProfile extends HttpServlet
{
    public void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
        PrintWriter pw=res.getWriter();
        res.setContentType("text/html");
        try
        {
        HttpSession hs=req.getSession(false);
        String rollno=req.getParameter("txtrollno").trim();
        String class1=req.getParameter("txtclass").trim();
        String fname=req.getParameter("txtfname").trim();
       
        String lname=req.getParameter("txtlname").trim();
        String mobile=req.getParameter("txtmobile").trim();
      
       
        Connection con=DB_Connection.get_DBConnection();
                       
            
        PreparedStatement pst=con.prepareStatement("update student set rollno=?, fname=?, lname=? ,mobile=?,class=? where emailid=?");
        pst.setString(1,rollno);
        pst.setString(2,fname);
        pst.setString(3,lname);
        pst.setString(4,mobile);
        pst.setString(5,class1);        
        pst.setString(6,(String)hs.getAttribute("A1"));
        int c=pst.executeUpdate();
        pst.close();

        if(c==0)
        {
            pst=con.prepareStatement("update faculty set fid=?, fname=?, lname=? ,mobile=?,dept=? where emailid=?");
            pst.setString(1,rollno);
            pst.setString(2,fname);
            pst.setString(3,lname);
            pst.setString(4,mobile);
            pst.setString(7,class1);
            pst.setString(8,(String)hs.getAttribute("A1"));
            pst.executeUpdate();
            pst.close();
        }
        con.close();
        req.setAttribute("msg", "$('#modal-msg').modal('show');");
      

        RequestDispatcher rd=req.getRequestDispatcher("editprofile.jsp");
        rd.forward(req, res);
           
        }
        catch(Exception e)
        {
            pw.println(e);
        }
   }
}