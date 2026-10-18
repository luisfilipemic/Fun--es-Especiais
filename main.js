/**
 * main.js - Interatividade e Navegação Acadêmica
 * Projeto: Soluções das EDOs por Séries (Tema Metropolis)
 */

document.addEventListener('DOMContentLoaded', () => {
  // ==========================================
  // 1. Botão Flutuante "Voltar ao Topo"
  // ==========================================
  const backToTopBtn = document.getElementById('back-to-top');

  if (backToTopBtn) {
    const toggleBackToTop = () => {
      if (window.scrollY > 280) {
        backToTopBtn.classList.add('visible');
      } else {
        backToTopBtn.classList.remove('visible');
      }
    };

    window.addEventListener('scroll', toggleBackToTop, { passive: true });

    backToTopBtn.addEventListener('click', () => {
      window.scrollTo({
        top: 0,
        behavior: 'smooth'
      });
    });
  }

  // ==========================================
  // 2. ScrollSpy (Destaque do Item Ativo no Menu)
  // ==========================================
  const sections = document.querySelectorAll('section[id]');
  const navLinks = document.querySelectorAll('nav a[href^="#"]');

  if (sections.length > 0 && navLinks.length > 0) {
    let isClickScrolling = false;

    // Se o usuário clicar em um link, destacar imediatamente
    navLinks.forEach(link => {
      link.addEventListener('click', () => {
        isClickScrolling = true;
        navLinks.forEach(l => l.classList.remove('active'));
        link.classList.add('active');

        // Permitir que o evento de scroll retome após a animação de rolagem suave
        setTimeout(() => {
          isClickScrolling = false;
        }, 600);
      });
    });

    const updateActiveNavOnScroll = () => {
      if (isClickScrolling) return;

      const scrollPos = window.scrollY + 120;
      const isAtBottom = (window.innerHeight + window.scrollY) >= (document.documentElement.scrollHeight - 60);

      let currentId = '';

      if (isAtBottom) {
        // Se chegou ao fim da página, ativa a última seção
        currentId = sections[sections.length - 1].getAttribute('id');
      } else {
        sections.forEach(section => {
          const top = section.offsetTop;
          const height = section.offsetHeight;
          if (scrollPos >= top && scrollPos < top + height) {
            currentId = section.getAttribute('id');
          }
        });
      }

      navLinks.forEach(link => {
        const targetId = link.getAttribute('href').replace('#', '');
        if (targetId === currentId) {
          if (!link.classList.contains('active')) {
            link.classList.add('active');
            // Mantém o item visível na barra de rolagem horizontal em telas pequenas
            link.scrollIntoView({ behavior: 'smooth', block: 'nearest', inline: 'center' });
          }
        } else {
          link.classList.remove('active');
        }
      });
    };

    window.addEventListener('scroll', updateActiveNavOnScroll, { passive: true });
    // Executa uma vez no carregamento
    updateActiveNavOnScroll();
  }
});

