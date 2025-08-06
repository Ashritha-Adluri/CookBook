<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<link
      href="https://cdn.jsdelivr.net/npm/remixicon@4.1.0/fonts/remixicon.css"
      rel="stylesheet"
    />
    <link
      rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css"
    />
<meta charset="UTF-8">
    <link rel="stylesheet" href="menu3.css">

<title>CookBook</title></head>
<body>

	<div class="nav__header">
    <div class="logo nav__logo">
        <a href="index.html">
            <span class="logo__text">Cook<span class="logo__book">Book</span></span>
        </a>
    </div>
</div>
	    
    <section class="section__container">
        <h1 class="section__header"></h1>
        
    	

        <div class="search-box-container">
  <div class="search-box">
    <form action="menu.jsp" method="get">
      <div class="search-box-inner">
        <input type="text" id="searchInput" name="searchQuery" placeholder="Search recipes...">
        <button type="submit" class="btn-search" onclick="searchRecipes()"><i class="ri-search-line"></i></button>
      </div>
    </form>
  </div>
  <div class="search-box">
    <form action="menu.jsp" method="get">
      <div class="search-box-inner">
        <input type="text" id="cuisineInput" name="cuisineQuery" placeholder="Search by cuisine...">
        <button type="submit" class="btn-search" onclick="searchCuisine()"><i class="ri-search-line"></i></button>
      </div>
    </form>
  </div>
  <div class="search-box">
    <form action="menu.jsp" method="get">
      <div class="search-box-inner">
        <input type="text" id="ingredientsInput" name="ingredientsQuery" placeholder="Search by ingredients...">
        <button type="submit" class="btn-search" onclick="searchIngredients()"><i class="ri-search-line"></i></button>
      </div>
    </form>
  </div>
</div>
		
		

		<div class="search-results">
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
                    %>
                    <select onchange="showRecipeDetails(this.value)">
                        <option value="">Pick your culinary destiny...</option>
                        <%
                        while (rs.next()) {
                            %>
                            <option value="<%= rs.getInt("rid") %>"><%= rs.getString("recipe_name") %></option>
                            <%
                        }
                        %>
                    </select>
                    <%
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
            String cuisineQuery = request.getParameter("cuisineQuery");
            if (cuisineQuery != null && !cuisineQuery.isEmpty()) {
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/asshu", "root", "Ramesh@1000");
                    stmt = conn.prepareStatement("SELECT rid, recipe_name FROM recipe WHERE recipe_cuisine LIKE ?");
                    stmt.setString(1, "%" + cuisineQuery + "%");
                    rs = stmt.executeQuery();
                    %>
                    <select onchange="showCuisineDetails(this.value)">
                        <option value="">Pick your culinary destiny...</option>
                        <%
                        while (rs.next()) {
                            %>
                            <option value="<%= rs.getInt("rid") %>"><%= rs.getString("recipe_name") %></option>
                            <%
                        }
                        %>
                    </select>
                    <%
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
            String ingredientsQuery = request.getParameter("ingredientsQuery");
            if (ingredientsQuery != null && !ingredientsQuery.isEmpty()) {
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/asshu", "root", "Ramesh@1000");
                    stmt = conn.prepareStatement("SELECT rid, recipe_name FROM recipe WHERE recipe_ingre LIKE ?");
                    stmt.setString(1, "%" + ingredientsQuery + "%");
                    rs = stmt.executeQuery();
                    %>
                    <select onchange="showIngredientsDetails(this.value)">
                        <option value="">Pick your culinary destiny...</option>
                        <%
                        while (rs.next()) {
                            %>
                            <option value="<%= rs.getInt("rid") %>"><%= rs.getString("recipe_name") %></option>
                            <%
                        }
                        %>
                    </select>
                    <%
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
    </div>

	    

</section>
<script>
    function showRecipeDetails(recipeID) {
        if (recipeID !== "") {
            window.location.href = "see_recipe.jsp?recipeID=" + recipeID;
        }
        
    }
    function showCuisineDetails(recipeID) {
        if (recipeID !== "") {
            window.location.href = "see_recipe.jsp?recipeID=" + recipeID;
        }
    }
    function showIngredientsDetails(recipeID) {
        if (recipeID !== "") {
            window.location.href = "see_recipe.jsp?recipeID=" + recipeID;
        }
    }
</script>
		

		<div class="menu__caption">
  		<span class="caption__part1">Explore Culinary Delights:</span>
 		<span class="caption__part2"> Indulge in Our Menu Categories</span>
		</div>
		
        <div class="menu">
            <div class="menu__category">
                <h2 class="category__title" onclick="toggleRecipeList(this)">Baking</h2>
                <ul class="recipe__list" style="display: none;">
                	<li><a href="see_recipe.jsp?recipeID=1">Chocolate Chip Cookies</a></li>
                	<li><a href="see_recipe.jsp?recipeID=2">Banana Bread</a></li>
                    <li><a href="see_recipe.jsp?recipeID=3">Blueberry Muffins</a></li>
                    <li><a href="see_recipe.jsp?recipeID=4">Cinnamon Rolls</a></li>
                    <li><a href="see_recipe.jsp?recipeID=5">Raspberry Lemon Dream Bars</a></li>
                    <li><a href="see_recipe.jsp?recipeID=6">Red Velvet Cake</a></li>
                    <li><a href="see_recipe.jsp?recipeID=7">Coconut Cream Pie</a></li>
                    <li><a href="see_recipe.jsp?recipeID=8">Vanilla Bean Cupcakes</a></li>
                    <li><a href="see_recipe.jsp?recipeID=9">Cinnamon Swirl Delight</a></li>
                    <li><a href="see_recipe.jsp?recipeID=10">Apple Cinnamon Bread</a></li>
                    <li><a href="see_recipe.jsp?recipeID=11">Chocolate Fudge Cake</a></li>
                    <li><a href="see_recipe.jsp?recipeID=12">Orange Creamsicle Cookies</a></li>
                    <li><a href="see_recipe.jsp?recipeID=13">Oatmeal Raisin Cookies</a></li>
                    <li><a href="see_recipe.jsp?recipeID=14">Hazelnut Espresso Brownies</a></li>
                    
                </ul>
            </div>
            <div class="menu__category">
                <h2 class="category__title" onclick="toggleRecipeList(this)">Soups</h2>
                <ul class="recipe__list" style="display: none;">
                    <li><a href="see_recipe.jsp?recipeID=15">Dal Shorba</a></li>
                    <li><a href="see_recipe.jsp?recipeID=16">Mutton Shorba</a></li>
                    <li><a href="see_recipe.jsp?recipeID=17">Makai Shorba</a></li>
                    <li><a href="see_recipe.jsp?recipeID=18">French Onion Soup</a></li>
                    <li><a href="see_recipe.jsp?recipeID=19">Minestrone</a></li>
                    <li><a href="see_recipe.jsp?recipeID=20">Tom Yum </a></li>
                    <li><a href="see_recipe.jsp?recipeID=21">Miso Soup</a></li>
                    <li><a href="see_recipe.jsp?recipeID=22">Goulash Soup</a></li>
                    <li><a href="see_recipe.jsp?recipeID=23">Lentil Soup</a></li>
                    <li><a href="see_recipe.jsp?recipeID=24">Hot and Sour Soup</a></li>
                    <li><a href="see_recipe.jsp?recipeID=25">Canh Chua</a></li>
                    <li><a href="see_recipe.jsp?recipeID=26">Borscht</a></li>
                    <li><a href="see_recipe.jsp?recipeID=27">Pho</a></li>
                    <li><a href="see_recipe.jsp?recipeID=28">Clam Chowder</a></li>
                    <li><a href="see_recipe.jsp?recipeID=29">Scotch Broth</a></li>
                </ul>
            </div>
            <div class="menu__category">
                <h2 class="category__title" onclick="toggleRecipeList(this)">Chaat</h2>
                <ul class="recipe__list" style="display: none;">
                	<li><a href="see_recipe.jsp?recipeID=30">Masala Puri Chaat</a></li>
                	<li><a href="see_recipe.jsp?recipeID=31">Dahi Aloo Chaat</a></li>
                    <li><a href="see_recipe.jsp?recipeID=32">Kutchi Dabeli</a></li>
                    <li><a href="see_recipe.jsp?recipeID=33">Crunchy Papdi Chaat</a></li>
                    <li><a href="see_recipe.jsp?recipeID=34">Samosa Chaat</a></li>
                    <li><a href="see_recipe.jsp?recipeID=35">Kachumber Salad Chaat</a></li>
                    <li><a href="see_recipe.jsp?recipeID=36">Paneer Tikka Chaat</a></li>
                    <li><a href="see_recipe.jsp?recipeID=37">Spicy Aloo Tikki Chaat</a></li>
                    <li><a href="see_recipe.jsp?recipeID=38">Masala Pav Chaat</a></li>
                    <li><a href="see_recipe.jsp?recipeID=39">Raj Kachori Chaat</a></li>
                    <li><a href="see_recipe.jsp?recipeID=40">Katori Chaat</a></li>
                    <li><a href="see_recipe.jsp?recipeID=41">Dahi Puri</a></li>
                    <li><a href="see_recipe.jsp?recipeID=42">Bombay Bhel Puri Chaat</a></li>
                    <li><a href="see_recipe.jsp?recipeID=43">Spicy Aloo Tikki Chaat</a></li>
                </ul>
            </div>
            <div class="menu__category">
                <h2 class="category__title" onclick="toggleRecipeList(this)">Pasta</h2>
                <ul class="recipe__list" style="display: none;">
                    <li><a href="see_recipe.jsp?recipeID=44">Spaghetti Carbonara</a></li>
                    <li><a href="see_recipe.jsp?recipeID=45">Pad Thai</a></li>
                    <li><a href="see_recipe.jsp?recipeID=46">Ramen</a></li>
                    <li><a href="see_recipe.jsp?recipeID=47">Lo Mein</a></li>
                    <li><a href="see_recipe.jsp?recipeID=48">Fettuccine Alfredo</a></li>
                    <li><a href="see_recipe.jsp?recipeID=49">Penne Arrabbiata</a></li>
                    <li><a href="see_recipe.jsp?recipeID=50">Lasagna</a></li>
                    <li><a href="see_recipe.jsp?recipeID=51">Ravioli</a></li>
                    <li><a href="see_recipe.jsp?recipeID=52">Macaroni and Cheese</a></li>
                    <li><a href="see_recipe.jsp?recipeID=53">Cacio e Pepe</a></li>
                    <li><a href="see_recipe.jsp?recipeID=54">Cannelloni</a></li>
                    <li><a href="see_recipe.jsp?recipeID=55">Jajangmyeon</a></li>
                    <li><a href="see_recipe.jsp?recipeID=56">Pesto Pasta</a></li>
                </ul>
            </div>
            <div class="menu__category">
                <h2 class="category__title" onclick="toggleRecipeList(this)">Chicken</h2>
                <ul class="recipe__list" style="display: none;">
                    <li><a href="see_recipe.jsp?recipeID=57">Teriyaki Chicken</a></li>
                    <li><a href="see_recipe.jsp?recipeID=58">Chicken Biryani</a></li>
                    <li><a href="see_recipe.jsp?recipeID=59">Chicken Samosa</a></li>
                    <li><a href="see_recipe.jsp?recipeID=60">Chicken Shawarma</a></li>
                    <li><a href="see_recipe.jsp?recipeID=61">Fried Chicken</a></li>
                    <li><a href="see_recipe.jsp?recipeID=62">Chicken Paramesan</a></li>
                    <li><a href="see_recipe.jsp?recipeID=63">Tandoori chicken</a></li>
                    <li><a href="see_recipe.jsp?recipeID=64">Chicken Adobo</a></li>
                    <li><a href="see_recipe.jsp?recipeID=65">Chicken Cordon Bleu </a></li>
                    <li><a href="see_recipe.jsp?recipeID=66">Chicken Pad Thai</a></li>
                    <li><a href="see_recipe.jsp?recipeID=67">Chicken Souvlaki</a></li>
                    <li><a href="see_recipe.jsp?recipeID=68">Chicken Fajitas</a></li>
                    <li><a href="see_recipe.jsp?recipeID=69">Chicken Pea Curry</a></li>
                    <li><a href="see_recipe.jsp?recipeID=70">Chicken Paasta</a></li>
                    <li><a href="see_recipe.jsp?recipeID=71">Chicken stir fry</a></li>
                </ul>
            </div>
            <div class="menu__category">
                <h2 class="category__title" onclick="toggleRecipeList(this)">Paneer</h2>
                <ul class="recipe__list" style="display: none;">
                    <li><a href="see_recipe.jsp?recipeID=72"></a>Hariyali Paneer</li>
                    <li><a href="see_recipe.jsp?recipeID=73">Chingari Paneer</a></li>
                    <li><a href="see_recipe.jsp?recipeID=74">Paneer Ghee Roast</a></li>
                    <li><a href="see_recipe.jsp?recipeID=75">Tawa Paneer</a></li>
                    <li><a href="see_recipe.jsp?recipeID=76">Paneer Tikka Masala</a></li>
                    <li><a href="see_recipe.jsp?recipeID=77">Palak Paneer</a></li>
                    <li><a href="see_recipe.jsp?recipeID=78">Paneer Bhurji</a></li>
                    <li><a href="see_recipe.jsp?recipeID=79">Kadai Paneer</a></li>
                    <li><a href="see_recipe.jsp?recipeID=80">Paneer Pulao</a></li>
                    <li><a href="see_recipe.jsp?recipeID=81">Paneer Jalfrezi</a></li>
                    <li><a href="see_recipe.jsp?recipeID=82">Paneer Kathi Roll</a></li>
                    <li><a href="see_recipe.jsp?recipeID=83">Paneer Salad</a></li>
                    <li><a href="see_recipe.jsp?recipeID=84">Paneer Pakora</a></li>
                    <li><a href="see_recipe.jsp?recipeID=85">Paneer Biryani</a></li>
                </ul>
            </div>
            <div class="menu__category">
                <h2 class="category__title" onclick="toggleRecipeList(this)">Shrimp</h2>
                <ul class="recipe__list" style="display: none;">
                    <li><a href="see_recipe.jsp?recipeID=86">Shrimp Tacos</a></li>
                    <li><a href="see_recipe.jsp?recipeID=87">Shrimp Tempura</a></li>
                    <li><a href="see_recipe.jsp?recipeID=88">Shrimp Fried Rice</a></li>
                    <li><a href="see_recipe.jsp?recipeID=89">Spicy Cajun Shrimp</a></li>
                    <li><a href="see_recipe.jsp?recipeID=90">Shrimp Scampi</a></li>
                    <li><a href="see_recipe.jsp?recipeID=91">Shrimp Cocktai</a></li>
                    <li><a href="see_recipe.jsp?recipeID=92">Shrimp Étouffée</a></li>
                    <li><a href="see_recipe.jsp?recipeID=93">Shrimp Ceviche</a></li>
                    <li><a href="see_recipe.jsp?recipeID=94">Shrimp Po' Boy</a></li>
                    <li><a href="see_recipe.jsp?recipeID=95">Shrimp Gumbo</a></li>
                    <li><a href="see_recipe.jsp?recipeID=96">Shrimp Linguine</a></li>
                    <li><a href="see_recipe.jsp?recipeID=97">Shrimp Bisque</a></li>
                    <li><a href="see_recipe.jsp?recipeID=98">Shrimp and Avocado Salad</a></li>
                    <li><a href="see_recipe.jsp?recipeID=99">Shrimp and Grits</a></li>
                    <li><a href="see_recipe.jsp?recipeID=100">Grilled Shrimp Skewers</a></li>
                </ul>
            </div>
            <div class="menu__category">
                <h2 class="category__title" onclick="toggleRecipeList(this)">Jams</h2>
                <ul class="recipe__list" style="display: none;">
                    <li><a href="see_recipe.jsp?recipeID=101">Mango Jam</a></li>
                    <li><a href="see_recipe.jsp?recipeID=102">Fig Jam</a></li>
                    <li><a href="see_recipe.jsp?recipeID=103">Orange Marmalade</a></li>
                    <li><a href="see_recipe.jsp?recipeID=104">Jam Bars</a></li>
                    <li><a href="see_recipe.jsp?recipeID=105">Jam Tarts</a></li>
                    <li><a href="see_recipe.jsp?recipeID=106">Jam-Filled Muffins</a></li>
                    <li><a href="see_recipe.jsp?recipeID=107">Jam-Filled Doughnuts</a></li>
                    <li><a href="see_recipe.jsp?recipeID=108">Jam Crepes</a></li>
                    <li><a href="see_recipe.jsp?recipeID=109">Mixed Berry Jam</a></li>
                    <li><a href="see_recipe.jsp?recipeID=110">Grape Jam</a></li>
                    <li><a href="see_recipe.jsp?recipeID=111">Jam Thumbprint Cookies</a></li>
                    <li><a href="see_recipe.jsp?recipeID=112">Jam and Brie Crostini</a></li>
                    <li><a href="see_recipe.jsp?recipeID=113">Jam Drizzle Cupcakes</a></li>
                    <li><a href="see_recipe.jsp?recipeID=114">Jam Layered Parfait</a></li>
                    <li><a href="see_recipe.jsp?recipeID=115">Jam Dipped Pretzel Rods</a></li>                  
                </ul>
            </div>
        </div>
    </section>
        
    <script>
    function toggleRecipeList(element) {
        const recipeList = element.nextElementSibling;
        recipeList.style.display = recipeList.style.display === 'none' ? 'block' : 'none';
    }

    
</script>

</body>
</html>