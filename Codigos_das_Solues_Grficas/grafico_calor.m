% Gráfico da solução da Equação do Calor com perda de calor.
% Solução:
%   u(x,t) = e^(-h t) [ A0/2 + sum_{n=1}^{inf} An e^(-k (n pi/L)^2 t) cos(n pi x/L) ]
%   A0 = (2/L) int_0^L f(x) dx
%   An = (2/L) int_0^L f(x) cos(n pi x/L) dx
% As condições deste problema são:
% u_x(0,t)=0 e u_x(L,t)=0 e u(x,0)=f(x)

%% Gráfico em função do comprimento x
clear,clc
L=pi;
k=1;
h=0.1;              % Coeficiente de perda (ajuste conforme o enunciado)
f=@(x) 100*(x>=L/4 & x<=3*L/4);   % Condição inicial f(x) (EXEMPLO: pulso de 100 em L/4<=x<=3L/4; ajuste ao enunciado)
n=50;               % Número de Harmônicas
N=500;              % Número de Amostras
nt=8;               % Número de gráficos no tempo
x=linspace(0,L,N);  % Vetor Espaço
t=0:0.25:1.75;      % Vetor de Tempo (8 instantes)

xi=linspace(0,L,5000);  % Malha para integrar os coeficientes
A0=(2/L)*trapz(xi,f(xi));
for j=1:n
    A(j)=(2/L)*trapz(xi,f(xi).*cos(j*pi/L*xi));
end

for i=1:nt
    s=A0/2*ones(size(x));
    for j=1:n
    s=[s+A(j)*exp(-k*((j*pi/L)^2)*t(i))*cos(j*pi/L*x)];
    end
    u(i,:)=exp(-h*t(i))*s;
end
figure
plot(x,u),grid
xlabel('x (m)'),ylabel('u(x,t)')
legend('t=0 s','t=0.25 s','t=0.5 s','t=0.75 s','t=1 s','t=1.25 s','t=1.5 s','t=1.75 s')

%% Gráfico em função do Tempo
clear,clc
L=pi;
k=1;
h=0.1;              % Coeficiente de perda (ajuste conforme o enunciado)
f=@(x) 100*(x>=L/4 & x<=3*L/4);   % Condição inicial f(x) (EXEMPLO: pulso de 100 em L/4<=x<=3L/4; ajuste ao enunciado)
n=50;               % Número de Harmônicas
N=500;              % Número de Amostras
nx=5;               % Número de gráficos de posição
t=linspace(0,5,N);      % Vetor de Tempo
x=linspace(0,pi/2,nx);  % Vetor Espaço

xi=linspace(0,L,5000);
A0=(2/L)*trapz(xi,f(xi));
for j=1:n
    A(j)=(2/L)*trapz(xi,f(xi).*cos(j*pi/L*xi));
end

for i=1:nx
    s=A0/2*ones(size(t));
    for j=1:n
    s=[s+A(j)*exp(-k*((j*pi/L)^2)*t)*cos(j*pi/L*x(i))];
    end
    u(i,:)=exp(-h*t).*s;
end
figure
plot(t,u),grid
xlabel('t (s)'),ylabel('u(x,t)')
legend('x=0','x=\pi/8','x=\pi/4','x=3\pi/8','x=\pi/2')

%% Gráfico 3D da temperatura em Função do Tempo ao longo da Barra
clear,clc
L=pi;
k=1;
h=0.1;              % Coeficiente de perda (ajuste conforme o enunciado)
f=@(x) 100*(x>=L/4 & x<=3*L/4);   % Condição inicial f(x) (EXEMPLO: pulso de 100 em L/4<=x<=3L/4; ajuste ao enunciado)
n=50;               % Número de Harmônicas
N=500;              % Número de Amostras
t=linspace(0,5,N);  % Vetor de Tempo
x=linspace(0,L,N);  % Vetor Espaço
[X,T]=meshgrid(x,t);

xi=linspace(0,L,5000);
A0=(2/L)*trapz(xi,f(xi));
for j=1:n
    A(j)=(2/L)*trapz(xi,f(xi).*cos(j*pi/L*xi));
end

u=A0/2*ones(N,N);
for w=1:n
    u=u+A(w)*exp(-k*((w*pi/L)^2)*T).*cos(w*pi/L*X);
end
u=exp(-h*T).*u;
figure
surf(T,X,u,'EdgeAlpha', 0), view(45,45)
ylabel('x (m)'),xlabel('t (seg)'),zlabel('u(x,t)'), axis([0 5 0 L 0 150])
figure
surf(T,X,u,'EdgeAlpha', 0), axis([0 5 0 L])
ylabel('x (m)'),xlabel('t (seg)'),alpha 1.0 , view(0,90), grid
colorbar

%% Gráfico Animado
clear,clc
L=pi;
k=1;
h=0.1;              % Coeficiente de perda (ajuste conforme o enunciado)
f=@(x) 100*(x>=L/4 & x<=3*L/4);   % Condição inicial f(x) (EXEMPLO: pulso de 100 em L/4<=x<=3L/4; ajuste ao enunciado)
n=50;               % Número de Harmônicas
N=500;              % Número de Amostras
t=linspace(0,5,N/5);  % Vetor de Tempo
x=linspace(0,L,N);    % Vetor Espaço

xi=linspace(0,L,5000);
A0=(2/L)*trapz(xi,f(xi));
for j=1:n
    A(j)=(2/L)*trapz(xi,f(xi).*cos(j*pi/L*xi));
end

u=zeros(N/5,N);
figure
plot(x,f(x)),grid
axis([0 L 0 110])
set(gca,'NextPlot','replacechildren');
F(N/5) = struct('cdata',[],'colormap',[]);
for j=1:N/5
    s=A0/2*ones(size(x));
    for w=1:n
        s=s+A(w)*exp(-k*((w*pi/L)^2)*t(j))*cos(w*pi/L*x);
    end
    u(j,:)=exp(-h*t(j))*s;
    plot(x,u(j,:)),grid
    axis([0 L 0 110])
    F(j)=getframe;
end
movie(F,10)

