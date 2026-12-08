% Determinação da Solução Gráfica da Equação de Laplace bidimencional em 
% coordenadas polares.
% Modelagem do problema: u_rr+r*u_r+r^2*u_TT=0, T=>theta
% Condições de contorno:
% u(r,0)=0, u(r,pi)=0; u(r,T) é limitada em r->0; u(c,T)=f(T)
% Sendo a função f(x) um triângulo simétrico de altura 1.
clear, clc
c=5;                   % Raio da Placa circular
a=2.5;                   % Constante de propagação da onda
h=10;                 % Máximo deslocamento inicial
v0=20;                  % Mánima velocidade inicial
w=50;                  % Número de Harmônicas
Nr=100;                % Número de Amostras em r
NT=100;                % Número de Amostras em theta
Nt=250;                 % Número de Amostras no tempo
t=linspace(0,10,Nt);   % Vetor de tempo
T=linspace(0,2*pi,NT); % Vetor de theta
r=linspace(0,c,Nr);    % Vetor de r
[R,T1]=meshgrid(r,T);  
U=zeros(Nr,w);         % Inicializando a função solução
u=zeros(Nr,NT);         % Inicializando a função solução

% Auto-valores da solução
tic
z=besselzero(0,w,1)./c;
toc
[Rz,Z]=meshgrid(r,z);
% Gráfico Animado
D=figure(1);
surf(R.*cos(T1),R.*sin(T1),u','EdgeAlpha',0), alpha 1.0,
colormap(jet), axis([-c c -c c -2 2]), %view(0,90)
set(gca,'NextPlot','replacechildren')
F(Nt) = struct('cdata',[],'colormap',[]);
filename = 'u(r,T,t)_tempo.gif';
tic
for j=1:Nt
    A=-0*(4*h./(100*c.*Z.^3)).*(Z.*c.*besselj(0,Z.*c/10)-20.*besselj(1,Z.*c/10))./(besselj(1,Z.*c).^2);
    B=(-2*v0./(20*a*c*Z.^2)).*besselj(1,Z*c/20)./((besselj(1,Z*c)).^2);
    U=(A.*cos(a*Z*t(j))+B.*sin(a*Z*t(j))).*(besselj(0,Z.*Rz));
    ur=sum(U,1);
    [u,T1]=meshgrid(ur,T);
    surf(R.*cos(T1),R.*sin(T1),u,'EdgeAlpha',0), alpha 1.0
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