% =========================================================================
% Solução Gráfica da Equação da Onda Unidimensional  -- Questão 8
% -------------------------------------------------------------------------
% PVC:   u_tt = a^2 u_xx ,  0 < x < L ,  t > 0
%        u(0,t) = 0 ,  u(L,t) = 0
%        u(x,0) = f(x)  (triângulo simétrico, altura h em x = L/2)
%        u_t(x,0) = 0   (corda solta do repouso)
%
% Solução:
%   u(x,t) = sum_{n=1}^{inf} Bn * sin(n*pi*x/L) * cos(n*pi*a*t/L)
%   com  Bn = 8h/(n^2 pi^2) * sin(n*pi/2)      (e Bn* = 0)
% =========================================================================
clear; clc; close all

% ---------------------------- Parâmetros ---------------------------------
L  = pi;            % Comprimento da corda (m)
a  = 1;             % Velocidade de propagação da onda (m/s)
h  = 1;             % Altura do triângulo em x = L/2 (m)
n  = 100;           % Número de harmônicas
Nx = 1000;          % Número de amostras em x
Nt = 300;           % Número de amostras em t

T  = 2*L/a;                    % Período fundamental da corda
t  = linspace(0,T,Nt);         % Vetor de tempo (um período completo)
x  = linspace(0,L,Nx);         % Vetor de espaço

% ---------------------- Configurações de exportação ----------------------
pasta_saida = 'figuras_onda';  % Pasta onde as imagens serão salvas
resolucao   = 300;             % Resolução das imagens (dpi)
salvar_gif  = true;            % true para gerar o arquivo .gif da animação
if ~exist(pasta_saida,'dir'), mkdir(pasta_saida); end

% ------------------------- Coeficientes de Fourier ------------------------
A = zeros(1,n);                % Coeficientes de cos  (Bn da solução)
B = zeros(1,n);                % Coeficientes de sen  (Bn* = 0, repouso)
for w = 1:n
    A(w) = 8*h/(w^2*pi^2) * sin(w*pi/2);
    B(w) = 0;
end

% ----------------------------- Solução u(x,t) -----------------------------
u = zeros(Nt,Nx);
for j = 1:Nt
    for w = 1:n
        u(j,:) = u(j,:) + ( A(w)*cos(w*pi*a*t(j)/L) ...
                          + B(w)*sin(w*pi*a*t(j)/L) ) .* sin(w*pi*x/L);
    end
end

% ----------------------- Condição inicial exata f(x) ----------------------
f = zeros(1,Nx);
f(x <= L/2) = 2*h/L * x(x <= L/2);
f(x >  L/2) = 2*h/L * (L - x(x > L/2));

% =========================================================================
% Figura 1 - Gráfico Animado (exporta .gif e o quadro inicial em .png)
% =========================================================================
fig1 = figure(1);
plot(x,u(1,:),'LineWidth',2), grid on
axis([0 L -1.5*h 1.5*h])
set(gca,'NextPlot','replacechildren');

F(Nt) = struct('cdata',[],'colormap',[]);
arq_gif = fullfile(pasta_saida,'onda_animacao.gif');

for j = 1:Nt
    plot(x,u(j,:),'LineWidth',2), grid on
    axis([0 L -1.5*h 1.5*h])
    xlabel('Ponto da corda x (m)'), ylabel('Deslocamento u(x,t) (m)')
    title(sprintf('Animação da Corda Vibrante  (t = %.3f s)',t(j)))
    drawnow
    F(j) = getframe(fig1);

    if salvar_gif
        im = frame2im(F(j));
        [imind,cm] = rgb2ind(im,256);
        if j == 1
            imwrite(imind,cm,arq_gif,'gif','Loopcount',inf,'DelayTime',0.03);
        else
            imwrite(imind,cm,arq_gif,'gif','WriteMode','append','DelayTime',0.03);
        end
    end

    % Exporta o quadro inicial (t = 0) como imagem estática
    if j == 1
        exportar(fig1, fullfile(pasta_saida,'onda_quadro_inicial.png'), resolucao);
    end
end
movie(F,1)

% =========================================================================
% Figura 2 - Mapa de Calor (Espaço x Tempo)
% =========================================================================
fig2 = figure(2);
imagesc([min(t) max(t)],[min(x) max(x)],u')
set(gca,'YDir','normal')
colorbar
xlabel('Tempo t (s)','FontName','Times New Roman','FontSize',11)
ylabel('Ponto da corda x (m)','FontName','Times New Roman','FontSize',11)
title('Mapa de Deslocamento u(x,t)','FontName','Times New Roman','FontSize',12)
exportar(fig2, fullfile(pasta_saida,'onda_mapa_calor.png'), resolucao);

% =========================================================================
% Figura 3 - Perfil da corda em diferentes instantes de tempo
% =========================================================================
idx_t = round(linspace(1,Nt,9));
ut = zeros(9,Nx);
leg_t = cell(1,9);
for s = 1:9
    ut(s,:) = u(idx_t(s),:);
    leg_t{s} = sprintf('t = %.3f s',t(idx_t(s)));
end

fig3 = figure(3);
plot(x,ut,'LineWidth',1.2), grid on
axis([0 L -1.5*h 1.5*h])
xlabel('Ponto da corda x (m)'), ylabel('Deslocamento u(x,t) (m)')
title('Perfil da Corda em Diferentes Instantes de Tempo')
legend(leg_t,'Location','eastoutside')
exportar(fig3, fullfile(pasta_saida,'onda_perfis_tempo.png'), resolucao);

% =========================================================================
% Figura 4 - Deslocamento em função do tempo em posições fixas
% =========================================================================
idx_x = round(linspace(1,Nx,9));
ux = zeros(Nt,9);
leg_x = cell(1,9);
for s = 1:9
    ux(:,s) = u(:,idx_x(s));
    leg_x{s} = sprintf('x = %.3f m',x(idx_x(s)));
end

fig4 = figure(4);
plot(t,ux,'LineWidth',1.2), grid on
axis([0 T -1.5*h 1.5*h])
xlabel('Tempo t (s)'), ylabel('Deslocamento u(x,t) (m)')
title('Evolução Temporal do Deslocamento em Posições Fixas')
legend(leg_x,'Location','eastoutside')
exportar(fig4, fullfile(pasta_saida,'onda_evolucao_temporal.png'), resolucao);

% =========================================================================
% Figura 5 - Verificação: série (t = 0) x condição inicial exata f(x)
% =========================================================================
fig5 = figure(5);
plot(x,f,'b','LineWidth',2), hold on
plot(x,u(1,:),'r--','LineWidth',1.5), grid on
axis([0 L -0.2*h 1.3*h])
xlabel('Ponto da corda x (m)'), ylabel('Deslocamento u(x,0) (m)')
title('Verificação da Condição Inicial')
legend('f(x) exata',sprintf('Série de Fourier (N = %d)',n))
exportar(fig5, fullfile(pasta_saida,'onda_verificacao_inicial.png'), resolucao);

fprintf('\nImagens salvas na pasta: %s\n', fullfile(pwd,pasta_saida));

% =========================================================================
% Função auxiliar de exportação
% (usa exportgraphics; se não existir na versão do MATLAB, usa print)
% =========================================================================
function exportar(fig, arquivo, dpi)
    if exist('exportgraphics','file') == 2
        exportgraphics(fig, arquivo, 'Resolution', dpi);
    else
        print(fig, arquivo, '-dpng', sprintf('-r%d',dpi));
    end
end