%% Simulación de Fast Fading con Communications Toolbox
clear; clc; close all;

%% 1. Configuración del Sistema
Fs = 1e6;              % Tasa de muestreo (1 MHz)
maxDoppler = 100;      % Frecuencia Doppler máxima (Hz)

%% 2. Configuración del Canal
% Usamos el objeto estándar.
rayChan = comm.RayleighChannel(...
    'SampleRate',          Fs, ...
    'PathDelays',          [0], ...       % Flat Fading
    'AveragePathGains',    [0], ...       % 0dB
    'MaximumDopplerShift', maxDoppler);

%% 3. Generación de Señal (QPSK)
numBits = 20000;
data = randi([0 3], numBits, 1);      % Datos aleatorios
txSig = pskmod(data, 4, pi/4);        % Modulación QPSK

%% 4. Paso por el Canal
% Importante: reseteamos el canal antes de filtrar para asegurar repetibilidad si lo corres varias veces
reset(rayChan);
rxSig = rayChan(txSig);

%% 5. Visualización Profesional (Usando Constellation Diagram)
% Esta herramienta sustituye a 'scatterplot' y es mucho más rápida y dinámica.
cd = comm.ConstellationDiagram(...
    'ReferenceConstellation', pskmod(0:3, 4, pi/4), ...
    'Title', 'QPSK Recibida con Fast Fading', ...
    'XLimits', [-2 2], 'YLimits', [-2 2]);

% Visualizamos la señal recibida
cd(rxSig);

%% 6. Análisis en el Tiempo (Gráfica Manual)
figure('Name', 'Envolvente del Canal');
timeVect = (0:length(rxSig)-1) / Fs;
plot(timeVect, 20*log10(abs(rxSig)), 'b');
title(['Envolvente del Canal (Doppler = ' num2str(maxDoppler) ' Hz)']);
xlabel('Tiempo (s)'); ylabel('Potencia (dB)');
grid on;
ylim([-40 10]);
yline(0, 'r--', 'Potencia Nominal');