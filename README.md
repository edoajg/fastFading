# Fast Fading Channel Simulation

This repository contains an efficient implementation of a **Fast Fading** channel simulator. The project is designed to analyze the effects of relative motion between the transmitter and receiver in wireless communication systems, modeling phenomena such as the Doppler effect and multipath propagation.


## 📖 Description

The goal of this project is to simulate a time-varying Rayleigh/Rician fading channel. It is useful for students, researchers, and engineers who wish to understand or validate mobile channel models, evaluate the performance of modulation schemes (BER), or test equalization and diversity algorithms.

## ✨ Features

- **Rayleigh Channel Generation:** Simulation based on the sum-of-sinusoids method (Jakes Model) or Gaussian noise filtering.
- **Doppler Effect:** Flexible configuration of the maximum Doppler frequency ($f_d$) to simulate different user speeds.
- **Visualization:** Scripts to plot the fading envelope over time and its Power Spectral Density (PSD).
- **Channel Statistics:** Calculation of Level Crossing Rate (LCR) and Average Fade Duration (AFD).

## 🧠 Theoretical Background

Fast fading occurs when the channel impulse response changes rapidly within the duration of a symbol. This is typically caused by the movement of the receiver and/or reflectors in the environment, inducing a Doppler shift.

The channel autocorrelation in the Jakes model is given by:

$$R(\tau) = J_0(2\pi f_d \tau)$$

Where $J_0$ is the Bessel function of the first kind and zeroth order.

## 🚀 Installation

To run this project, you will need Matlab installed. rayleigh.m do not require Communications Toolbox installed.
