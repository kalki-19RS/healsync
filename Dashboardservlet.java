import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.*;

public class DashboardServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.html");
            return;
        }

        List<Map<String, String>> todayMedicines = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/healsync_db", "rohan", "Rohan@1903");  

            String query = "SELECT ms.medicine_name, mt.med_time " +
                           "FROM medicine_schedule ms " +
                           "JOIN medicine_times mt ON ms.id = mt.medicine_id " +
                           "WHERE ms.user_id = ? " +
                           "AND CURDATE() BETWEEN ms.start_date AND ms.end_date " +
                           "ORDER BY mt.med_time ASC";

            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            SimpleDateFormat inputFormat = new SimpleDateFormat("HH:mm:ss");
            SimpleDateFormat outputFormat = new SimpleDateFormat("HH:mm");

            while (rs.next()) {
                Map<String, String> med = new HashMap<>();
                med.put("name", rs.getString("medicine_name"));

                String rawTime = rs.getString("med_time");
                String formattedTime = rawTime;
                try {
                    java.util.Date time = inputFormat.parse(rawTime);
                    formattedTime = outputFormat.format(time);
                } catch (Exception e) {
                    System.out.println("⚠️ Time parse failed: " + rawTime);
                }

                med.put("time", formattedTime);
                todayMedicines.add(med);
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("todayMedicines", todayMedicines);
        RequestDispatcher dispatcher = request.getRequestDispatcher("dashboard.jsp");
        dispatcher.forward(request, response);
    }
}
