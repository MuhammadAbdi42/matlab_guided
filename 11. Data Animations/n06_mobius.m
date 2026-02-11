% This is the exercise for '6. Möbius Transformation'

%% CONSTANTS
A_RANGE = [-40 40];
A_POINTS = 1000;
B_RANGE = [-40 40];
B_POINTS = 1000;

T_RANGE = [0.2 2];
FPS = 30; % Don't change

%% Function
mobius_func = @(t, z) ((t - 1) + (1 + t).*z)./((1 + t) - (t - 1).*z);

%% Initialize vectors
[X, Y] = meshgrid(linspace(A_RANGE(1), A_RANGE(2), A_POINTS), linspace(B_RANGE(1), B_RANGE(2), B_POINTS));
Z = X + Y.*1i;

time_vector = linspace(T_RANGE(1), T_RANGE(2), round(FPS * (T_RANGE(2) - T_RANGE(1))));

%% Plot
figure(1), clf
ploth = imagesc(real(mobius_func(time_vector(40), Z)));
