
const content = document.getElementById("content");
const buttons = document.querySelectorAll(".sidebar-btn");

// Correspondência entre os botões e as categorias da base de dados
const categories = {
    cpu: "CPU",
    ram: "RAM",
    io: "IO",
    rede: "Network"
};

// Endereço do backend visto pelo browser
const API_URL = "http://localhost:3000/api/benchmarks";

// Escapar texto para utilização no HTML
function escapeHTML(value) {
    return String(value).replace(/[&<>"']/g, char => ({
        "&": "&amp;",
        "<": "&lt;",
        ">": "&gt;",
        '"': "&quot;",
        "'": "&#39;"
    })[char]);
}

// Apresentar a página Dashboard
function showHome() {
    content.innerHTML = `
        <h1>Dashboard</h1>
        <p>Aplicação de Benchmarks Primeiro Trabalho de VCD.</p>
        <p>Selecione uma categoria na barra lateral para consultar os resultados.</p>
    `;
}

// Consultar os benchmarks no backend
async function loadBenchmarks(category) {
    content.innerHTML = `
        <h1>${escapeHTML(category)}</h1>
        <p>A carregar resultados...</p>
    `;

    try {
        const response = await fetch(
            `${API_URL}/${encodeURIComponent(category)}`
        );

        if (!response.ok) {
            throw new Error("Não foi possível obter os resultados.");
        }

        const data = await response.json();

        displayBenchmarks(category, data);

    } catch (error) {
        console.error(error);

        content.innerHTML = `
            <h1>${escapeHTML(category)}</h1>
            <p>Ocorreu um erro ao carregar os benchmarks.</p>
            <p>Verifica se o backend e a base de dados estão ativos.</p>
        `;
    }
}

// Apresentar os resultados numa tabela
function displayBenchmarks(category, data) {
    content.innerHTML = `
        <h1>Benchmarks - ${escapeHTML(category)}</h1>
    `;

    if (data.length === 0) {
        content.innerHTML += "<p>Não existem resultados para esta categoria.</p>";
        return;
    }

    const table = document.createElement("table");

    table.innerHTML = `
        <thead>
            <tr>
                <th>Benchmark</th>
                <th>Métrica</th>
                <th>Ambiente</th>
                <th>Execução</th>
                <th>Resultado</th>
            </tr>
        </thead>
        <tbody>
            ${data.map(item => `
                <tr>
                    <td>${escapeHTML(item.benchmark)}</td>
                    <td>${escapeHTML(item.metric)}</td>
                    <td>${escapeHTML(item.environment)}</td>
                    <td>${escapeHTML(item.execution_number)}</td>
                    <td>${escapeHTML(item.value)} ${escapeHTML(item.unit)}</td>
                </tr>
            `).join("")}
        </tbody>
    `;

    content.appendChild(table);
}

// Associar os cliques aos botões
buttons.forEach(button => {
    button.addEventListener("click", () => {

        // Atualizar botão ativo
        buttons.forEach(btn => btn.classList.remove("active"));
        button.classList.add("active");

        const page = button.dataset.page;

        if (page === "home") {
            showHome();
        } else {
            const category = categories[page];
            loadBenchmarks(category);
        }
    });
});

// Página inicial
showHome();
