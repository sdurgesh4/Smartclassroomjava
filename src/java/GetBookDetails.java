
import javax.servlet.*;
import java.io.*;
import javax.servlet.http.*;
import java.sql.*;
import java.text.SimpleDateFormat;
import p1.*;

 public class GetBookDetails extends HttpServlet
{
    public void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
    {
            PrintWriter pw=res.getWriter();
        
        try
        {
      
       String p=req.getParameter("bno");
              
        Connection con=DB_Connection.get_DBConnection();
        PreparedStatement pst1=con.prepareStatement("Select * from transaction,books where transaction.bno=? and transaction.actual_return_date is ? and books.bno=transaction.bno");
        pst1.setString(1,p);
        pst1.setString(2,null);
        
        ResultSet rs=pst1.executeQuery();
        
        if(rs.next())
        {
            String i=new SimpleDateFormat("dd/MM/yyyy").format(new SimpleDateFormat("yyyy-MM-dd").parse(rs.getString("transaction.issue_date")));
            String r=new SimpleDateFormat("dd/MM/yyyy").format(new SimpleDateFormat("yyyy-MM-dd").parse(rs.getString("transaction.return_date")));
            
            PreparedStatement pst2=con.prepareStatement("select datediff(curdate(),return_date) from transaction");
            ResultSet rs1=pst2.executeQuery();
            rs1.next();
            String d="";
            if(Integer.parseInt(rs1.getString(1))>=0)
            {
                d=rs1.getString(1);
            }
            else
            {
                d="0";
            }
            pw.println(rs.getString("books.title")+"_"+rs.getString("transaction.id")+"_"+i+"_"+r+"_"+d);
            
        }
        
       
              
        }
        catch(Exception e)
        {
           
        }
    }
        
}