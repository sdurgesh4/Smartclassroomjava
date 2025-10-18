
import javax.servlet.*;
import java.io.*;
import javax.servlet.http.*;
import java.sql.*;
import p1.*;

 public class GetFees1 extends HttpServlet
{
    public void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
       PrintWriter pw=res.getWriter();
        
        try
        {      
     
        String cname=req.getParameter("cname");
        String sid=req.getParameter("sid");
        Connection con=DB_Connection.get_DBConnection();
        PreparedStatement pst1=con.prepareStatement("Select * from student_course where cname=? and sid=?");
        pst1.setString(1,cname);
        pst1.setString(2,sid);
        ResultSet rs=pst1.executeQuery();
        rs.next();
        pw.println(rs.getString("fees")+"-"+rs.getString("feespaid")+"-"+rs.getString("balance"));
        
     
        }
        catch(Exception e)
        {
           
        }
    }
        
}