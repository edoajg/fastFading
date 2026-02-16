%% Simulador de Fast Fading (Rayleigh) - SIN TOOLBOX
% Implementación manual del modelo de Suma de Sinusoides (Clarke/Jakes)
clear; clc; close all;

%% 1. Parámetros
fc = 2e9;            % Frecuencia portadora (2 GHz)
v_kmh = 120;         % Velocidad del móvil en km/h
c = 3e8;             % Velocidad de la luz
Fs = 10000;          % Frecuencia de muestreo (Hz)
T_duration = 1;      % Duración (s)
N_paths = 50;        % Número de caminos dispersores

%% 2. Cálculos
v_ms = v_kmh * (1000/3600);
fm = (v_ms * fc) / c;  % Frecuencia Doppler Máxima
t = 0:1/Fs:T_duration-1/Fs;

fprintf('Velocidad: %.2f km/h | Doppler Max: %.2f Hz\n', v_kmh, fm);

%% 3. Generación del Canal (Matemática pura, sin toolbox)
r_I = zeros(1, length(t));
r_Q = zeros(1, length(t));

% Generamos fases aleatorias (Semilla fija opcional para repetibilidad)
% rng(1); 
phi_n = 2*pi*rand(1, N_paths); 
psi_n = 2*pi*rand(1, N_paths); 
alpha_n = 2*pi*rand(1, N_paths); 

for n = 1:N_paths
    fn = fm * cos(alpha_n(n)); 
    r_I = r_I + cos(2*pi*fn*t + phi_n(n));
    r_Q = r_Q + sin(2*pi*fn*t + psi_n(n));
end

% Señal compleja y normalización
r_complex = (r_I + 1i*r_Q) / sqrt(N_paths);
r_power_dB = 20*log10(abs(r_complex));

%% 4. Visualización (Usando solo FFT estándar)
figure('Name', 'Fast Fading - Sin Toolbox', 'Color', 'w');

% --- Gráfica Tiempo ---
subplot(2,1,1);
plot(t, r_power_dB, 'b'); grid on;
title(['Envolvente (Time Domain) - v = ' num2str(v_kmh) ' km/h']);
ylabel('Potencia (dB)'); xlabel('Tiempo (s)');
ylim([-35 10]);

% --- Gráfica Frecuencia (Cálculo manual de PSD con FFT) ---
subplot(2,1,2);
L = length(r_complex);
N_fft = 2^nextpow2(L);
Y = fft(r_complex, N_fft);
f_axis = (-N_fft/2:N_fft/2-1)*(Fs/N_fft); % Eje de frecuencia
power_spectrum = abs(fftshift(Y)).^2 / L; % Potencia

plot(f_axis, 10*log10(power_spectrum), 'LineWidth', 1.5); grid on;
title('Espectro Doppler (Freq Domain)');
xlabel('Frecuencia (Hz)'); ylabel('Densidad (dB)');
xlim([-fm*1.5, fm*1.5]); 

% Líneas de referencia
y_lims = ylim;
line([fm fm], y_lims, 'Color', 'r', 'LineStyle', '--');
line([-fm -fm], y_lims, 'Color', 'r', 'LineStyle', '--');
legend('PSD Simulada', 'Límites Doppler (+/- fm)');