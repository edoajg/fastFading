%% Gráficas Avanzadas para Presentación: BER y Diversidad
clear; clc; close all;

%% --- GRÁFICA 1: BER vs SNR (Comparativa Teórica) ---
% Rango de relación Señal a Ruido (Eb/No) en dB
EbNo_dB = 0:2:30; 
EbNo_lin = 10.^(EbNo_dB/10);

% 1. Teoría para AWGN (Ruido Blanco solamente)
% Para BPSK/QPSK
ber_awgn = 0.5 * erfc(sqrt(EbNo_lin));

% 2. Teoría para Rayleigh Fading (Un solo camino)
% Fórmula clásica: 0.5 * (1 - sqrt(SNR / (1 + SNR)))
ber_rayleigh = 0.5 * (1 - sqrt(EbNo_lin ./ (1 + EbNo_lin)));

% Visualización
figure('Position', [100, 100, 800, 500], 'Name', 'Curvas BER');
semilogy(EbNo_dB, ber_awgn, 'k--', 'LineWidth', 2); hold on;
semilogy(EbNo_dB, ber_rayleigh, 'r-o', 'LineWidth', 2);
grid on;

title('Impacto del Fast Fading en la Tasa de Error (BER)');
xlabel('Eb/No (dB) - Relación Señal a Ruido');
ylabel('Bit Error Rate (BER)');
legend('Canal AWGN (Ideal)', 'Canal Rayleigh (Fading)', 'Location', 'SouthWest');
ylim([1e-5 1]);

% Anotación educativa
text(10, 1e-4, '\leftarrow En AWGN, los errores caen rápido', 'FontSize', 10);
text(20, 1e-2, '\leftarrow En Fading, los errores persisten', 'FontSize', 10, 'Color', 'r');


%% --- GRÁFICA 2: Ganancia por Diversidad (Selection Combining) ---
% Simulación en el tiempo
Fs = 1000; T = 2; t = 0:1/Fs:T-1/Fs;
fd = 40; % Doppler

% Generar dos canales independientes (Antena 1 y Antena 2)
% Usamos Jakes manual rápido para no depender de objetos
h1 = (randn(size(t)) + 1i*randn(size(t))) + ...
     0.5*(randn(size(t)) + 1i*randn(size(t))).*exp(1i*2*pi*fd*t); 
h1 = h1 / mean(abs(h1)); % Normalizar

h2 = (randn(size(t)) + 1i*randn(size(t))) + ...
     0.5*(randn(size(t)) + 1i*randn(size(t))).*exp(1i*2*pi*fd*t + pi/2); % Fase distinta
h2 = h2 / mean(abs(h2)); % Normalizar

% Selection Combining: Elegir el máximo instante a instante
h_combined = max(abs(h1), abs(h2));

% Visualización
figure('Position', [150, 150, 1000, 500], 'Name', 'Diversidad de Antenas');

% Graficar señales tenues
plot(t, 20*log10(abs(h1)), 'Color', [0.7 0.7 1], 'LineWidth', 1); hold on; % Azul claro
plot(t, 20*log10(abs(h2)), 'Color', [1 0.7 0.7], 'LineWidth', 1);       % Rojo claro

% Graficar la combinada
plot(t, 20*log10(h_combined), 'k', 'LineWidth', 2); % Negro fuerte

yline(-20, 'r--', 'Umbral de Corte');
title('Mitigación de Fading usando 2 Antenas (Selection Combining)');
xlabel('Tiempo (s)'); ylabel('Potencia (dB)');
legend('Antena 1', 'Antena 2', 'Señal Combinada (Mejor de las dos)');
ylim([-30 10]); grid on;