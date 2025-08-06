document.querySelectorAll('.category__title').forEach(function(title) {
  title.addEventListener('click', function() {
    const flipCard = title.closest('.flip-card');
    flipCard.classList.toggle('flip');
  });
});

document.querySelector('.btn-search').addEventListener('click', function() {
  const searchInput = document.querySelector('.search-box input');
  const searchTerm = searchInput.value.trim();

  if (searchTerm) {
    window.location.href = `results.html?search=${searchTerm}`;
  } else {
    alert('Please enter a search term.');
  }
});

const queryParams = new URLSearchParams(window.location.search);
const searchTerm = queryParams.get('search');

if (searchTerm) {
  const resultsList = document.querySelector('.results__list');
  const recipes = getRecipes();

  recipes.forEach(function(recipe) {
    if (recipe.title.toLowerCase().includes(searchTerm.toLowerCase())) {
      const resultItem = document.createElement('li');
      resultItem.innerHTML = `
        <a href="recipe.html?id=${recipe.id}">
          <h2>${recipe.title}</h2>
          <p>${recipe.category}</p>
        </a>`;
      resultsList.appendChild(resultItem);
    }
  });
}