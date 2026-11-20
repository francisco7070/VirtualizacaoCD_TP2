async function loadMessage() {
    try {
        const response = await fetch('/api');
        const data = await response.json();

        document.getElementById('content').innerHTML = `
            <h1>Home</h1>
            <p>${data.message}</p>
        `;

    } catch (error) {
        console.error('Error:', error);
    }
}

function loadPage(page) {

    const content = document.getElementById('content');

    const pages = {
        home: loadMessage,

        profile: () => {
            content.innerHTML = `
                <h1>Profile</h1>
                <p>Profile page content.</p>
            `;
        },

        settings: () => {
            content.innerHTML = `
                <h1>Settings</h1>
                <p>Settings page content.</p>
            `;
        }
    };

    if (pages[page]) {
        pages[page]();
    }
}

// Sidebar navigation
document.querySelectorAll('.sidebar button').forEach(button => {

    button.addEventListener('click', () => {

        document.querySelectorAll('.sidebar button')
            .forEach(btn => btn.classList.remove('active'));

        button.classList.add('active');

        loadPage(button.dataset.page);
    });

});

// Initial page
loadPage('home');