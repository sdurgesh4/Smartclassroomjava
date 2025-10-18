import p1.DB_Connection;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import p1.*;
import java.util.*;
import javax.mail.*;
import javax.mail.internet.*;

public class AddCourse extends HttpServlet
{
    public void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
        PrintWriter pw=res.getWriter();
        res.setContentType("text/html");
        try
        {
        String cname=req.getParameter("txtcname").trim();
        String cc=req.getParameter("txtcc").trim();
        int duration=Integer.parseInt(req.getParameter("txtduration").trim());
        int fees=Integer.parseInt(req.getParameter("txtfees").trim());
        
       
      
        
        Connection con=DB_Connection.get_DBConnection();
        PreparedStatement pst1=con.prepareStatement("select * from course where cname=?");
        pst1.setString(1, cname);
       
        ResultSet rs=pst1.executeQuery();
        
        if(rs.next()==false)
        {         
            PreparedStatement pst11=con.prepareStatement("insert into course values(?,?,?,?)");
            pst11.setString(1, cname);//code
            pst11.setString(2, cc);//name
            pst11.setInt(3, duration);//age
            pst11.setInt(4,fees);//age
            pst11.execute();


            req.setAttribute("msg", "$('#modal-msg').modal('show');");
            RequestDispatcher rd=req.getRequestDispatcher("addcourse.jsp");
            rd.forward(req, res);
                      
        }
        else
        {
           
            req.setAttribute("msg1", "$('#modal-msg1').modal('show');");
            RequestDispatcher rd=req.getRequestDispatcher("addcourse.jsp");
            rd.forward(req, res); 
        }
        }
        catch(Exception e)
        {
            pw.println(e);
           
        }

              
        
    }
}