/* Tema claro/escuro compartilhado por todas as páginas.
   Padrão do site: escuro. A escolha fica salva no navegador (localStorage)
   e vale para todas as páginas. Para o padrão ser claro, troque "escuro"
   por "claro" na constante PADRAO.

   O botão .lua pode ter uma <img> (meia-lua.png / sol.svg, na mesma pasta)
   ou apenas texto (☾ / ☀). */

(function () {
    var CHAVE = "tema-jovemnerd";
    var PADRAO = "escuro";
    var raiz = document.documentElement;

    var tema = PADRAO;
    try {
        var salvo = localStorage.getItem(CHAVE);
        if (salvo === "claro" || salvo === "escuro") tema = salvo;
    } catch (e) {}

    // Aplica antes da página aparecer (evita "piscar")
    raiz.setAttribute("data-tema", tema);

    document.addEventListener("DOMContentLoaded", function () {
        var botao = document.querySelector(".lua");
        if (!botao) return;

        var img = botao.querySelector("img");
        var pasta = img ? img.getAttribute("src").replace(/[^\/]+$/, "") : "";

        function atualizarBotao() {
            var escuro = raiz.getAttribute("data-tema") === "escuro";
            botao.setAttribute("aria-label", escuro ? "Mudar para tema claro" : "Mudar para tema escuro");

            if (img) {
                // No tema escuro mostra o sol (vai para o claro); no claro mostra a lua
                img.setAttribute("src", pasta + (escuro ? "sol.svg" : "meia-lua.png"));
            } else {
                botao.textContent = escuro ? "☀" : "☾";
            }
        }

        botao.addEventListener("click", function () {
            var novo = raiz.getAttribute("data-tema") === "escuro" ? "claro" : "escuro";
            raiz.setAttribute("data-tema", novo);
            try { localStorage.setItem(CHAVE, novo); } catch (e) {}
            atualizarBotao();
        });

        atualizarBotao();
    });
})();
