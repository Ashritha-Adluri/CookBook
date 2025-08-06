// Add your JavaScript code here, if needed

// Example of adding menu items dynamically
document.addEventListener("DOMContentLoaded", function() {
    var menuItems = document.querySelector('.menu-items');

    for (var i = 1; i <= 100; i++) {
        var menuItem = document.createElement('div');
        menuItem.classList.add('menu-item');
        menuItem.textContent = 'Menu Item ' + i;
        menuItems.appendChild(menuItem);
    }
});
