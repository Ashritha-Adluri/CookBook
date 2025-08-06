<%
	if(session.getAttribute("name")==null){
		response.sendRedirect("login.jsp");
	}
%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link
      href="https://cdn.jsdelivr.net/npm/remixicon@4.1.0/fonts/remixicon.css"
      rel="stylesheet"
    />
    <link
      rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css"
    />
    <link rel="stylesheet" href="styles1.css" />
    <title>CookBook</title>
  </head>
  <body>
      <nav>
          <div class="nav__header">
              <div class="logo nav__logo">
                  <a href="index.html">Cook<span>Book</span></a>
              </div>
              <div class="nav__menu__btn" id="menu-btn">
                  <span><i class="ri-menu-line"></i></span>
              </div>
          </div>
          <ul class="nav__links" id="nav-links">
              <li><a href="#home">Home</a></li>
              <li><a href="menu.jsp">Menu</a></li>
              
                         <li><a href="#special">Specials</a></li>
              <li><a href="#contact">Contact</a></li>
              <li><a href="login.jsp">Sign In</a></li>

          </ul>
          
          <!-- <div class="nav__btn">
              <button class="btn"><i class="ri-bookmark-line" id="seach-icon" ></i></button>
          </div>
          <div class="nav__btn">
              <button class="btn"><i class="ri-search-line"></i></button>
          </div>
          <div class=" ="account>
              <ul>
                  
                <div class="search-box">
    <form action="menu.jsp" method="get">
    <input type="text" id="searchInput" name="searchQuery" placeholder="Search recipes...">
    <button type="submit" class="btn-search" onclick="searchRecipes()"></button>
</form>
		</div>-->
                      
                  </div>
              </ul>
          </div>
      </nav>
    <header class="section__container header__container" id="home">
      <div class="header__image">
        <img src="images/header.png" alt="header" />
      </div>
      <div class="header__content">
        <h1>Cook, Eat & Enjoy The <span>True Taste</span>.</h1>
        <p class="section__description">
          Discover the true essence of culinary delight as you eat, and
          savor the authentic flavors that define the passion for food.
        </p>
        <div class="header__btn">
    <a href="menu.jsp">
        <button class="btn">Get Started</button>
    </a>
</div>

      </div>
    </header>

    <section class="section__container special__container" id="special">
      <h2 class="section__header">Featured Favorites</h2>
      <p class="section__description">
        Discover the most sought-after recipes loved by food enthusiasts worldwide, carefully curated for your culinary pleasure.
      </p>
      <div class="special__grid">
        <div class="special__card">
          <img src="images/special-1.png" alt="special" />
          <h4>Chicken Pea Curry</h4>
          <p>
            Diced chicken simmered in aromatic curry sauce with mixed veggies
            like potatoes, cauliflower, and beans for a hearty, flavorful dish.
          </p>
          <div class="special__ratings">
            <span><i class="ri-star-fill"></i></span>
            <span><i class="ri-star-fill"></i></span>
            <span><i class="ri-star-fill"></i></span>
            <span><i class="ri-star-fill"></i></span>
            <span><i class="ri-star-fill"></i></span>
          </div>
          

<div class="special__footer">
    <button id="recipeButton" class="btn">See Recipe</button>
</div>

<script>
    document.getElementById("recipeButton").addEventListener("click", function() {
        
        window.location.href = 'see_recipe.jsp?recipeID=43'; 
    });
</script>




        </div>
        <div class="special__card">
          <img src="images/special-2.png" alt="special" />
          <h4>Chicken Pasta</h4>
          <p>
            Tender chicken strips wok-tossed with a colorful array of fresh
            vegetables in a flavorful blend of spices and sauces.
          </p>
          <div class="special__ratings">
            <span><i class="ri-star-fill"></i></span>
            <span><i class="ri-star-fill"></i></span>
            <span><i class="ri-star-fill"></i></span>
            <span><i class="ri-star-fill"></i></span>
            <span><i class="ri-star-fill"></i></span>
          </div>
          

<div class="special__footer">
    <button id="recipeButton1" class="btn">See Recipe</button>
</div>

<script>
    document.getElementById("recipeButton1").addEventListener("click", function() {
        
        window.location.href = 'see_recipe.jsp?recipeID=44'; 
    });
</script>


        </div>
        <div class="special__card">
          <img src="images/special-3.png" alt="special" />
          <h4>Chicken Stir-Fry</h4>
          <p>
            Al dente pasta tossed with chicken strips and a mix of vibrant
            vegetables in a creamy garlic herb sauce, offering a delightful
            pasta experience.
          </p>
          <div class="special__ratings">
            <span><i class="ri-star-fill"></i></span>
            <span><i class="ri-star-fill"></i></span>
            <span><i class="ri-star-fill"></i></span>
            <span><i class="ri-star-fill"></i></span>
            <span><i class="ri-star-fill"></i></span>
          </div>
          
          
          <div class="special__footer">
    <button id="recipeButton2" class="btn">See Recipe</button>
</div>

<script>
    document.getElementById("recipeButton2").addEventListener("click", function() {
        
        window.location.href = 'see_recipe.jsp?recipeID=45'; 
    });
</script>
          
          
        </div>
      </div>
    </section>

    <section class="section__container explore__container">
      <div class="explore__image">
        <img src="images/explore.png" alt="explore" />
      </div>
      <div class="explore__content">
        <h1 class="section__header">Cook Healthy & Tasty Food</h1>
        <p class="section__description">
          Indulge in the art of cooking nutritious yet delicious meals. 
          Explore a plethora of recipes designed to nourish and satisfy. 
          Let your kitchen be the canvas for culinary creativity and wellness.
        </p>
        <div class="explore__btn">
    <a href="menu.jsp">
        <button class="btn">
            Explore Recipes <span><i class="ri-arrow-right-line"></i></span>
        </button>
    </a>
</div>

      </div>
    </section>

    <section class="section__container banner__container">
      <div class="banner__card">
        <span class="banner__icon"><i class="ri-menu-search-line"></i></span>
        <h4>Search Your Food</h4>
        <p>
          Uncover a world of flavors, ingredients, and recipes tailored to your tastes
         and preferences. From global cuisines to local delights, embark on a journey
          of culinary discovery.
        </p>
        
      </div>
      <div class="banner__card">
        <span class="banner__icon"><i class="ri-bowl-line"></i></i></span>
        <h4>Cook Your Food</h4>
        <p>
          Explore a realm of possibilities as you transform raw ingredients
           into delectable dishes. From simple staples to gourmet creations,
            let your creativity sizzle and your taste buds rejoice with every
             savory bite.
        </p>
        
      </div>
      <div class="banner__card">
        <span class="banner__icon"><i class="ri-star-smile-fill"></i></span>
        <h4>Enjoy Your Food</h4>
        <p>
          Sit back, relax, and savor the flavors of your meticulously prepared
          meal. Delight in the deliciousness of every bite, knowing that
          your satisfaction is our top priority.
        </p>
        
      </div>
    </section>

    <section class="chef" id="chef">
      <img src="images/topping.png" alt="topping" class="chef__bg" />
      <div class="section__container chef__container">
        <div class="chef__image">
          <img src="images/logo1.png" alt="chef" />
        </div>
        <div class="chef__content">
          <h2 class="section__header">Taste the World: Our Culinary Masterpieces Await</h2>
          <p class="section__description">
            Embark on a global culinary journey with our diverse collection of exquisite
             recipes. From tantalizing appetizers to decadent desserts, immerse yourself
              in a world of culinary masterpieces. Let your taste buds wander
               and discover new favorites that await in every dish.
          </p>
          <ul class="chef__list">
            <li>
              <span><i class="ri-checkbox-fill"></i></span>
              Savour culinary brilliance from people worldwide.
            </li>
            <li>
              <span><i class="ri-checkbox-fill"></i></span>
              Experience innovative creations with attention to detail.
            </li>
            <li>
              <span><i class="ri-checkbox-fill"></i></span>
              Enjoy dishes crafted with an unwavering passion for perfection.
            </li>
          </ul>
        </div>
      </div>
    </section>

    <footer class="footer" id="contact">
      <div class="section__container footer__container">
        <div class="footer__col">
          <div class="logo footer__logo">
            <a href="#">Cook<span>Book</span></a>
          </div>
          <p class="section__description">
            Embark on a gastronomic journey with CookBook, where every bite tells
            a story and every dish is crafted to perfection.
          </p>
        </div>
        <div class="footer__col">
          <h4>Product</h4>
          <ul class="footer__links">
            <li><a href="#">Menu</a></li>
            <li><a href="#">Specials</a></li>
            <li><a href="#">Meal Deals</a></li>
            <li><a href="#">Catering Options</a></li>
            <li><a href="#">Seasonal Offerings</a></li>
          </ul>
        </div>
        <div class="footer__col">
          <h4>Information</h4>
          <ul class="footer__links">
            <li><a href="#">Nutrition Information</a></li>
            <li><a href="#">Allergen Information</a></li>
            <li><a href="#">Terms of Service</a></li>
            <li><a href="#">Privacy Policy</a></li>
          </ul>
        </div>
        
      </div>
      
    </footer>

    <script src="https://unpkg.com/scrollreveal"></script>
    <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
    <script src="main.js"></script>
  </body>
</html>