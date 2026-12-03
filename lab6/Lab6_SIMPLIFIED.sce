// ============================================================================
// LAB 6 - SIMPLIFIED SOLUTION FOR ALL 5 EXERCISES
// File: Lab6_SIMPLIFIED.sce
// Student: Nguyen Trieu Vi (MSSV: 2313940)
// Subject: DSP2627 - Digital Signal Processing
// ============================================================================

clc; clear;
if getscilabmode() == "STD" then
    if ~isempty(winsid()) then xdel(winsid()); end
end

disp("================================================================");
disp("LAB 6 - ALL 5 EXERCISES SOLUTION");
disp("================================================================");

// ========================= EXERCISE 1 ================================
disp("");
disp("=== EXERCISE 1: ANALOG SIGNAL FOURIER TRANSFORMS ===");
disp("1.1) x1(t) = 1 - |t|/tau, |t| <= tau");
disp("    X1(w) = tau * sinc^2(wtau/(2pi))");
disp("");
disp("1.2) x2(t) = exp(jw0 t)");
disp("    X2(w) = 2pi * delta(w - w0)");

// ========================= EXERCISE 2 ================================
disp("");
disp("=== EXERCISE 2: DISCRETE SIGNAL FOURIER TRANSFORMS ===");
disp("2.1) x1(n) = u(n) - u(n-6)");
disp("    X1(e^{jw}) = e^{-j5w/2} * sin(3w)/sin(w/2)");
disp("");
disp("2.2) x2(n) = 2^n u(-n)");
disp("    X2(e^{jw}) = 1/(1 - 0.5e^{jw})   (exists: 2^n decays for n<0)");
disp("");
disp("2.3) x3(n) = (1/4)^n u(n+4)");
disp("    X3(e^{jw}) = 256 * e^{j4w} / (1 - 0.25e^{-jw})");
disp("");
disp("2.4) x4(n) = 2 - n/2, |n| <= 4");
disp("    X4(e^{jw}) = 2 + 4*sum(cos(n w)) + j*sum(n sin(n w)), n=1..4");
disp("");
disp("2.5) x5(n) = |a|^n sin(w0 n), a=0.7, w0=2");
disp("    X5(e^{jw}) = (0.7*sin2)/(1 - 1.4*cos2*e^{-jw} + 0.49*e^{-j2w})");

// ========================= EXERCISE 3 ================================
disp("");
disp("=== EXERCISE 3: SCILAB PLOTS ===");
disp("3.1) x1(n) = 0.1^n u(n)");
disp("    X1(e^{jw}) = 1/(1 - 0.1e^{-jw})");
disp("");
disp("3.2) x2(n) = delta(n)+delta(n-1)+delta(n-2)+delta(n-3)");
disp("    X2(e^{jw}) = 1 + e^{-jw} + e^{-j2w} + e^{-j3w}");

// ========================= EXERCISE 4 ================================
disp("");
disp("=== EXERCISE 4: LTI SYSTEM ===");
disp("System: y(n) + 0.1y(n-1) + 0.2y(n-2) = x(n)");
disp("H(z) = 1 / (1 + 0.1z^{-1} + 0.2z^{-2})");
disp("H(e^{jw}) = 1/(1 + 0.1e^{-jw} + 0.2e^{-j2w})");
roots_den = roots([1, 0.1, 0.2]);
disp("Poles at z = " + strcat(string(roots_den.'), ",  "));

// ========================= EXERCISE 5 ================================
disp("");
disp("=== EXERCISE 5: CONVOLUTION VIA FT ===");
disp("h(n) = delta(n) + delta(n-1)");
disp("x(n) = 0.5^n u(n)");
disp("y(n) = delta(n) + (0.5^n + 0.5^{n-1}) u(n-1)");
disp("X(e^{jw}) = 1/(1 - 0.5e^{-jw})");
disp("H(e^{jw}) = 1 + e^{-jw}");
disp("Y(e^{jw}) = (1 + e^{-jw})/(1 - 0.5e^{-jw})");

// ========================= PLOTS =====================================
disp("");
disp("=== GENERATING PLOTS... ===");

// Create simple plots for each exercise
w = -%pi:0.01:%pi;

// Exercise 3 plots
figure(1);
clf();
// 3.1
X31 = 1 ./ (1 - 0.1*exp(-%i*w));
subplot(2,2,1);
plot(w, abs(X31), 'b', "thickness", 2);
title("Ex 3.1: |X1(e^{jw})| = 1/|1-0.1e^{-jw}|");
xlabel("w (rad)"); ylabel("Magnitude"); xgrid();

subplot(2,2,2);
plot(w, atan(imag(X31), real(X31)), 'r', "thickness", 2);
title("Ex 3.1: Phase angle X1(e^{jw})");
xlabel("w (rad)"); ylabel("Phase (rad)"); xgrid();

// 3.2
X32 = 1 + exp(-%i*w) + exp(-%i*2*w) + exp(-%i*3*w);
subplot(2,2,3);
plot(w, abs(X32), 'g', "thickness", 2);
title("Ex 3.2: |X2(e^{jw})|");
xlabel("w (rad)"); ylabel("Magnitude"); xgrid();

subplot(2,2,4);
plot(w, atan(imag(X32), real(X32)), 'm', "thickness", 2);
title("Ex 3.2: Phase angle X2(e^{jw})");
xlabel("w (rad)"); ylabel("Phase (rad)"); xgrid();

// Exercise 4 plot
figure(2);
clf();
H = 1 ./ (1 + 0.1*exp(-%i*w) + 0.2*exp(-%i*2*w));
subplot(1,2,1);
plot(w, abs(H), 'b', "thickness", 2);
title("Ex 4: |H(e^{jw})|");
xlabel("w (rad)"); ylabel("|H(e^{jw})|"); xgrid();

subplot(1,2,2);
plot(w, atan(imag(H), real(H)), 'r', "thickness", 2);
title("Ex 4: Phase angle H(e^{jw})");
xlabel("w (rad)"); ylabel("Phase (rad)"); xgrid();

// Exercise 5 plot
figure(3);
clf();
X5 = 1 ./ (1 - 0.5*exp(-%i*w));
H5 = 1 + exp(-%i*w);
Y5 = X5 .* H5;

subplot(2,2,1);
plot(w, abs(X5), 'b', w, abs(H5), 'r', w, abs(Y5), 'g', "thickness", 2);
title("Ex 5: Magnitude Spectra");
xlabel("w (rad)"); ylabel("Magnitude");
legend(["|X|", "|H|", "|Y|"]); xgrid();

subplot(2,2,2);
plot(w, atan(imag(X5), real(X5)), 'b', ...
     w, atan(imag(H5), real(H5)), 'r', ...
     w, atan(imag(Y5), real(Y5)), 'g', "thickness", 2);
title("Ex 5: Phase Spectra");
xlabel("w (rad)"); ylabel("Phase (rad)");
legend(["angle X", "angle H", "angle Y"]); xgrid();

// Time domain signals for Ex 5
n = 0:10;
h = zeros(1,11); h(1)=1; h(2)=1;
x = (0.5).^n;
y = zeros(1,11);
for k = 0:10
    y(k+1) = (0.5)^k;
    if k >= 1
        y(k+1) = y(k+1) + (0.5)^(k-1);
    end
end

subplot(2,2,3);
stem(n, h, 'b');
title("Ex 5: h(n) = delta(n)+delta(n-1)");
xlabel("n"); ylabel("h(n)"); xgrid();

subplot(2,2,4);
stem(n, x, 'r');
title("Ex 5: x(n) = 0.5^n u(n)");
xlabel("n"); ylabel("x(n)"); xgrid();

disp("================================================================");
disp("3 figures generated:");
disp("  Figure 1: Exercise 3 (Amplitude & Phase spectra)");
disp("  Figure 2: Exercise 4 (System frequency response)");
disp("  Figure 3: Exercise 5 (Convolution & spectra)");
disp("================================================================");
disp("All exercises completed!");