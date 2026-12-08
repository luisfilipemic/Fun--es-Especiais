% Exemplo 7: Soluação de problema de valor de contorno
% (x-1)y'' - xy1 + y = 0
% y(0) = -2 e y'(0) = 6

% Solução em Série de potência

dt = 0.1;
x = -5:dt:5;
C0 = -2;
C1 = 6;

y = C0 +C1*x;  % Os dis primeiros termos

for n=2:10
    y = y + C0*(x.^n)/factorial(n);

end

figure, plot(x,y)
