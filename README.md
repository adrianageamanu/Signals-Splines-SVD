# Signal Processing & Data Modeling

This project explores **signal processing**, **numerical interpolation** and **linear algebra** techniques with practical MATLAB/Octave implementations.

---

## Numerical Music

Analyzed and manipulated audio signals using spectrograms and basic signal processing techniques.

- Converted stereo audio to mono for simplified processing.
- Visualized signals using **spectrograms** to study frequency distributions.
- Implemented an **oscillator** to generate test signals.
- Computed the **FFT** of signals to analyze frequency content.
- Applied a **high-pass filter** to highlight specific frequency ranges.
- Added **reverb effects** to simulate temporal sound reflections.
- Compared the frequency distribution of **Plain Loop** and **Plain Sound**.  
- Observed that **Plain Loop** exhibits chaotic, noisy spectral patterns, while **Plain Sound** is clearer and more concentrated in low frequencies.

---

## Robotzii

Implemented mathematical interpolation methods to compute smooth trajectories through given points.

- Parsed input data for interpolation tasks.  
- Computed trajectories using **Natural Cubic Splines**.  
- Evaluated splines at desired points for smooth interpolation.  
- Implemented **Vandermonde interpolation** for comparison.  
- Highlighted differences in smoothness and accuracy between spline and polynomial interpolation.

---

## Recommendations

Built a simple recommendation engine using linear algebra techniques.

- Processed user-item data and filtered entries with insufficient information.
- Applied **cosine similarity** to measure closeness between items.
- Used **SVD** for dimensionality reduction and computational efficiency.
- Generated top recommendations for given items, demonstrating matrix factorization in practice.
