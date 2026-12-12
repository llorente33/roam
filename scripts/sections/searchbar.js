document.addEventListener('DOMContentLoaded', () => {
    const books = [];

    const bookNodes = document.querySelectorAll('.book-piece').forEach((card) => {
        const bookTitle = card.querySelector('.book-title');
        books.push({ text: bookTitle.textContent, element: card});
    });


    const searchInput = document.querySelector('.data-search');

    searchInput.addEventListener('input', (e) => {
        const value = e.target.value.trim().toLowerCase();

        books.forEach(({ text, element }) => {
            const isVisible = text.toLowerCase().includes(value);
            element.classList.toggle('hide', !isVisible);
        });  
    });
});



