%                   UNIVERSIDADE FEDEAL DO PARÁ
%                 CAMPUS UNIVERSITÁRIO DE TUCURUÍ
%                FACULDADE DE ENGENHARIA ELÉTRICA
%         
% EQUIPE: JEFFERSON SOUZA COSTA         MATRÍCULA: 09134000218
% 
% PROFESSOR MSc.: FABRÍCIO                                        
%                                        Tucuruí, 31 de Outubro de 2012
%
% --------------------------------------------------------------------
% INTRODUÇÂO:
% Este programa determina os coeficientes da série trigonométrica normal,
% trigonométrica compacta e da série exponencial de uma função periódica
% cujo período é determinado por até três funções contínuas analíticas.
% Além dos coeficientes, o programa exibe a forma de onda digitada no domínio do
% tempo com três ciclos, juntamente com a aproximação por série de Fourier
% para que o usuário visualize o resultado da aproximação por série
% trigonométrica de Fourier.
% O usuário do programa, ao ato da execussão, deve digitar a forma da função 1,
% posteriormente o intervalo inferior e superior de existencia desta função
% no período da função. Caso o período da função seja formado por mais de uma
% função, após a determinação da primeira função, o usuário deve entrar com a
% expressão da segunda função, bem como os intervalos inferior e superior da
% mesma respectivamente. 
% No caso do período da função ser formada por apenas uma função analítica,
% o usuário deve digitar zero quando o programa pedir a segunda função, o
% próprio algorítmo se encarrega de calcular para apenas uma função.
% Caso o período da função seja formado por mais de duas funções, após a 
% determinação da segunda função, o usuário deve entrar com a expressão da
% terceira função, bem como os intervalos inferior e superior da mesma 
% respectivamente. 
% No caso do período da função ser formada por apenas duas funções analíticas,
% o usuário deve digitar zero quando o programa pedir a terceira função, o
% próprio algorítmo se encarrega de calcular para apenas duas funções.

clear,close all,clc

syms t n demo1 demo2 s% Variáveis Simbólicas: t representa o tempo de forma 
                      % simbólica, o que permite calcular as intergrais de
                      % Fourie de forma simbólica;
                      % n representa as 'n' armônicas concideradas
                      % demo1 representa uma função de pulsos triangulares
                      % de amplitude 1 e período 2s. Ao digitar demo1
                      % quando o programa pedir a primeira função e
                      % prescionar enter, o programa calculará a série de
                      % Fourier para esta função. Esta função foi
                      % adicionada para especificar o primeiro trabalho de
                      % laboratório de telecomunicações.
                      % demo2 representa uma função exponecial de período
                      % pi e amplitude unitária. Ao digitar demo1
                      % quando o programa pedir a primeira função e
                      % prescionar enter, o programa calculará a série de
                      % Fourier para esta função. Esta função foi
                      % adicionada para especificar o primeiro trabalho de
                      % laboratório de telecomunicações

%% Variáveis Iniciciais do Programa

tam=20;  % Número de harmônicas
N=1000;  % Número de divisões do vetor de tempo

%% Declaração da forma analítica do período da função

qf=input('Digite a qnt de função q compõem um periodo da função: ');
% Determinação da Quantidade de Harmônicas para aproximação da série de
% Fourier;
tam=input('Digite a quantidade de harmônicas Desejadas: ');
if qf==1
% Entrada da primeira função
pf=input('Digite a primeira função no Tempo: '); % Esta função aguarda o usuário
% digitar a primeira função e digitar enter. A função deve ser digitada em função
% da letra t quando referente ao tempo. A função digitada será armazenada na 
% variável pf (primeira função).

pti=input('Digite o intevalo inferior da primeira função: ');% Entrada do limite
% inferior da primeira função.
pt0=input('Digite o intevalo superior da primeira função: ');% Entrada do limite
% superior da primeira função. O usuário devedigitar um valor maior que o
% digitado como limite inferior.
sf=0;
sti=pt0;
st0=pt0;
rf=0;
rti=st0;
rt0=st0;
end

if qf==2
% Entrada da primeira função
pf=input('Digite a primeira função no Tempo: '); % Esta função aguarda o usuário
% digitar a primeira função e digitar enter. A função deve ser digitada em função
% da letra t quando referente ao tempo. A função digitada será armazenada na 
% variável pf (primeira função).

pti=input('Digite o intevalo inferior da primeira função: ');% Entrada do limite
% inferior da primeira função.
pt0=input('Digite o intevalo superior da primeira função: ');% Entrada do limite
% superior da primeira função. O usuário devedigitar um valor maior que o
% digitado como limite inferior.

% Entrada da segunda função
sf=input('Digite a segunda função no Tempo (s p/ terminar): ');
sti=pt0;% Entrada do limite inferior da segunda função. O valor é igual ao limite
% superior da primeira função para garantir a continuidade.
st0=input('Digite o intevalo superior da segunda função: ');% Entrada do limite
% superior da segunda função. O usuário deve digitar um valor maior que o
% digitado como limite superior da primeira função. Caso esta condição não
% seja satisfeita, o resultado será deturpado.
rf=0;
rti=st0;
rt0=st0;
end

if qf==3
% Entrada da primeira função
pf=input('Digite a primeira função no Tempo: '); % Esta função aguarda o usuário
% digitar a primeira função e digitar enter. A função deve ser digitada em função
% da letra t quando referente ao tempo. A função digitada será armazenada na 
% variável pf (primeira função).

pti=input('Digite o intevalo inferior da primeira função: ');% Entrada do limite
% inferior da primeira função.
pt0=input('Digite o intevalo superior da primeira função: ');% Entrada do limite
% superior da primeira função. O usuário devedigitar um valor maior que o
% digitado como limite inferior.

% Entrada da segunda função
sf=input('Digite a segunda função no Tempo (s p/ terminar): ');
sti=pt0;% Entrada do limite inferior da segunda função. O valor é igual ao limite
% superior da primeira função para garantir a continuidade.
st0=input('Digite o intevalo superior da segunda função: ');% Entrada do limite
% superior da segunda função. O usuário deve digitar um valor maior que o
% digitado como limite superior da primeira função. Caso esta condição não
% seja satisfeita, o resultado será deturpado.

% Entrada da terçeira função
rf=input('Digite a terçeira função no Tempo (s p/ terminar): ');

rti=st0;% Entrada do limite inferior da terceira função. O valor é igual ao limite
% superior da segunda função para garantir a continuidade.
rt0=input('Digite o intevalo superior da terçeira função: ');% Entrada do limite
% superior da terceira função. O usuário deve digitar um valor maior que o
% digitado como limite superior da segunda função. Caso esta condição não
% seja satisfeita, o resultado será deturpado.
end

%% Calculo dos coeficientes da série trigonométrica de Fourier

T0=(pt0-pti)+(st0-sti)+(rt0-rti); % Calcula o perído total da função declarada
% levando em consideração a duranção das três funções declaradas

w0=2*pi/T0; % Frequência angular resultante

% Esta parte do programa calcula a fórmula pelas integrais de definição, os
% termos a0, an e bn da série trigonométrica de Fourier

% Como o programa pre-vê o seccionamento do período da função em até três 
% partes contínuas, as integrais também são particionadas em três partes, 
% mas o intervalo de integração corresponde ao intervalo de existencia de 
% cada função.

% Determinação do valor DC:
a0=1/T0*(int(pf,t,pti,pt0)+int(sf,t,sti,st0)+int(rf,t,sti,st0));

% Determinação dos coeficientes da componente em fase da série
an=2/T0*(int(pf*cos(w0*n*t),t,pti,pt0)+int(sf*cos(w0*n*t),t,sti,st0)+int(rf*cos(w0*n*t),t,sti,st0));

% Determinação dos coeficientes da componente em quadratura da série
bn=2/T0*(int(pf*sin(w0*n*t),t,pti,pt0)+int(sf*sin(w0*n*t),t,sti,st0)+int(rf*sin(w0*n*t),t,sti,st0));

% Para que seja possível o usuário visualisar a forma de onda digitada, bem
% como a aproximação por série de Fourier realizada, é necessário mostrar a
% forma de onda com pelo menos 3 ciclos em comparação com a série de
% Fourier. Para isso, foi criado um vetor de tempo 't1' de que gera um ciclo da
% função digitada que é composta por até três funções contínuas. Os limites
% deste vetor são o limite inferior da primeira onda e o limite superior da
% útima função declarada. Para gerar um ciclo anterior ao ciclo dado pelo o
% usuário, o programa cria uma matriz aumentada de tempo 't' que é composta
% por cópia atrasada, o própio e adiantada do vetor de tempo que gera um
% ciclo da função.

t1=linspace(pti,rt0,N); % Vetor de tempo base para determinação de um ciclo da função
t=[t1-T0,t1,t1+T0];     % Vetor de Tempo para três ciclos


%% Determinação das componentes de frequência para compor a forma de onda aproximada

xs=zeros(tam,length(t));% Cria uma matriz auxiliar que possui tantas linhas 
% quanto foi o número de armônicas 'tan' declarados no início do programa.
% Esta matriz será preenchida com as contribuições individuais de cada
% harmônica. Cada linha representá a contribuição de uma harmônica.

% Esta parte do programa calcula o valor numérico das componentes an, bn e
% theta_n para cada valor de n, variando de zero a 'tan'. Aproveitando o
% laço for, utilizado para determinar o valor das componentes de fase e de
% quadratura, foi calculada a contribuição de cada componente de frequência
% e esta é armazenada nas linhas da matriz xs auxiliar. Interno ao laço
% ainda existe um 'if' que torna zero o valor das compenentes quando estes
% são menores que um deterninado valor, neste caso de 1e-8.

for n=1:tam
    a(n)=subs(an);   % Calcula o valor de an substituindo o valor de n na 
                     % equação simbólica de an calculado a partir da integral
    if abs(a(n))<1e-8
       a(n)=0;
    end
    b(n)=subs(bn);   % Calcula o valor de bn substituindo o valor de n na 
                     % equação simbólica de bn calculado a partir da integral
    if abs(b(n))<1e-8
       b(n)=0;
    end
    th(n)=atan2(-b(n),a(n));% Determina o valor da componente de fase em função
                            % dos valores de an e bn determinados
    xs(n,:)=a(n)*cos(n*w0*t)+b(n)*sin(n*w0*t);% Calcula a contribuição 
    % individual de cada harmônica e armazena em uma linha da matriz xs
end

% A partir da obtensão da contribuição individual de cada componente de
% frequência, é possível obter a aproximação acumulativa das compenentes de
% frequência através da função cumsum aplicada a matriz xs. O resultado é uma 
% matriz onde cada linha representa a contribuição acumulativa de todas as
% componentes de frequência anteriores de tal forma que o última linha
% contém a aproximação de todas as componentes calculadas.

vf=a0+cumsum(xs);% Calculo das contribuições das n componentes de frequência

x1=subs(pf,t1).*ones(1,length(t1));
x2=subs(sf,t1).*ones(1,length(t1));
x3=subs(rf,t1).*ones(1,length(t1));

    % Primeiro ciclo
for k=1:length(t1)
    if ((t(k)>=(pti-T0))&(t(k)<=(pt0-T0)))
        x(k)=x1(k);
    end
    if ((t(k)>(sti-T0))&(t(k)<=(st0-T0)))
        x(k)=x2(k);
    end
    if ((t(k)>(rti-T0))&(t(k)<=(rt0-T0)))
        x(k)=x3(k);
    end
    % Segundo ciclo
    if ((t(k+length(t1))>=pti)&(t(k+length(t1))<=pt0))
        x(k+length(t1))=x1(k);
    end
    if ((t(k+length(t1))>sti)&(t(k+length(t1))<=st0))
        x(k+length(t1))=x2(k);
    end
    if ((t(k+length(t1))>rti)&(t(k+length(t1))<=rt0))
        x(k+length(t1))=x3(k);
    end
    % Terçeiro ciclo
    if ((t(k+2*length(t1))>=(pti+T0))&(t(k+2*length(t1))<=(pt0+T0)))
        x(k+2*length(t1))=x1(k);
    end
    if ((t(k+2*length(t1))>(sti+T0))&(t(k+2*length(t1))<=(st0+T0)))
        x(k+2*length(t1))=x2(k);
    end
    if ((t(k+2*length(t1))>(rti+T0))&(t(k+2*length(t1))<=(rt0+T0)))
        x(k+2*length(t1))=x3(k);
    end
end
        
%% Comparação de entre a curva real e a aproximação de Fourier
figure
plot(t,x,'b'),xlabel('t (s)'),ylabel('Amplitude'),hold on
grid,plot(t,vf(end,:),'r')
title('Aproximação em série de Fourier para a função x(t) digitada')
legend('x(t)','Aproximação')

%% Espectro de série trigonométrica normal e compacta e também a série exponencial
% Coeficiente da série trigonométrica de Fourier
a1=vpa([a0,a]);  % Componentes em fase
b1=vpa([0,b]);   % Componentes em quadratura
n=[0:tam]; % Vetor das componentes de frequência

% Coeficientes da série trigonométrica compacta de Fourier
c=sqrt(a1.^2+b1.^2); % Componentes de módulo
th1=[0,th];         % Componentes de fase da ´serie compacta

% Coeficientes da série exponencial de Fourier
da=(a-j*b)/2;
d=zeros(1,2*length(a)+1);

for i=0:length(a)-1
       d(i+1)=da(length(a)-i)';
       d(i+2+length(a))=da(i+1); 
end
d(1+length(a))=c(1);

%% Espectro da série trigonométrica
figure
subplot(2,2,1)
stem(n,a1),title('Componentes em Fase'),xlabel('n*\omega_0 (rad/s)'),ylabel('a_n'),grid
subplot(2,2,2)
stem(n,b1),title('Componentes em Quadratura'),xlabel('n*\omega_0 (rad/s)'),ylabel('b_n'),grid
subplot(2,2,3)
stem(n,c),title('Espectro de Módulo'),xlabel('n*\omega_0 (rad/s)'),ylabel('C_n'),grid
subplot(2,2,4)
stem(n,th1*180/pi),title('Espectro de Fase'),xlabel('n*\omega_0 (rad/s)'),ylabel('\theta_n (Graus)'),grid
    
%% Espectro da série exponencial
figure
subplot(2,1,1)
stem([-tam:tam],abs(d)),title('Espectro de Amplitude Exponencial'),xlabel('n*\omega_0 (rad/s)'),ylabel('|D_n|'),grid
subplot(2,1,2)
stem([-tam:tam],angle(d)*180/pi),title('Espectro de Fase Exponencial'),xlabel('n*\omega_0 (rad/s)'),ylabel('/_ D_n'),grid
