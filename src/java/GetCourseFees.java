
import javax.servlet.*;
import java.io.*;
import javax.servlet.http.*;
import java.sql.*;
import p1.*;

 public class GetCourseFees extends HttpServlet
{
    public void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
       PrintWriter pw=res.getWriter();
        
        try
        {      
     
        String cname=req.getParameter("cname");
        Connection con=DB_Connection.get_DBConnection();
        PreparedStatement pst1=con.prepareStatement("Select * from course where cname=?");
        pst1.setString(1,cname);
        ResultSet rs=pst1.executeQuery();
        rs.next();
        pw.println(rs.getString("fees"));
        
     
        }
        catch(Exception e)
        {
           
        }
    }
        
}