% This is the exercise for '3. The Magically Materializing Peaks'

%% CONSTANTS
POINTS = 50;
STEPS = 100;

%% Build peaks
[X, Y, Z] = peaks(POINTS);

%% Plot
surf_h = surf(X, Y, Z);
set(surf_h, "LineStyle", "none")

set(gca, "XLim", [-1 1] * max(abs(X(:))),...
    "YLim", [-1 1] * max(abs(Y(:))),...
    "ZLim", [-1 1] * max(abs(Z(:))))

axis square;
title_h = title("Title");

% Animate
step_vector = linspace(0 + 1/STEPS,1, STEPS);
for iStep = 1:STEPS
    selected_tiles = randsample(1:POINTS^2, ceil(POINTS^2 - (iStep/STEPS)*POINTS^2));

    z = Z;
    z(selected_tiles) = nan;
    set(surf_h, "CData", z);

    set(title_h, "String", [num2str(step_vector(iStep) * 100) '% complete.'])
    pause(5/STEPS)
end
