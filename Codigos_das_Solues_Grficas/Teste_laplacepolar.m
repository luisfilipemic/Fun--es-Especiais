% =========================================================================
% Potencial eletrico em isolador semicircular de cabo coaxial
% Equacao de Laplace 2D polar - Equipe 5, Tema 12
% =========================================================================
clear; clc; close all

%% Diretorio de saida para as figuras
pasta = 'figuras_laplace';
if ~exist(pasta,'dir'), mkdir(pasta); end

%% Parametros
a  = 2;            % raio interno [m]
b  = 5;            % raio externo [m]
V0 = 20;           % [V/rad^2]
N  = 25;           % numero de termos (n = 1..N)
Nt = 400;          % amostras em theta
Nr = 400;          % amostras em r

%% Coeficientes
B0 = V0*pi^2/(6*log(a/b));
n  = 1:N;
An = 2*V0*(1+(-1).^n) ./ ( n.^2 .* ((b/a).^n - (a/b).^n) );

%% Funcoes da solucao
u0 = @(r) B0*log(r/b);                       % modo fundamental (logaritmico)
u  = @(r,th) solucao(r,th,B0,An,n,b);        % solucao completa

%% Verificacao das condicoes de contorno
th = linspace(0,pi,Nt);
erro_a = max(abs(u(a,th) - V0*th.*(pi-th)));
erro_b = max(abs(u(b,th)));
fprintf('Erro maximo em r=a (truncamento N=%d): %.4f V\n',N,erro_a);
fprintf('Erro maximo em r=b                   : %.2e V\n',erro_b);

%% (1) Perfis angulares de potencial: u(r_k,theta), theta in [0,pi]
rk  = [2.0 2.5 3.2 4.0 5.0];
cor = lines(numel(rk));
fig1 = figure('Name','Perfis angulares','Color','w');
hold on
for k = 1:numel(rk)
    plot(th, u(rk(k),th), 'LineWidth',1.6, 'Color',cor(k,:), ...
        'DisplayName',sprintf('r = %.1f m',rk(k)));
end
hold off, grid on
xlabel('\theta (rad)'), ylabel('u(r_k,\theta) (V)')
title('Perfis angulares de potencial')
xlim([0 pi]), legend('Location','northeast')

% Exportacao direta da Figura 1
exportgraphics(fig1, fullfile(pasta, 'perfis_angulares.png'), 'Resolution', 300);
exportgraphics(fig1, fullfile(pasta, 'perfis_angulares.pdf'), 'ContentType', 'vector');

%% (2) Decaimento radial: modo logaritmico x solucao completa
r   = linspace(a,b,Nr);
ths = [0 pi/4 pi/2];
nom = {'0','\pi/4','\pi/2'};
cor2 = lines(numel(ths));
fig2 = figure('Name','Decaimento radial','Color','w');
hold on
for k = 1:numel(ths)
    plot(r, u(r,ths(k)), 'LineWidth',1.6, 'Color',cor2(k,:), ...
        'DisplayName',['u(r,\theta = ' nom{k} ')']);
end
plot(r, u0(r), 'k--', 'LineWidth',2.4, ...
    'DisplayName','u_0(r) = B_0 ln(r/b)  (modo coaxial)');
hold off, grid on
xlabel('r (m)'), ylabel('u(r,\theta) (V)')
title('Decaimento radial: modo logaritmico vs. solucao completa')
xlim([a b]), legend('Location','northeast')

% Exportacao direta da Figura 2
exportgraphics(fig2, fullfile(pasta, 'decaimento_radial.png'), 'Resolution', 300);
exportgraphics(fig2, fullfile(pasta, 'decaimento_radial.pdf'), 'ContentType', 'vector');

%% (3) Mapa 2D da solucao no semicirculo
[R,T] = meshgrid(linspace(a,b,Nr), linspace(0,pi,Nt));
U = u(R,T);
fig3 = figure('Name','Mapa do potencial','Color','w');
surf(R.*cos(T), R.*sin(T), U, 'EdgeAlpha',0), view(0,90), axis equal tight
colorbar, xlabel('x (m)'), ylabel('y (m)')
title('Potencial u(r,\theta) no isolador semicircular')

% Exportacao direta da Figura 3
exportgraphics(fig3, fullfile(pasta, 'mapa_potencial.png'), 'Resolution', 300);
exportgraphics(fig3, fullfile(pasta, 'mapa_potencial.pdf'), 'ContentType', 'vector');

fprintf('Figuras exportadas com sucesso na pasta "%s".\n', pasta);

%% Funcao local (deve ficar no final do arquivo)
function U = solucao(r,th,B0,An,n,b)
    U = B0*log(r/b);
    for i = 1:numel(n)
        U = U + An(i)*((r/b).^n(i) - (b./r).^n(i)).*cos(n(i)*th);
    end
end