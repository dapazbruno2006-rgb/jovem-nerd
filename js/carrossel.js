/* Carrossel de destaques e setas da barra de programas/categorias.
   Usado pelas páginas de listagem (NerdOffice, NerdCast, NerdCast RPG, Séries...). */

document.addEventListener("DOMContentLoaded", function () {
    var slides = document.querySelectorAll(".slide-nerdoffice");
    var bolinhas = document.querySelectorAll(".bolinha-nerdoffice");
    var carrossel = document.querySelector(".carrossel-nerdoffice");
    var lista = document.querySelector(".lista-programas");
    var anterior = document.querySelector(".programas-anterior");
    var proximo = document.querySelector(".programas-proximo");

    var atual = 0;
    var intervalo;

    function mostrar(indice) {
        if (!slides.length) return;
        slides[atual].classList.remove("ativo");
        if (bolinhas[atual]) bolinhas[atual].classList.remove("ativa");

        atual = (indice + slides.length) % slides.length;

        slides[atual].classList.add("ativo");
        if (bolinhas[atual]) bolinhas[atual].classList.add("ativa");
    }

    function iniciar() {
        clearInterval(intervalo);
        if (slides.length > 1) {
            intervalo = setInterval(function () { mostrar(atual + 1); }, 6000);
        }
    }

    bolinhas.forEach(function (bolinha, indice) {
        bolinha.addEventListener("click", function () {
            mostrar(indice);
            iniciar();
        });
    });

    // Pausa enquanto o mouse está sobre o carrossel
    if (carrossel) {
        carrossel.addEventListener("mouseenter", function () { clearInterval(intervalo); });
        carrossel.addEventListener("mouseleave", iniciar);
    }

    // Setas da barra de programas / categorias
    if (lista && anterior) {
        anterior.addEventListener("click", function () {
            lista.scrollBy({ left: -430, behavior: "smooth" });
        });
    }
    if (lista && proximo) {
        proximo.addEventListener("click", function () {
            lista.scrollBy({ left: 430, behavior: "smooth" });
        });
    }

    iniciar();
});
