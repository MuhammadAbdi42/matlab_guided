% This is the exercise for '4. Smooth Sailing The Movie'

%% CONSTATNS
X_GRID_SIZE = 300;
Y_GRID_SIZE = 200;
FPS = 30; % Don't change
DURATION = 4;

PLOT_COUNT = 3;
VER_MULTI = 1;
DISTANCE_MULTI = 5;

SINE_WAVE_CYCLES = 4;
SINE_WAVE_COLOR_INTENSITY = 0.75;

SINE_WAVE_SPEED = 1;

%% Create surface
% Gaussian
[X, Y] = meshgrid(linspace(-1, 1, X_GRID_SIZE), linspace(-1, 1, Y_GRID_SIZE));
gaus_2d = exp( -(X.^2 + Y.^2) / .001);

% Random noise
a = rand(size(gaus_2d));
complex_data = (a + rand(size(gaus_2d))) .* exp(1i*rand(size(gaus_2d))*2*pi);

% Surface
landscape = real(ifft2(fftshift(gaus_2d).*complex_data));
landscape = landscape ./ max(landscape(:));
landscape = VER_MULTI * landscape;

%% Plot
figure(1), clf

shift_vector = DISTANCE_MULTI * linspace(0, 1, PLOT_COUNT);

for iPlot = 1:PLOT_COUNT
    eval(['surfh' num2str(iPlot) ' = surf(landscape + ' num2str(shift_vector(iPlot)) ');']);
    hold on
end

shading interp
colormap summer
set(gcf, "Color", [0 0 0])
axis off

%% Animate
% Set up movie
mov = VideoWriter('tumblingSea.avi');
open(mov)

% Animate
sine_wave_vector = 2*pi*(X/(max(X(:)) - min(X(:))))*SINE_WAVE_CYCLES;
phase_shift = (max(sine_wave_vector(:)) - min(sine_wave_vector(:))) / (FPS*DURATION);

surface_frames = floor(linspace(1,X_GRID_SIZE-1,FPS*DURATION));

for iFrame = 1:FPS*DURATION
    phase_offset = phase_shift * iFrame;
    color_data = sin(sine_wave_vector + SINE_WAVE_SPEED * phase_offset);

    landscape_cycle = [landscape(:, X_GRID_SIZE - surface_frames(iFrame) + 1:X_GRID_SIZE) ...
        landscape(:, 1:X_GRID_SIZE - surface_frames(iFrame))];

    for iPlot = 1:PLOT_COUNT
        landscape_temp = landscape_cycle + shift_vector(iPlot);
        color_temp = landscape_temp + SINE_WAVE_COLOR_INTENSITY * color_data;
        eval(['set(surfh' num2str(iPlot) ', "ZData", landscape_temp);']);
        eval(['set(surfh' num2str(iPlot) ', "CData", color_temp);']);
    end

    writeVideo(mov, getframe(gcf))
end

close(mov)
