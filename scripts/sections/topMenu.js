function toggleHamburguerDropdown() {
    const hamButton = document.querySelector(".hamburguer-button");
    const hamDropdown = document.querySelector(".hamburguerDropdown");

    hamButton.addEventListener("click", function() {
        hamDropdown.classList.toggle("show");
    });
}

function toggleUserDropdown() {
    const userButton = document.querySelector(".accountButton");
    const userDropdown = document.querySelector(".accountDropdown");
    
    userButton.addEventListener("click", function() {
        userDropdown.classList.toggle("show");
    });
}

toggleHamburguerDropdown();
toggleUserDropdown();