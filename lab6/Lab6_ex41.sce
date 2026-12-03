// ============================================================================
// LAB 6 - EXERCISE 4.1: Full-wave rectified sinusoid
// File: Lab6_ex41.sce
// Student: Nguyen Trieu Vi (MSSV: 2313940)
// Subject: DSP2627 - Digital Signal Processing
// ============================================================================

clc; clear;

// Guard for non-GUI mode (Scilab CLI)
has_gui = (getscilabmode() == "STD");
if ~has_gui then
    disp("Running in non-GUI mode. Numerical results will be displayed.");
else
    if exists('xdel') then
        if ~isempty(winsid()) then xdel(winsid()); end
    end
end

// ----------------------------------------------------------------------------
// PARAMETERS
// ----------------------------------------------------------------------------
A = 1;              // Amplitude
T0 = %pi;           // Period of full-wave rectified signal (half of original)
w0 = %pi/T0;        // Angular freq of the underlying sine = 1 rad/s (|sin| then has period T0)
F0 = 1/T0;          // Fundamental frequency in Hz

// Time domain vector
t = -4*T0 : 0.001 : 4*T0;

// Full-wave rectified sinusoid: x_a(t) = A*|sin(w0*t)|
x_a = A * abs(sin(w0 * t));

// ----------------------------------------------------------------------------
// PART (a): Spectrum X_a(F) - Fourier Series coefficients
// ----------------------------------------------------------------------------
// Fourier series of |sin(w0*t)|:
// x(t) = 2A/pi - (4A/pi) * sum_{k=1..inf} cos(2*k*w0*t)/(4*k^2 - 1)

num_harmonics = 30;
c_k = zeros(1, 2*num_harmonics + 1);
f_k = zeros(1, 2*num_harmonics + 1);

// DC component k=0
c_k(1) = 2*A/%pi;
f_k(1) = 0;

// Harmonics k = 1..num_harmonics (positive and negative frequencies)
for k = 1:num_harmonics
    ck = -2*A/(%pi*(4*k^2 - 1));
    fk = k * F0;
    
    // Positive frequency
    idx_pos = num_harmonics + 1 + k;
    c_k(idx_pos) = ck;
    f_k(idx_pos) = fk;
    
    // Negative frequency
    idx_neg = num_harmonics + 1 - k;
    c_k(idx_neg) = ck;
    f_k(idx_neg) = -fk;
end

if has_gui then
    figure(1);
    clf();
    
    // Plot time domain signal
    subplot(2,2,1);
    plot(t, x_a, 'b', "thickness", 2);
    title("Ex 4.1: x_a(t) = A|sin(w0 t)| (Full-wave rectified)");
    xlabel("t (s)"); ylabel("Amplitude"); xgrid();
    
    // Plot spectrum (line spectrum)
    subplot(2,2,2);
    stem(f_k, abs(c_k), 'r');
    title("Ex 4.1(a): Line Spectrum |c_k|");
    xlabel("Frequency F (Hz)"); ylabel("|c_k|"); xgrid();
    
    // Plot phase spectrum
    subplot(2,2,3);
    phase = zeros(size(c_k));
    for i = 1:length(c_k)
        if c_k(i) < 0
            phase(i) = %pi;
        else
            phase(i) = 0;
        end
    end
    stem(f_k, phase, 'g');
    title("Ex 4.1(a): Phase Spectrum angle c_k");
    xlabel("Frequency F (Hz)"); ylabel("Phase (rad)"); xgrid();
end

// ----------------------------------------------------------------------------
// PART (b): Power of the signal
// ----------------------------------------------------------------------------
P_time = mean(x_a.^2);           // Average power in time domain
P_theory = A^2 / 2;              // Theoretical value

disp("========================================");
disp("EXERCISE 4.1 RESULTS");
disp("========================================");
disp("Part (b) - Power of signal:");
disp("  P_time (from simulation) = " + string(P_time));
disp("  P_theory (A^2/2)         = " + string(P_theory));
disp("  Error                    = " + string(abs(P_time - P_theory)));

// ----------------------------------------------------------------------------
// PART (c): Power Spectral Density (PSD)
// ----------------------------------------------------------------------------
PSD = c_k.^2;  // Power at each frequency line

if has_gui then
    subplot(2,2,4);
    stem(f_k, PSD, 'm');
    title("Ex 4.1(c): Power Spectral Density");
    xlabel("Frequency F (Hz)"); ylabel("S_x(F)"); xgrid();
end

// ----------------------------------------------------------------------------
// PART (d): Parseval's relation check
// ----------------------------------------------------------------------------
P_freq = sum(PSD);  // Sum of power in frequency domain

disp("");
disp('Part (d) - Parseval''s relation:');
disp("  P_time (time domain) = " + string(P_time));
disp("  P_freq (freq domain) = " + string(P_freq));
disp("  Difference           = " + string(abs(P_time - P_freq)));

if abs(P_time - P_freq) < 0.01 then
    disp("  => PARSEVAL''S RELATION: VERIFIED (SUCCESS)");
else
    disp("  => PARSEVAL''S RELATION: NOT VERIFIED (Check harmonics count)");
end

disp("========================================");

// ----------------------------------------------------------------------------
// Export figure (only in GUI mode)
// ----------------------------------------------------------------------------
if has_gui then
    try
        xs2png(gcf(), "fig_ex41.png");
        disp("Figure saved: fig_ex41.png");
    catch
        disp("Could not save figure (non-GUI mode)");
    end
end

disp("Exercise 4.1 completed!");
