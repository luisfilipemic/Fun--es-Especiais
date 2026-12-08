% Determinação da Solução Gráfica da Equação de Laplace bidimencional em 
% coordenadas polares.
% Modelagem do problema: u_rr+r*u_r+r^2*u_TT=0, T=>theta
% Condições de contorno:
% u(r,0)=0, u(r,pi)=0; u(r,T) é limitada em r->0; u(c,T)=f(T)
% Sendo a função f(x) um triângulo simétrico de altura 1.
clear, clc
c=2;                   % Raio da Placa circular
h=100;                 % Máxina temperatura inicial
u0=50;                 % Mínima Temperatura
w=100;                  % Número de Harmônicas
Nr=500;                % Número de Amostras em r
NT=500;                % Número de Amostras em theta
T=linspace(0,2*pi,NT);    % Vetor de y
r=linspace(0,c,Nr);    % Vetor de x
[R,T1]=meshgrid(r,T);
u=ones(Nr,NT);         % Inicializando a função solução
A0=0;          % Constante a0/2 da série de Fourier
u=A0*u;

% Calculo do somatório da função solução
for n=1:w
    A(n)=0;
    B(n)=((16 * h - 16 * u0) * sin(pi * n / 0.2e1) + (-8 * h + 8 * u0) * sin(pi * n / 0.4e1) + (-8 * h + 8 * u0) * sin(0.3e1 / 0.4e1 * pi * n) - 0.2e1 * pi * n * u0 * ((-1) ^ n - 1)) / pi ^ 2 / n ^ 2 / c ^ n;
    u=u+(A(n)*cos(n*T1)+B(n)*sin(n*T1)).*(R.^n);
end
% figure
% imagesc([min(r.*cos(T)) max(r.*cos(T))],[min(r.*cos(T)) max(r.*cos(T))],u)
% ylabel('Coordenanda y (m)','fontname','Times New Roman','fontsize',10), 
% xlabel('Coordenanda x (m)','fontname','Times New Roman','fontsize',10)
% formatfig(12,8)%, axis([30 60 0 60])

figure
surf(R.*cos(T1),R.*sin(T1),u,'EdgeAlpha',0), alpha 1.0,view(0,90)
ylabel('Coordenanda y (m)','fontname','Times New Roman','fontsize',10), 
xlabel('Coordenanda x (m)','fontname','Times New Roman','fontsize',10)
%formatfig(10,9-2)%, axis([30 60 0 60])

% Gráfico de contornos (Isotermas)
figure
[C,h] = contour(R.*cos(T1),R.*sin(T1),u,25);
%set(h,'ShowText','on','TextStep',get(h,'LevelStep'))
ylabel('Coordenanda y (m)','fontname','Times New Roman','fontsize',10)
xlabel('Coordenanda x (m)','fontname','Times New Roman','fontsize',10)
title('Isotermas','fontname','Times New Roman','fontsize',10)
%formatfig(10,9-2)

%% Gráfico em função do Tempo
s=0;
uy=zeros(12,NT);
for i=round(linspace(1,NT,12))
    s=s+1;
    uy(s,:)=u(i,:);
    i
end
figure(3)
plot(r,uy),grid, axis([0 c 0 100])
ylabel('Temperatura u(c,y) m'), xlabel('Pontos y da placa (m)')
legend('x=0 m','x=0.2 m','x=0.4 m','x=0.6 m','x=0.8 m','x=1 m')

% Gráfico em função de X
s=0;
ux=zeros(Nr,6);
for i=round(linspace(1,Nr,6))
    s=s+1;
    ux(:,s)=u(:,i);
end
figure(4)
plot(T,ux),grid, axis([0 pi 0 100]), ylabel('Temperatura u(x,c) m')
xlabel('Pontos x da placa (m)')
legend('y=0 m','y=0.2 m','y=0.4 m','y=0.6 m','y=0.8 m','y=1 m')