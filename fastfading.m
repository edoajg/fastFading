%% Comparativa: Rayleigh (NLOS) vs Rician (LOS)
clear; clc; close all;

%% 1. Configuración
Fs = 1e5;              % Tasa de muestreo (100 kHz)
DopplerFreq = 40;      % Doppler (40 Hz - Coche en ciudad)
NumSamples = 3000;     % Duración de la prueba
t = (0:NumSamples-1)/Fs;

% Señal base (onda continua para ver la envolvente pura)
txSig = ones(NumSamples, 1); 

%% 2. Configuración de Canales

% --- Caso A: Rayleigh (El "Peor Caso" - Sin línea de vista) ---
% Típico de celular en el bolsillo dentro de un edificio
chanRay = comm.RayleighChannel(...
    'SampleRate', Fs, ...
    'MaximumDopplerShift', DopplerFreq, ...
    'PathDelays', [0], 'AveragePathGains', [0]);

% --- Caso B: Rician K=2 (Línea de vista DEBIL) ---
% Típico de entorno urbano donde ves la antena pero hay árboles
chanRice_Weak = comm.RicianChannel(...
    'SampleRate', Fs, ...
    'MaximumDopplerShift', DopplerFreq, ...
    'KFactor', 2, ...         % K bajo = Mucha dispersión
    'PathDelays', [0], 'AveragePathGains', [0]);

% --- Caso C: Rician K=15 (Línea de vista FUERTE) ---
% Típico de enlace microondas o satelital directo
chanRice_Strong = comm.RicianChannel(...
    'SampleRate', Fs, ...
    'MaximumDopplerShift', DopplerFreq, ...
    'KFactor', 15, ...        % K alto = Dominio del camino directo
    'PathDelays', [0], 'AveragePathGains', [0]);

%% 3. Simulación
% Reseteamos canales para asegurar independencia
reset(chanRay); reset(chanRice_Weak); reset(chanRice_Strong);

rxRay = chanRay(txSig);
rxRice_Weak = chanRice_Weak(txSig);
rxRice_Strong = chanRice_Strong(txSig);

%% 4. Visualización

figure('Position', [100, 100, 1000, 700], 'Name', 'Rayleigh vs Rician');

% --- Gráfica 1: Envolvente en el Tiempo ---
subplot(2,1,1);
plot(t, 20*log10(abs(rxRay)), 'b', 'LineWidth', 1); hold on;
plot(t, 20*log10(abs(rxRice_Weak)), 'Color', [0.8500 0.3250 0.0980], 'LineWidth', 1); % Naranja
plot(t, 20*log10(abs(rxRice_Strong)), 'Color', [0.4660 0.6740 0.1880], 'LineWidth', 1.5); % Verde
yline(0, 'k--', 'Potencia Nominal');

title(['Comparación en el Tiempo (Doppler = ' num2str(DopplerFreq) ' Hz)']);
xlabel('Tiempo (s)'); ylabel('Potencia (dB)');
legend('Rayleigh (Sin LOS)', 'Rician K=2 (LOS Débil)', 'Rician K=15 (LOS Fuerte)', 'Location', 'SouthWest');
grid on; ylim([-35 5]);

% --- Gráfica 2: Histogramas (Densidad de Probabilidad - PDF) ---
subplot(2,1,2);
hist_bins = -40:0.5:10;
% Normalizamos 'pdf' para que el área sume 1
histogram(20*log10(abs(rxRay)), hist_bins, 'Normalization', 'pdf', 'FaceColor', 'b', 'FaceAlpha', 0.3); hold on;
histogram(20*log10(abs(rxRice_Weak)), hist_bins, 'Normalization', 'pdf', 'FaceColor', [0.85 0.32 0.1], 'FaceAlpha', 0.3);
histogram(20*log10(abs(rxRice_Strong)), hist_bins, 'Normalization', 'pdf', 'FaceColor', [0.46 0.67 0.18], 'FaceAlpha', 0.3);

title('Estadística de la Señal Recibida');
xlabel('Nivel de Potencia (dB)'); ylabel('Probabilidad de Ocurrencia');
legend('Rayleigh (Muy disperso)', 'Rician K=2', 'Rician K=15 (Muy estable)');
grid on; xlim([-30 8]);