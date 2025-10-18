import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.*;
import p1.*;

public class Login extends HttpServlet
{
    public void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
        PrintWriter pw=res.getWriter();
        res.setContentType("text/html");
                
        try
        {           
        String u=req.getParameter("txtuserid");
        String p=req.getParameter("txtpassword");
        Connection con=DB_Connection.get_DBConnection();
        
        if(u.equalsIgnoreCase("admin@sc.com"))
        {
            PreparedStatement pst=con.prepareStatement("select * from login where password=?");
           
            pst.setString(1,p);
            ResultSet rs=pst.executeQuery();
            if(rs.next())
            {

                    HttpSession hs=req.getSession(true);
                    hs.setAttribute("A1", u);
                    hs.setAttribute("A2", "admin");

                    res.sendRedirect("home.jsp");

            }
        }
        else
        {
            PreparedStatement pst=con.prepareStatement("select fname from login,students where login.userid=? and login.password=? and login.userid=student.emailid union select fname from login,faculty where login.userid=? and login.password=? and login.userid=faculty.emailid ");
            pst.setString(1,u);
            pst.setString(2,p);
            pst.setString(3,u);
            pst.setString(4,p);
            ResultSet rs=pst.executeQuery();
            if(rs.next())
            {

                    HttpSession hs=req.getSession(true);
                    hs.setAttribute("A1", u);
                    hs.setAttribute("A2", rs.getString("fname"));

                    res.sendRedirect("home.jsp");

            }
            else
            {

                req.setAttribute("msg", "$('#modal-msg').modal('show');");
                RequestDispatcher rd=req.getRequestDispatcher("home.jsp");
                rd.forward(req, res);

            }
        }
        }
        catch(Exception e)
        {
            pw.println(e);
        }
        
    }
}
