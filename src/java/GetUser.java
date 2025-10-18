
import javax.servlet.*;
import java.io.*;
import javax.servlet.http.*;
import java.sql.*;
import p1.*;

 public class GetUser extends HttpServlet
{
    public void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
            PrintWriter pw=res.getWriter();
        
        try
        {
      
       String p=req.getParameter("id");
              
        Connection con=DB_Connection.get_DBConnection();
        PreparedStatement pst1=con.prepareStatement("Select fname,lname from student where rollno=? union Select fname,lname from faculty where fid=? ");
        pst1.setString(1,p );
         pst1.setString(2,p );
        ResultSet rs=pst1.executeQuery();
        
        if(rs.next())
        {
            pw.println(rs.getString("fname")+" "+rs.getString("lname"));
            
        }
        
       
              
        }
        catch(Exception e)
        {
           
        }
    }
        
}