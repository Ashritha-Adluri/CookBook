<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
    <%@ page import="com.google.gson.Gson" %>
<%@ page import="com.google.gson.JsonObject" %>

<%
    String jsonString = "{\"key\": \"value\"}"; // Your JSON data
    Gson gson = new Gson();
    JsonObject jsonObject = gson.fromJson(jsonString, JsonObject.class);
    
    String value = jsonObject.get("key").getAsString();
    
    out.println("Value: " + value);
%>
    
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>AUTOCOMPLETE</title>
</head>
<body>
		<%
    String searchQuery = request.getParameter("searchQuery");
    if (searchQuery != null && !searchQuery.isEmpty()) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/asshu", "root", "Ramesh@1000");
            stmt = conn.prepareStatement("SELECT rid, recipe_name FROM recipe WHERE recipe_name LIKE ?");
            stmt.setString(1, "%" + searchQuery + "%");
            rs = stmt.executeQuery();
            JSONArray jsonArray = new JSONArray();
            while (rs.next()) {
                JSONObject recipeObj = new JSONObject();
                recipeObj.put("rid", rs.getInt("rid"));
                recipeObj.put("recipe_name", rs.getString("recipe_name"));
                jsonArray.put(recipeObj);
            }
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            out.print(jsonArray.toString());
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
%>
</body>
</html>