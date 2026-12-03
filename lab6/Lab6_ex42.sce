// ============================================================================
// LAB 6 - EXERCISE 4.2: Magnitude and Phase Spectra
// File: Lab6_ex42.sce
// Student: Nguyen Trieu Vi (MSSV: 2313940)
// Subject: DSP2627 - Digital Signal Processing
// ============================================================================

clc; clear;

// Guard for non-GUI mode (Scilab CLI)
has_gui = (getscilabmode() == "STD");
if ~has_gui then
    disp("Running in non-GUI mode. Numerical results will be displayed.");
end

if has_gui then
    if ~isempty(winsid()) then xdel(winsid()); end
end

// ----------------------------------------------------------------------------
// PARAMETERS
// ----------------------------------------------------------------------------
A = 1;              // Amplitude
a = 1;              // Decay constant (a > 0)

// Frequency domain vector
w = -50 : 0.1 : 50;  // Angular frequency rad/s

// ----------------------------------------------------------------------------
// PART (a): x_a(t) = A*exp(-a*t) * u(t), t >= 0; 0, t < 0
// Fourier Transform: X(jw) = A / (a + j*w)
// ----------------------------------------------------------------------------
X_a = A ./ (a + %i * w);
mag_a = abs(X_a);
phase_a = atan(imag(X_a), real(X_a));

disp("========================================");
disp("EXERCISE 4.2 PART (a)");
disp("  x_a(t) = A*exp(-a*t)*u(t), t >= 0");
disp("========================================");
disp("Fourier Transform: X(jw) = A / (a + j*w)");
disp("Magnitude:  |X(jw)| = A / sqrt(a^2 + w^2)");
disp("Phase:    angle X(jw) = -atan(w/a)");
disp("");

// ----------------------------------------------------------------------------
// PART (b): x_a(t) = A*exp(-a*|t|), all t
// Fourier Transform: X(jw) = 2*a*A / (a^2 + w^2)
// ----------------------------------------------------------------------------
X_b = 2*a*A ./ (a^2 + w.^2);
mag_b = abs(X_b);
phase_b = zeros(size(w));  // Phase = 0 because X(jw) is real and positive

disp("========================================");
disp("EXERCISE 4.2 PART (b)");
disp("  x_a(t) = A*exp(-a*|t|)");
disp("========================================");
disp("Fourier Transform: X(jw) = 2*a*A / (a^2 + w^2)");
disp("Magnitude:  |X(jw)| = 2*a*A / (a^2 + w^2)");
disp("Phase:    angle X(jw) = 0 (real and positive)");
disp("");

// ----------------------------------------------------------------------------
// NUMERICAL VERIFICATION SAMPLES
// ----------------------------------------------------------------------------
disp("=== SAMPLE VALUES ===");

// Part (a) at w = 0
w_test = 0;
Xa_0 = A / (a + %i*w_test);
disp("Part (a) at w=0:  |X| = " + string(abs(Xa_0)) + ", phase = " + string(atan(imag(Xa_0), real(Xa_0))));

// Part (a) at w = a
w_test = a;
Xa_a = A / (a + %i*w_test);
disp("Part (a) at w=a:  |X| = " + string(abs(Xa_a)) + ", phase = " + string(atan(imag(Xa_a), real(Xa_a))));

// Part (b) at w = 0
Xb_0 = 2*a*A / (a^2 + 0);
disp("Part (b) at w=0:  |X| = " + string(abs(Xb_0)) + ", phase = " + string(0));

// Part (b) at w = a
Xb_a = 2*a*A / (a^2 + a^2);
disp("Part (b) at w=a:  |X| = " + string(abs(Xb_a)) + ", phase = " + string(0));

// ----------------------------------------------------------------------------
// PLOT FIGURES
// ----------------------------------------------------------------------------
if has_gui then
    figure(2);
    clf();

    // Part (a) - Magnitude
    subplot(2,2,1);
    plot(w, mag_a, 'b', "thickness", 2);
    title("Ex 4.2(a): |X(jw)| = A/sqrt(a^2+w^2)");
    xlabel("w (rad/s)"); ylabel("|X(jw)|"); xgrid();

    // Part (a) - Phase
    subplot(2,2,2);
    plot(w, phase_a, 'r', "thickness", 2);
    title("Ex 4.2(a): Phase angle X(jw) = -atan(w/a)");
    xlabel("w (rad/s)"); ylabel("Phase (rad)"); xgrid();

    // Part (b) - Magnitude
    subplot(2,2,3);
    plot(w, mag_b, 'g', "thickness", 2);
    title("Ex 4.2(b): |X(jw)| = 2aA/(a^2+w^2)");
    xlabel("w (rad/s)"); ylabel("|X(jw)|"); xgrid();

    // Part (b) - Phase
    subplot(2,2,4);
    plot(w, phase_b, 'm', "thickness", 2);
    title("Ex 4.2(b): Phase angle X(jw) = 0");
    xlabel("w (rad/s)"); ylabel("Phase (rad)"); xgrid();

    try
        xs2png(gcf(), "fig_ex42.png");
        disp("Figure saved: fig_ex42.png");
    catch
        disp("Could not save figure");
    end
end

disp("Exercise 4.2 completed!");
