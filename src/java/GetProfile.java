
import javax.servlet.*;
import java.io.*;
import javax.servlet.http.*;
import java.sql.*;
import p1.*;

 public class GetProfile extends HttpServlet
{
    public void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
            PrintWriter pw=res.getWriter();
        
        try
        {
      
       String p=req.getParameter("emailid");
              
        Connection con=DB_Connection.get_DBConnection();
        PreparedStatement pst1=con.prepareStatement("Select * from student where emailid=? union Select * from faculty where emailid=?");
        pst1.setString(1,p);
        pst1.setString(2,p);
        ResultSet rs=pst1.executeQuery();
        
        if(rs.next())
        {
            pw.println(rs.getString(1)+"-"+rs.getString(2)+"-"+rs.getString(3)+"-"+rs.getString(5)+"-"+rs.getString(6));
             
        }
        
        
     
        }
        catch(Exception e)
        {
           
        }
    }
        
}