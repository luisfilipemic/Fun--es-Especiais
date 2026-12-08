% Gráfico da solução da Equação do Calor (Condições Homogêneas)
% As condições de contorno e inicial deste problema são:
% u(0,t) = 0, u(L,t) = 0
% u(x,0) = 1 para 0 < x < L/2 e 0 para L/2 < x < L

%% Gráfico em função do comprimento x
clear, clc
L = pi;
k = 1;
n = 50;               % Número de Harmônicas
N = 500;              % Número de Amostras
nt = 9;               % Número de gráficos no tempo
x = linspace(0, L, N);  % Vetor Espaço
t = linspace(0, 2, nt); % Vetor de Tempo

u = zeros(nt, N);
for i = 1:nt
    s = zeros(size(x));
    for j = 1:n
        s = s + (2/(j*pi))*(1 - cos(j*pi/2))*exp(-k*((j*pi/L)^2)*t(i))*sin(j*pi/L*x);
    end 
    u(i,:) = s;
end

fig1 = figure;
plot(x, u), grid
title('Distribuição Espacial da Temperatura em Diferentes Tempos')
xlabel('x (m)'), ylabel('u(x,t)')
legend('t=0 s','t=0.25 s','t=0.5 s','t=0.75 s','t=1 s','t=1.25 s','t=1.5 s','t=1.75 s','t=2 s')
exportgraphics(fig1, 'distribuicao_espacial.png', 'Resolution', 300);

%% Gráfico em função do Tempo
clear, clc
L = pi;
k = 1;
n = 50;               % Número de Harmônicas
N = 500;              % Número de Amostras
nx = 5;               % Número de posições analisadas
t = linspace(0, 5, N); % Vetor Tempo
x = linspace(0, L, nx); % Vetor Espaço (0, L/4, L/2, 3L/4, L)

u = zeros(nx, N);
for i = 1:nx
    s = zeros(size(t));
    for j = 1:n
        s = s + (2/(j*pi))*(1 - cos(j*pi/2))*exp(-k*((j*pi/L)^2)*t)*sin(j*pi/L*x(i));
    end 
    u(i,:) = s;
end

fig2 = figure;
plot(t, u), grid
title('Evolução Temporal da Temperatura em Posições Fixas')
xlabel('t (s)'), ylabel('u(x,t)')
legend('x = 0','x = L/4','x = L/2','x = 3L/4','x = L')
exportgraphics(fig2, 'evolucao_temporal.png', 'Resolution', 300);

%% Gráfico 3D da temperatura em Função do Tempo ao longo da Barra
clear, clc
L = pi;
k = 1;
n = 50;               % Número de Harmônicas
N = 200;              % Número de Amostras para a malha 3D
t = linspace(0, 5, N); % Vetor Tempo
x = linspace(0, L, N); % Vetor Espaço
[X, T] = meshgrid(x, t);
u = zeros(N, N);

for j = 1:N % Loop no Tempo
    for i = 1:N % Loop no Espaço
        for w = 1:n
            u(j,i) = u(j,i) + (2/(w*pi))*(1 - cos(w*pi/2))*exp(-k*((w*pi/L)^2)*t(j))*sin(w*pi/L*x(i));
        end
    end
end

fig3 = figure;
surf(T, X, u, 'EdgeAlpha', 0), view(45, 45)
ylabel('x (m)'), xlabel('t (s)'), zlabel('u(x,t)')
title('Superfície 3D de Temperatura u(x,t)')
axis([0 5 0 L 0 1.2])
exportgraphics(fig3, 'superficie_3d.png', 'Resolution', 300);

fig4 = figure;
surf(T, X, u, 'EdgeAlpha', 0), axis([0 5 0 L])
ylabel('x (m)'), xlabel('t (s)'), alpha 1.0, view(0, 90), grid
title('Mapa de Calor (Visão Superior)')
colorbar
exportgraphics(fig4, 'mapa_de_calor.png', 'Resolution', 300);

%% Gráfico Animado
clear, clc
L = pi;
k = 1;
n = 50;               % Número de Harmônicas
N = 300;              % Número de Pontos no Espaço
num_frames = 100;     % Número de Quadros da Animação
t = linspace(0, 5, num_frames); % Vetor Tempo
x = linspace(0, L, N);         % Vetor Espaço

u = zeros(num_frames, N);

fig5 = figure;
plot(x, zeros(size(x)))
axis([0 L 0 1.2])
grid on
xlabel('x (m)'), ylabel('u(x,t)')
title('Animação da Dissipação Térmica')
set(gca, 'NextPlot', 'replacechildren');
F(num_frames) = struct('cdata', [], 'colormap', []);

gif_filename = 'animacao_dissipacao.gif';

for j = 1:num_frames
    for i = 1:N
        for w = 1:n
            u(j,i) = u(j,i) + (2/(w*pi))*(1 - cos(w*pi/2))*exp(-k*((w*pi/L)^2)*t(j))*sin(w*pi/L*x(i));
        end
    end
    plot(x, u(j,:), 'LineWidth', 1.5)
    axis([0 L 0 1.2])
    grid on
    F(j) = getframe;
    
    % Exportação de cada quadro para arquivo GIF animado
    exportgraphics(fig5, gif_filename, 'Append', true);
end

movie(F, 2, 15) % Executa o filme 2 vezes a 15 quadros por segundo