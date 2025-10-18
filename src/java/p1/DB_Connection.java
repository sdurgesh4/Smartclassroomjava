
package p1;

import java.sql.Connection;
import java.sql.DriverManager;

public class DB_Connection 
{
    public static String SENDERS_EMAILID="itisgoingviral2@gmail.com";
    public static String SENDERS_PASSWORD="ucantseeme";
    
    public static Connection get_DBConnection()
    {
        Connection conn = null;
        try
        {
           Class.forName("com.mysql.jdbc.Driver");
           conn=DriverManager.getConnection("jdbc:mysql://localhost/sc_db","root","abc");
        }
        catch (Exception e) { 
            System.out.println(e);
        }
        return conn;
    }
    
}
