import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import p1.*;

public class EditBook extends HttpServlet
{
    public void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
        PrintWriter pw=res.getWriter();
        res.setContentType("text/html");
        try
        {
        String bno=req.getParameter("txtbno").trim();
        String title=req.getParameter("txttitle").trim();
        String author=req.getParameter("txtauthor").trim();
        String publisher=req.getParameter("txtpublisher").trim();
        String edition=req.getParameter("txtedition").trim();
        int price=Integer.parseInt(req.getParameter("txtprice").trim());
       
        Connection con=DB_Connection.get_DBConnection();
       
              
            
        PreparedStatement pst=con.prepareStatement("update books set title=?,author=?,publisher=?,edition=?,price=? where bno=?");
        pst.setString(1,title);
        pst.setString(2,author);
        pst.setString(3,publisher);
        pst.setString(4,edition);
        pst.setInt(5,price);
        pst.setString(6,bno);
        pst.executeUpdate();
        pst.close();


       
        req.setAttribute("msg", "$('#modal-msg').modal('show');");
        RequestDispatcher rd=req.getRequestDispatcher("editbook.jsp");
        rd.forward(req, res);
                     
                                 
       
           
        }
        catch(Exception e)
        {
            pw.println(e);
        }
   }
}