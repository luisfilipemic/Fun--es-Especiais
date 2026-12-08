% Determinação da Solução Gráfica da Equação de Laplace bidimensional Unidemencional
% As condições de contorno para este problema são:
% u_x(0,y)=0, u_x(a,y)=0, u(x,0)=0 e u(x,b)=f(x)
% Sendo a função f(x) um triângulo simétrico de altura 1.
clear, clc
a=2;                   % Largura x da placa
b=2;                   % Altura y da placa
h=100;                 % Máxina temperatura inicial
u0=25;                 % Temperatura contante em u(0,y)=F(y)=u0
w=15;                  % Número de Harmônicas
Nx=100;                % Número de Amostras em x
Ny=100;                % Número de Amostras em y
y=linspace(0,b,Ny);    % Vetor de y
x=linspace(0,a,Nx);    % Vetor de x
[X,Y]=meshgrid(x,y);
u1=zeros(Nx,Ny);        % Inicializando a função solução 1
u2=zeros(Nx,Ny);        % Inicializando a função solução 2
% Plot das condições de contorno
ui=zeros(Nx,Ny);        % Plot das condições de contorno
f=u0*ones(size(x));                  % Condição para u(x,0)
g=u0*exp(x/a*log(h/u0));   % Condição para u(x,b)
F=u0*y/a;        % Condição para u(0,y)
G=u0*exp(y/b*log(h/u0));   % Condição para u(a,y)
ui(:,1)=f;
ui(:,end)=g;
ui(1,:)=F;
ui(end,:)=G;
figure
aa=bar3(ui,1);
set(aa,'edgecolor','none');
ylabel('Coordenanda y (m)','fontname','Times New Roman','fontsize',10), 
xlabel('Coordenanda x (m)','fontname','Times New Roman','fontsize',10)
% formatfig(12,8),axis([0 Nx+1 0 Ny+1 0 max(max(ui))])
for k = 1:length(aa)
    index = logical(kron(ui(:,k) == 0,ones(6,1)));
    zData = get(aa(k),'zdata');
    zData(index,:) = NaN;
    set(aa(k),'cdata',zData);
    set(aa(k),'facecolor','interp');
end
for i = 1:numel(h)
  
end
% Calculo do somatório da função solução
for n=1:w
    A1(n)=-0.2e1 * u0 * (n * pi * cos(n * pi) - sin(n * pi)) / n ^ 2 / pi ^ 2;
    B1(n)=0.1e1 / sinh(n * pi * b / a) * (-0.2e1 * (pi * cos(n * pi) * h * n - n * pi * u0 - log(h / u0) * sin(n * pi) * h) / (n ^ 2 * pi ^ 2 + log(h / u0) ^ 2) + 0.2e1 * u0 * (n * pi * cos(n * pi) - sin(n * pi)) / n ^ 2 / pi ^ 2 * cosh(n * pi * b / a));
    u1=u1+(A1(n)*cosh(n*pi*Y/a)+B1(n)*sinh(n*pi*Y/a)).*sin(n*pi*X/a);
    A2(n)=-0.2e1 * u0 * (cos(n * pi) - 0.1e1) / n / pi;
    B2(n)=0.1e1 / sinh(n * pi * a / b) * (-0.2e1 * (pi * cos(n * pi) * h * n - n * pi * u0 - log(h / u0) * sin(n * pi) * h) / (n ^ 2 * pi ^ 2 + log(h / u0) ^ 2) + 0.2e1 * u0 * (cos(n * pi) - 0.1e1) / n / pi * cosh(n * pi * a / b));
    u2=u2+(A2(n)*cosh(n*pi*X/b)+B2(n)*sinh(n*pi*X/b)).*sin(n*pi*Y/b);
end
u=u1+u2;
figure
imagesc([min(x) max(x)],[min(y) max(y)],u)
ylabel('Coordenanda y (m)','fontname','Times New Roman','fontsize',10), 
xlabel('Coordenanda x (m)','fontname','Times New Roman','fontsize',10)
% formatfig(12,8)%, axis([30 60 0 60])

figure
surf(X,Y,u,'EdgeAlpha',0), alpha 1.0
ylabel('Coordenanda y (m)','fontname','Times New Roman','fontsize',10), 
xlabel('Coordenanda x (m)','fontname','Times New Roman','fontsize',10)
% formatfig(12,8)%, axis([30 60 0 60])

% Gráfico de contornos (Isotermas)
figure
[C,h] = contour(X,Y,u,15);
%set(h,'ShowText','on','TextStep',get(h,'LevelStep'))
ylabel('Coordenanda y (m)','fontname','Times New Roman','fontsize',10)
xlabel('Coordenanda x (m)','fontname','Times New Roman','fontsize',10)
title('Isotermas','fontname','Times New Roman','fontsize',10)
formatfig(12,8)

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