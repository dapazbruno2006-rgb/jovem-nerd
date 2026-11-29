/* Menu do hambúrguer (painel que abre embaixo do cabeçalho, como no site original).
   Cria o painel sozinho, então as páginas só precisam carregar este arquivo:
   <script src="../js/menu.js"></script>
   Os links são montados a partir da pasta deste script, então funcionam
   de qualquer pasta (htmls/, Podcasts/, noticias/...). */

(function () {
    var raiz = new URL("../", document.currentScript.src).href;

    var grupos = [
        {
            titulo: "Podcasts", classe: "menu-podcasts", destino: "Podcasts/podcasts.html",
            links: [
                ["NerdCast", "htmls/nerdcast.html"],
                ["NerdCast RPG", "htmls/nerdcast-rpg.html"],
                ["Caneca de Mamicas", "#"],
                ["Depois do Expediente", "#"],
                ["Nerdologia", "#"],
                ["NerdTech", "#"],
                ["Extras", "#"],
                ["Papo de Parceiro", "#"],
                ["França e o Labirinto", "#"],
                ["T-Zombii", "htmls/t-zombii.html"],
                ["Veja mais em Podcasts", "Podcasts/podcasts.html"]
            ]
        },
        {
            titulo: "Notícias", classe: "menu-noticias-grupo", destino: "noticias/noticias.html",
            links: [
                ["Filmes", "#"],
                ["Séries, TV e Streaming", "htmls/series-tv-streaming.html"],
                ["Games", "#"],
                ["Críticas", "#"],
                ["Entrevistas", "#"],
                ["Curiosidades e etc.", "#"],
                ["Veja mais em Notícias", "noticias/noticias.html"]
            ]
        },
        {
            titulo: "Vídeos", classe: "menu-videos", destino: "Videos/videos.html",
            links: [
                ["NerdOffice", "htmls/nerdoffice.html"],
                ["NerdPlayer", "#"],
                ["NerdCast Stories", "#"],
                ["Nerdologia", "#"],
                ["Depois do Expediente", "#"],
                ["NerdTour", "#"],
                ["TrailerOffice", "#"],
                ["Jovem Nerd Entrevista", "#"],
                ["Queimando a Língua", "#"],
                ["Sr. K", "#"],
                ["Veja mais em Vídeos", "Videos/videos.html"]
            ]
        }
    ];

    function href(destino) {
        return destino === "#" ? "#" : raiz + destino;
    }

    function montar() {
        var html = '<div class="menu-painel" id="menu-painel" aria-hidden="true"><div class="menu-colunas">';

        grupos.forEach(function (g) {
            var linhas = Math.ceil(g.links.length / 2);
            html += '<div class="menu-coluna ' + g.classe + '">' +
                '<a class="menu-aba" href="' + href(g.destino) + '">' + g.titulo + '</a>' +
                '<ul class="menu-lista" style="--linhas:' + linhas + '">';
            g.links.forEach(function (l) {
                html += '<li><a href="' + href(l[1]) + '">' + l[0] + '</a></li>';
            });
            html += '</ul></div>';
        });

        html += '</div></div>';

        var caixa = document.createElement("div");
        caixa.innerHTML = html;
        document.body.appendChild(caixa.firstChild);
    }

    document.addEventListener("DOMContentLoaded", function () {
        var botao = document.querySelector(".menubutton");
        var cabecalho = document.querySelector("header");
        if (!botao || !cabecalho) return;

        montar();

        var painel = document.getElementById("menu-painel");
        var texto = botao.querySelector(".menu-texto");
        var textoOriginal = texto ? texto.textContent : "";

        // Ícone "X" que substitui o hambúrguer quando o menu está aberto
        var x = document.createElement("span");
        x.className = "fechar-x";
        botao.insertBefore(x, texto);

        botao.setAttribute("aria-label", "Abrir menu");
        botao.setAttribute("aria-controls", "menu-painel");
        botao.setAttribute("aria-expanded", "false");

        function posicionar() {
            painel.style.top = cabecalho.getBoundingClientRect().bottom + "px";
        }

        function abrir() {
            posicionar();
            painel.classList.add("aberto");
            painel.setAttribute("aria-hidden", "false");
            document.documentElement.classList.add("menu-aberto");
            botao.setAttribute("aria-expanded", "true");
            botao.setAttribute("aria-label", "Fechar menu");
            if (texto) texto.textContent = "FECHAR";
        }

        function fechar() {
            painel.classList.remove("aberto");
            painel.setAttribute("aria-hidden", "true");
            document.documentElement.classList.remove("menu-aberto");
            botao.setAttribute("aria-expanded", "false");
            botao.setAttribute("aria-label", "Abrir menu");
            if (texto) texto.textContent = textoOriginal;
        }

        botao.addEventListener("click", function () {
            if (painel.classList.contains("aberto")) fechar(); else abrir();
        });

        // Links que ainda não têm página (#) fecham o menu
        painel.addEventListener("click", function (ev) {
            var link = ev.target.closest("a");
            if (link && link.getAttribute("href") === "#") {
                ev.preventDefault();
                fechar();
            }
        });

        document.addEventListener("keydown", function (ev) {
            if (ev.key === "Escape" && painel.classList.contains("aberto")) fechar();
        });

        window.addEventListener("resize", function () {
            if (painel.classList.contains("aberto")) posicionar();
        });
    });
})();
