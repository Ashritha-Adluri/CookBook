

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link
      href="https://cdn.jsdelivr.net/npm/remixicon@4.1.0/fonts/remixicon.css"
      rel="stylesheet"
    />
    <link rel="stylesheet" href="see_recipe1.css">
    <title>Recipe</title>
</head>
<body>
    <%
        String recipeID  =  request.getParameter("recipeID");
        try{
            Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/asshu","root","Ramesh@1000");
            PreparedStatement pst=con.prepareStatement("select recipe_name,recipe_time,recipe_cal,recipe_cuisine,recipe_ingre,recipe_steps from recipe where rid=?");
            pst.setString(1,recipeID);
            ResultSet rs=pst.executeQuery();
            if(rs.next()){
                String title=rs.getString("recipe_name");
                String time=rs.getString("recipe_time");
                String calorie=rs.getString("recipe_cal");
                String cuisine=rs.getString("recipe_cuisine");
                String ingredients=rs.getString("recipe_ingre");
                String steps=rs.getString("recipe_steps");
                String stepsb=steps.replaceAll("\n","<br>");
    %>
     <div class="recipe-container">
        <h1 class="recipe-name"><%=title %></h1>
        <div class="recipe-info">
            <p><strong>Cuisine:</strong> <%=cuisine %></p>
            <p><strong>Time To Prepare:</strong> <%=time %></p>
            <p><strong>Approximate Calories:</strong> <%=calorie %></p>
            <h2>Ingredients:</h2>
            <p><%=ingredients %></p>
            <h2>Steps To Prepare:</h2>
            <p><%=stepsb %></p>
        </div>
    </div>
    <%
            }
            else{
                out.println("<p>Recipe Not Found</p>");
            }
            rs.close();
            pst.close();
            con.close();
        }catch(Exception e){
            e.printStackTrace();
        }
    %>
    <script src="see_recipe.js"></script>
</body>
</html>

