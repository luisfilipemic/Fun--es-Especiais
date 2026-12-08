function fourier_analyzer_gui
    % FOURIER_ANALYZER_GUI
    % Ferramenta didática para análise de Série de Fourier em Sinais Contínuos.
    % Modernização do código original (2012) para Docência/Engenharia.
    %
    % Recursos:
    % - Interface Gráfica interativa.
    % - Cálculo numérico otimizado (sem Symbolic Toolbox).
    % - Visualização de 3 ciclos.
    % - Espectros de Amplitude, Fase e Série Compacta.
    % - Animação da convergência.
    
    % Configuração da Janela Principal
    hFig = figure('Name', 'Analisador de Série de Fourier - UFPA/Engenharia', ...
                  'NumberTitle', 'off', ...
                  'Position', [100, 100, 1200, 700], ...
                  'Color', 'w', ...
                  'MenuBar', 'none');

    % --- PAINEL DE ENTRADA DE DADOS ---
    pnlInput = uipanel('Parent', hFig, 'Title', 'Definição da Função Periódica f(t)', ...
                       'Position', [0.01, 0.65, 0.25, 0.33], ...
                       'BackgroundColor', 'w', 'FontSize', 10, 'FontWeight', 'bold');

    % Cabeçalhos
    uicontrol(pnlInput, 'Style', 'text', 'String', 'Expressão (func de t)', 'Position', [10, 185, 120, 20], 'HorizontalAlignment', 'left', 'BackgroundColor', 'w', 'FontWeight', 'bold');
    uicontrol(pnlInput, 'Style', 'text', 'String', 'Início (ti)', 'Position', [140, 185, 60, 20], 'HorizontalAlignment', 'left', 'BackgroundColor', 'w', 'FontWeight', 'bold');
    uicontrol(pnlInput, 'Style', 'text', 'String', 'Fim (tf)', 'Position', [210, 185, 60, 20], 'HorizontalAlignment', 'left', 'BackgroundColor', 'w', 'FontWeight', 'bold');

    % Parte 1
    uicontrol(pnlInput, 'Style', 'text', 'String', 'Parte 1:', 'Position', [10, 160, 50, 20], 'BackgroundColor', 'w');
    inFunc1 = uicontrol(pnlInput, 'Style', 'edit', 'String', 't', 'Position', [60, 160, 70, 22]);
    inTi1   = uicontrol(pnlInput, 'Style', 'edit', 'String', '0', 'Position', [140, 160, 60, 22]);
    inTf1   = uicontrol(pnlInput, 'Style', 'edit', 'String', '1', 'Position', [210, 160, 60, 22]);

    % Parte 2
    uicontrol(pnlInput, 'Style', 'text', 'String', 'Parte 2:', 'Position', [10, 130, 50, 20], 'BackgroundColor', 'w');
    inFunc2 = uicontrol(pnlInput, 'Style', 'edit', 'String', '0', 'Position', [60, 130, 70, 22]);
    inTi2   = uicontrol(pnlInput, 'Style', 'edit', 'String', '1', 'Position', [140, 130, 60, 22]);
    inTf2   = uicontrol(pnlInput, 'Style', 'edit', 'String', '2', 'Position', [210, 130, 60, 22]);

    % Parte 3
    uicontrol(pnlInput, 'Style', 'text', 'String', 'Parte 3:', 'Position', [10, 100, 50, 20], 'BackgroundColor', 'w');
    inFunc3 = uicontrol(pnlInput, 'Style', 'edit', 'String', '0', 'Position', [60, 100, 70, 22], 'Enable', 'on');
    inTi3   = uicontrol(pnlInput, 'Style', 'edit', 'String', '', 'Position', [140, 100, 60, 22], 'Enable', 'on');
    inTf3   = uicontrol(pnlInput, 'Style', 'edit', 'String', '', 'Position', [210, 100, 60, 22], 'Enable', 'on');

    % Configurações de Simulação
    uicontrol(pnlInput, 'Style', 'text', 'String', 'Nº Harmônicas:', 'Position', [10, 60, 100, 20], 'HorizontalAlignment', 'left', 'BackgroundColor', 'w');
    inHarmonics = uicontrol(pnlInput, 'Style', 'edit', 'String', '20', 'Position', [110, 60, 50, 22]);

    btnCalc = uicontrol(pnlInput, 'Style', 'pushbutton', 'String', 'CALCULAR SÉRIE', ...
                        'Position', [10, 10, 130, 35], 'Callback', @calcularSerie, ...
                        'FontWeight', 'bold', 'BackgroundColor', [0.2 0.6 1], 'ForegroundColor', 'w');

    btnAnim = uicontrol(pnlInput, 'Style', 'pushbutton', 'String', 'ANIMAR', ...
                        'Position', [150, 10, 120, 35], 'Callback', @animarSerie, ...
                        'FontWeight', 'bold', 'BackgroundColor', [0.2 0.8 0.4], 'ForegroundColor', 'w', 'Enable', 'off');

    % --- ÁREAS DOS GRÁFICOS ---
    
    % Gráfico Temporal (Domínio do Tempo)
    axTime = axes('Parent', hFig, 'Position', [0.32, 0.55, 0.65, 0.40]);
    title(axTime, 'Domínio do Tempo: f(t) vs Aproximação de Fourier');
    grid(axTime, 'on'); 
    box(axTime, 'on'); xlabel(axTime, 'Tempo (s)'); ylabel(axTime, 'Amplitude');
    
    % Gráfico Espectro Trigonométrico (An e Bn)
    axFreqAB = axes('Parent', hFig, 'Position', [0.05, 0.08, 0.40, 0.35]);
    title(axFreqAB, 'Espectro Trigonométrico (an e bn)');
    grid(axFreqAB, 'on'); xlabel(axFreqAB, 'Frequência (rad/s)'); ylabel(axFreqAB, 'Amplitude');

    % Gráfico Espectro Compacto (Cn e Fase)
    axFreqC = axes('Parent', hFig, 'Position', [0.55, 0.08, 0.40, 0.35]);
    title(axFreqC, 'Espectro Compacto (Cn e \theta_n)');
    grid(axFreqC, 'on'); xlabel(axFreqC, 'Frequência (rad/s)'); ylabel(axFreqC, 'Amplitude / Fase (graus)');

    % Variáveis globais para armazenar dados entre callbacks
    data = struct(); 

    % ---------------------------------------------------------------------
    % FUNÇÃO DE CÁLCULO (CORE)
    % ---------------------------------------------------------------------
    function calcularSerie(~, ~)
        try
            % 1. Ler entradas
            N = str2double(get(inHarmonics, 'String'));
            
            % Ler definições das funções (Partes)
            funcs = {}; 
            intervals = [];
            
            % Parte 1
            f1_str = get(inFunc1, 'String');
            t1_i = str2double(get(inTi1, 'String'));
            t1_f = str2double(get(inTf1, 'String'));
            if ~isnan(t1_i) && ~isnan(t1_f) && ~isempty(f1_str)
                funcs{end+1} = str2func_vec(f1_str);
                intervals(end+1, :) = [t1_i, t1_f];
            end
            
            % Parte 2
            f2_str = get(inFunc2, 'String');
            t2_i = str2double(get(inTi2, 'String'));
            t2_f = str2double(get(inTf2, 'String'));
            if ~isnan(t2_i) && ~isnan(t2_f) && ~isempty(f2_str) && t2_f > t2_i
                funcs{end+1} = str2func_vec(f2_str);
                intervals(end+1, :) = [t2_i, t2_f];
            end
            
            % Parte 3
            f3_str = get(inFunc3, 'String');
            t3_i = str2double(get(inTi3, 'String'));
            t3_f = str2double(get(inTf3, 'String'));
            if ~isnan(t3_i) && ~isnan(t3_f) && ~isempty(f3_str) && t3_f > t3_i
                funcs{end+1} = str2func_vec(f3_str);
                intervals(end+1, :) = [t3_i, t3_f];
            end
            
            if isempty(funcs)
                errordlg('Defina pelo menos a primeira função corretamente.', 'Erro');
                return;
            end
            
            % 2. Definições Básicas
            T0 = sum(intervals(:,2) - intervals(:,1)); % Período Total
            w0 = 2*pi / T0;
            f0 = 1/T0;
            
            % 3. Cálculo dos Coeficientes (Integral Numérica - Muito mais rápido que simbólico)
            % a0 = (1/T) * Integral(f(t))
            % an = (2/T) * Integral(f(t)*cos(nw0t))
            % bn = (2/T) * Integral(f(t)*sin(nw0t))
            
            a0 = 0;
            an = zeros(1, N);
            bn = zeros(1, N);
            
            % Loop pelas partes da função
            for k = 1:length(funcs)
                f_curr = funcs{k};
                ti = intervals(k,1);
                tf = intervals(k,2);
                
                % Cálculo do termo DC (a0)
                a0 = a0 + (1/T0) * integral(f_curr, ti, tf, 'ArrayValued', true);
                
                % Cálculo dos harmônicos
                for n = 1:N
                    func_cos = @(t) f_curr(t) .* cos(n*w0*t);
                    func_sin = @(t) f_curr(t) .* sin(n*w0*t);
                    
                    an(n) = an(n) + (2/T0) * integral(func_cos, ti, tf);
                    bn(n) = bn(n) + (2/T0) * integral(func_sin, ti, tf);
                end
            end
            
            % Série Compacta
            Cn = sqrt(an.^2 + bn.^2);
            Thetan = atan2(-bn, an); % Fase em radianos (referência cosseno)
            
            % 4. Preparar Vetores para Plotagem (Domínio do Tempo)
            % Criar vetor de tempo para 3 ciclos (anterior, atual, posterior)
            t_start_total = intervals(1,1) - T0;
            t_end_total   = intervals(end,2) + T0;
            t_plot = linspace(t_start_total, t_end_total, 1000);
            
            % Reconstruir f(t) original para os 3 ciclos (para comparação)
            ft_original = zeros(size(t_plot));
            % Mapear t_plot para o intervalo fundamental [0, T0] ou [ti_inicial, tf_final]
            % para avaliar a função periódica
            ti_global = intervals(1,1);
            
            for i = 1:length(t_plot)
                % Achar tempo correspondente no período fundamental
                t_mod = mod(t_plot(i) - ti_global, T0) + ti_global;
                
                % Verificar em qual parte cai
                val = 0;
                % Pequena correção numérica para bordas
                t_mod = round(t_mod*1e5)/1e5; 
                
                found = false;
                for k = 1:length(funcs)
                   if t_mod >= intervals(k,1) && t_mod <= intervals(k,2)
                       val = funcs{k}(t_mod);
                       found = true;
                       break;
                   end
                end
                % Se cair exatamente na borda final do ultimo intervalo (arredondamento)
                if ~found && abs(t_mod - intervals(end,2)) < 1e-4
                    val = funcs{end}(intervals(end,2));
                end
                ft_original(i) = val;
            end
            
            % Construir Aproximação de Fourier
            ft_approx = a0 * ones(size(t_plot));
            % Matriz para animação [Harmonica x PontosNoTempo]
            harmonics_contrib = zeros(N, length(t_plot));
            
            for n = 1:N
                harm_n = an(n)*cos(n*w0*t_plot) + bn(n)*sin(n*w0*t_plot);
                harmonics_contrib(n, :) = harm_n;
                ft_approx = ft_approx + harm_n;
            end
            
            % Armazenar dados na struct global
            data.t = t_plot;
            data.ft_orig = ft_original;
            data.ft_approx = ft_approx;
            data.a0 = a0;
            data.an = an;
            data.bn = bn;
            data.Cn = Cn;
            data.Thetan = Thetan;
            data.harmonics = harmonics_contrib;
            data.w0 = w0;
            data.N = N;
            
            % 5. Plotagem Estática Inicial
            plotarResultados();
            set(btnAnim, 'Enable', 'on');
            
        catch ME
            errordlg(['Erro no cálculo: ' ME.message], 'Erro');
        end
    end

    % ---------------------------------------------------------------------
    % FUNÇÃO DE PLOTAGEM
    % ---------------------------------------------------------------------
    function plotarResultados()
        % Plot Tempo
        cla(axTime);
        plot(axTime, data.t, data.ft_orig, 'b', 'LineWidth', 2, 'DisplayName', 'f(t) Original');
        hold(axTime, 'on'); 
        plot(axTime, data.t, data.ft_approx, 'r--', 'LineWidth', 1.5, 'DisplayName', ['Fourier (N=' num2str(data.N) ')']);
        grid;
        legend(axTime, 'Location', 'best');
        title(axTime, ['Comparação Temporal (Período T = ' num2str(2*pi/data.w0, '%.2f') 's)']);
        
        % Vetor de frequências para o eixo X
        freqs = (1:data.N) * data.w0;
        
        % Plot Espectro AN BN
        cla(axFreqAB);
        % Usar stem para discreto
        stem(axFreqAB, 0, data.a0, 'k', 'LineWidth', 2, 'DisplayName', 'DC (a0)'); hold(axFreqAB, 'on');
        stem(axFreqAB, freqs, data.an, 'b', 'Marker', 'o', 'DisplayName', 'an');
        stem(axFreqAB, freqs, data.bn, 'r', 'Marker', 'x', 'DisplayName', 'bn');
        legend(axFreqAB);
        
        % Plot Espectro Compacto
        cla(axFreqC);
        yyaxis(axFreqC, 'left');
        stem(axFreqC, freqs, data.Cn, 'k', 'LineWidth', 1.5, 'DisplayName', 'Cn (Módulo)');
        ylabel(axFreqC, 'Magnitude Cn');
        
        yyaxis(axFreqC, 'right');
        % Converter fase para graus
        stem(axFreqC, freqs, rad2deg(data.Thetan), 'm', 'LineStyle', ':', 'Marker', 'd', 'DisplayName', 'Fase (graus)');
        ylabel(axFreqC, 'Fase (Graus)');
        
        xlabel(axFreqC, 'Frequência (rad/s)');
    end

    % ---------------------------------------------------------------------
    % ANIMAÇÃO
    % ---------------------------------------------------------------------
    function animarSerie(~, ~)
        % Congelar interface
        set(btnAnim, 'Enable', 'off', 'String', 'Animando...');
        set(btnCalc, 'Enable', 'off');
        
        cla(axTime);
        % Plota o fundo (original)
        plot(axTime, data.t, data.ft_orig, 'Color', [0.8 0.8 0.8], 'LineWidth', 2, 'DisplayName', 'f(t) Original');
        hold(axTime, 'on');
        
        % Linha da aproximação que será atualizada
        hLine = plot(axTime, data.t, ones(size(data.t))*data.a0, 'r', 'LineWidth', 2, 'DisplayName', 'Soma Parcial');
        legend(axTime, 'Location', 'best');
        
        current_sum = ones(size(data.t)) * data.a0;
        
        % Loop de animação
        for n = 1:data.N
            current_sum = current_sum + data.harmonics(n, :);
            set(hLine, 'YData', current_sum);
            title(axTime, sprintf('Adicionando Harmônica n=%d (%.1f rad/s)', n, n*data.w0));
            drawnow limitrate; 
            pause(0.1); % Pausa para visualização
        end
        
        title(axTime, 'Convergência Completa');
        set(btnAnim, 'Enable', 'on', 'String', 'ANIMAR');
        set(btnCalc, 'Enable', 'on');
    end

    % ---------------------------------------------------------------------
    % HELPERS
    % ---------------------------------------------------------------------
    function fn = str2func_vec(str_expr)
        % Converte string do usuário (ex: "t^2") em função anônima vetorizada.
        % Substitui ^ por .^, * por .*, etc, para evitar erro de vetor.
        % Mas mantendo compatibilidade caso o usuário já tenha digitado o ponto.
        
        % Substituição simples (pode ser melhorada com regex se necessário)
        str_vec = strrep(str_expr, '^', '.^');
        str_vec = strrep(str_vec, '*', '.*');
        str_vec = strrep(str_vec, '/', './');
        % Remove duplicação caso o usuário tenha digitado ..^
        str_vec = strrep(str_vec, '..^', '.^');
        str_vec = strrep(str_vec, '.*', '.*'); % Se já existia, mantem
        
        % Cria função handle
        fn_str = ['@(t) ' str_vec];
        fn = str2func(fn_str);
    end

end