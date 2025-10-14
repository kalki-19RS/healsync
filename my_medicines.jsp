<%@ page import="java.sql.*, jakarta.servlet.http.*, jakarta.servlet.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Check user session
    if (session == null || session.getAttribute("userId") == null) {
        response.sendRedirect("login.html");
        return;
    }

    int userId = (int) session.getAttribute("userId");

    // Declare variables
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    String url = "jdbc:mysql://localhost:3306/healsync_db";
    String username = "rohan";
    String password = "Rohan@1903";
%>

<html>
<head>
    <meta charset="UTF-8">
    <title>My Medicines</title>
    <!-- Tailwind CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans min-h-screen">
    <!-- Navbar -->
    <header class="bg-indigo-600 shadow-md">
        <div class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
            <h1 class="text-white text-3xl font-bold">HealSync</h1>
            <a href="logout" class="bg-white text-indigo-600 px-4 py-2 rounded-lg font-medium hover:bg-gray-200">
                Logout
            </a>
        </div>
    </header>

    <!-- Main Container -->
    <main class="max-w-7xl mx-auto px-6 py-8">
        <div class="flex justify-center">
  <h2 class="text-3xl font-extrabold text-gray-800 mb-6">
    💊 My Medicine Schedule
  </h2>
</div>


        <!-- Card Wrapper -->
        <div class="overflow-x-auto bg-white shadow-lg rounded-xl">
            <table class="min-w-full table-auto">
                <thead class="bg-indigo-600 text-white">
                    <tr>
                        <th class="px-6 py-3 text-left text-sm font-medium">Medicine Name</th>
                        <th class="px-6 py-3 text-center text-sm font-medium">Start Date</th>
                        <th class="px-6 py-3 text-center text-sm font-medium">End Date</th>
                        <th class="px-6 py-3 text-center text-sm font-medium">Dosage Count</th>
                        <th class="px-6 py-3 text-left text-sm font-medium">Dosage Instructions</th>
                        <th class="px-6 py-3 text-center text-sm font-medium">Reminder Type</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                    <%
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            conn = DriverManager.getConnection(url, username, password);
                            String sql = "SELECT * FROM medicine_schedule WHERE user_id = ?";
                            pstmt = conn.prepareStatement(sql);
                            pstmt.setInt(1, userId);
                            rs = pstmt.executeQuery();

                            boolean hasData = false;
                            while (rs.next()) {
                                hasData = true;
                    %>
                        <%
    String medRaw = rs.getString("medicine_name");
    String medName = "";
    if (medRaw != null && !medRaw.isEmpty()) {
        String[] words = medRaw.split("\\s+"); // split by spaces
        for (int i = 0; i < words.length; i++) {
            words[i] = words[i].substring(0,1).toUpperCase() + words[i].substring(1).toLowerCase();
        }
        medName = String.join(" ", words);
    }
%>

<tr class="hover:bg-gray-50 transition">
    <td class="px-6 py-4 text-sm text-gray-700 font-medium"><%= medName %></td>
    <td class="px-6 py-4 text-sm text-gray-600 text-center"><%= rs.getDate("start_date") %></td>
    <td class="px-6 py-4 text-sm text-gray-600 text-center"><%= rs.getDate("end_date") %></td>
    <td class="px-6 py-4 text-sm text-gray-600 text-center"><%= rs.getInt("dosage_count") %></td>
    <td class="px-6 py-4 text-sm text-gray-600"><%= rs.getString("dosage_instructions") %></td>
    <td class="px-6 py-4 text-sm text-center">
        <span class="px-3 py-1 rounded-full text-xs font-semibold 
            <%= "Email".equals(rs.getString("reminder_type")) ? "bg-blue-100 text-blue-600" : "bg-green-100 text-green-600" %>">
            <%= rs.getString("reminder_type") %>
        </span>
    </td>
</tr>

                    <%
                            }
                            if (!hasData) {
                    %>
                        <tr>
                            <td colspan="6" class="px-6 py-4 text-center text-gray-500">No medicines found.</td>
                        </tr>
                    <%
                            }
                        } catch (Exception e) {
                    %>
                        <tr>
                            <td colspan="6" class="px-6 py-4 text-center text-red-600">Error: <%= e.getMessage() %></td>
                        </tr>
                    <%
                        } finally {
                            try { if (rs != null) rs.close(); } catch (Exception e) {}
                            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
                            try { if (conn != null) conn.close(); } catch (Exception e) {}
                        }
                    %>
                </tbody>
            </table>
        </div>
    </main>
</body>
</html>
