% Determinação da Solução Gráfica da Equação de Laplace bidimencional em 
% coordenadas polares.
% Modelagem do problema: u_rr+r*u_r+r^2*u_TT=0, T=>theta
% Condições de contorno:
% u(r,0)=0, u(r,pi)=0; u(r,T) é limitada em r->0; u(c,T)=f(T)
% Sendo a função f(x) um triângulo simétrico de altura 1.
clear, clc
b=2;                   % Comprimento da placa ao longo de x
c=2;                   % Largura da placa ao longo de y
k=1.5;                 % Difusividade Térmica
u0=20;                 % Temperatura inicial nas bordas da placa
w=50;                  % Número de Harmônicas em x (m)
s=50;                  % Número de Harmônicas em y (n)
Nx=100;                % Número de Amostras em x
Ny=100;                % Número de Amostras em x
Nt=50;                % Número de Amostras no tempo
t=linspace(0,2,Nt);    % Vetor de tempo
y=linspace(0,c,Ny);    % Vetor de y
x=linspace(0,b,Nx);    % Vetor de x
[X,Y]=meshgrid(x,y);  
u=zeros(Nx,Ny);        % Inicializando a função solução

% Gráfico Animado
D=figure(1);
surf(X.*cos(Y),X.*sin(Y),u,'EdgeAlpha',0), alpha 1.0,
colormap(jet), axis([0 b 0 c 0 2*u0]), %view(0,90)
set(gca,'NextPlot','replacechildren')
F(Nt) = struct('cdata',[],'colormap',[]);
filename = 'u(x,y,t)_tempo.gif';
tic
for j=1:Nt
    for m=1:w
        for n=1:s
            A(m,n)=-0.4e1 * u0 * (((-1) ^ m) * pi ^ 4 * m ^ 2 * n ^ 2 - ((-1) ^ (m + n)) * pi ^ 4 * m ^ 2 * n ^ 2 + pi ^ 4 * m ^ 2 * ((-1) ^ n) * n ^ 2 - pi ^ 4 * m ^ 2 * n ^ 2 + (4 * (-1) ^ (0.2e1 + n) * b ^ 2 * c ^ 2) + (4 * (-1) ^ (0.1e1 + m + n) * b ^ 2 * c ^ 2) + (4 * (-1) ^ (0.2e1 + m) * b ^ 2 * c ^ 2) - (4 * b ^ 2 * c ^ 2)) / m ^ 3 / pi ^ 6 / n ^ 3;
            u=(A.*cos(a*Z*t(j))+B.*sin(a*Z*t(j))).*(besselj(0,Z.*Rz));
    ur=sum(U,1);
    [u,Y]=meshgrid(ur,y);
    surf(X.*cos(Y),X.*sin(Y),u,'EdgeAlpha',0), alpha 1.0
    colormap(jet), axis([-c c -c c -2 2]), %view(0,90)
    F(j)=getframe(D);
    close all
    % Gerar imagem .gif
    im = frame2im(F(j));
    [imind,cm] = rgb2ind(im,256);
    if j == 1;
       imwrite(imind,cm,filename,'gif', 'Loopcount',inf);
    else
       imwrite(imind,cm,filename,'gif','WriteMode','append');
    end
end
tic
%movie2avi(F,'u(r,T,t)_tempo.avi');
fig = figure;
movie(fig,F,2)

% figure
% imagesc([min(r.*cos(T)) max(r.*cos(T))],[min(r.*cos(T)) max(r.*cos(T))],u)
% ylabel('Coordenanda y (m)','fontname','Times New Roman','fontsize',10), 
% xlabel('Coordenanda x (m)','fontname','Times New Roman','fontsize',10)
% formatfig(12,8)%, axis([30 60 0 60])

% figure
% surf(R.*cos(T1),R.*sin(T1),u,'EdgeAlpha',0), alpha 1.0,view(0,90)
% ylabel('Coordenanda y (m)','fontname','Times New Roman','fontsize',10), 
% xlabel('Coordenanda x (m)','fontname','Times New Roman','fontsize',10)
% formatfig(10,9-2)%, axis([30 60 0 60])
% 
% % Gráfico de contornos (Isotermas)
% figure
% [C,h] = contour(R.*cos(T1),R.*sin(T1),u,25);
% %set(h,'ShowText','on','TextStep',get(h,'LevelStep'))
% ylabel('Coordenanda y (m)','fontname','Times New Roman','fontsize',10)
% xlabel('Coordenanda x (m)','fontname','Times New Roman','fontsize',10)
% title('Isotermas','fontname','Times New Roman','fontsize',10)
% formatfig(10,9-2)

%% Gráfico em função do Tempo
s=0;
uy=zeros(12,Ny);
for i=round(linspace(1,Ny,12))
    s=s+1;
    uy(s,:)=u(i,:);
    i
end
figure(3)
plot(x,uy),grid, axis([0 c 0 100])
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
plot(y,ux),grid, axis([0 pi 0 100]), ylabel('Temperatura u(x,c) m')
xlabel('Pontos x da placa (m)')
legend('y=0 m','y=0.2 m','y=0.4 m','y=0.6 m','y=0.8 m','y=1 m')