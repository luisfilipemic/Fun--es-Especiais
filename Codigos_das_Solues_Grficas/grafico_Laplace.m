% Determinação da Solução Gráfica da Equação de Laplace bidimensional Unidemencional
% As condições de contorno para este problema são:
% u_x(0,y)=0, u_x(a,y)=0, u(x,0)=0 e u(x,b)=f(x)
% Sendo a função f(x) um triângulo simétrico de altura 1.
clear, clc
a=1;
b=1;
% Coeficiente A0=1/2
% Coeficiente An=0.4e1 * (0.2e1 * cos(n * pi / 0.2e1) - cos(n * pi) - 0.1e1) / n ^ 2 / pi ^ 2 / sinh(n * pi)

n=50;                 % Número de Harmônicas
Nx=500;                % Número de Amostras em x
Ny=500;
y=linspace(0,b,Ny);  % Vetor de Tempo
x=linspace(0,a,Nx);    % Vetor Espaço
[X,Y]=meshgrid(x,y);
A0=100*1/2;
u=zeros(Nx,Ny);
figure
% Para n=0
u=A0*Y;
for w=1:n
    A(w)=100*4*(2*cos(w*pi/2)-cos(w*pi)-1)/w^2/pi^2/sinh(w*pi);
    u=u+A(w)*sinh(w*pi*Y).*cos(w*pi*X);
end
imagesc([min(x) max(x)],[min(y) max(y)],u)
ylabel('Coordenanda y (m)','fontname','Times New Roman','fontsize',10), 
xlabel('Coordenanda x (m)','fontname','Times New Roman','fontsize',10)
%formatfig(12,8)%, axis([30 60 0 60])

% Gráfico de contornos (Isotermas)
figure
[C,h] = contour(X,Y,u,15);
%set(h,'ShowText','on','TextStep',get(h,'LevelStep'))
ylabel('Coordenanda y (m)','fontname','Times New Roman','fontsize',10)
xlabel('Coordenanda x (m)','fontname','Times New Roman','fontsize',10)
title('Isotermas','fontname','Times New Roman','fontsize',10)

%% Gráfico em função do Tempo
s=0;
uy=zeros(6,Ny);
for i=round(linspace(1,Ny,6))
    s=s+1;
    uy(s,:)=u(i,:);
    i
end
figure(3)
plot(x,uy),grid, axis([0 a 0 100])
ylabel('Temperatura u(c,y) m'), xlabel('Pontos y da placa (m)')
legend('x=0 m','x=0.2 m','x=0.4 m','x=0.6 m','x=0.8 m','x=1 m')

% Gráfico em função de X
s=0;
ux=zeros(Nx,6);
for i=round(linspace(1,Nx,6))
    s=s+1;
    ux(:,s)=u(:,i);
end
figure(4)
plot(y,ux),grid, axis([0 b 0 100]), ylabel('Temperatura u(x,c) m')
xlabel('Pontos x da placa (m)')
legend('y=0 m','y=0.2 m','y=0.4 m','y=0.6 m','y=0.8 m','y=1 m')