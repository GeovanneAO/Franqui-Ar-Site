// Menu responsivo e ano automático do rodapé.
document.addEventListener("DOMContentLoaded", () => {
  const botaoMenu = document.querySelector(".menu-toggle");
  const menu = document.querySelector(".menu");

  if (botaoMenu && menu) {
    botaoMenu.addEventListener("click", () => {
      const aberto = menu.classList.toggle("aberto");
      botaoMenu.setAttribute("aria-expanded", String(aberto));
      botaoMenu.setAttribute("aria-label", aberto ? "Fechar menu" : "Abrir menu");
    });

    menu.querySelectorAll("a").forEach((link) => {
      link.addEventListener("click", () => {
        menu.classList.remove("aberto");
        botaoMenu.setAttribute("aria-expanded", "false");
      });
    });
  }

  document.querySelectorAll(".ano-atual").forEach((elemento) => {
    elemento.textContent = new Date().getFullYear();
  });
});
