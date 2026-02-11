% This is the exercise for '1. Random Floating Ball'

%% CONSTANTS
BALL_RADIUS = 30;
FIELD_SIZE = 100;
START_POSITION = [0 0];
R = [0 1 0]; G = [1 0 0];

%% Speed
velocity = 0.1*FIELD_SIZE;
degree = rand()*2*pi;

v_x = velocity*cos(degree);
v_y = velocity*sin(degree);

%% Plot
figure(1), clc

% Start values
position = START_POSITION;

distance_ratio = sqrt(position(1)^2+position(2)^2)/(sqrt(2)*(FIELD_SIZE/2));
color = R * (1 - distance_ratio) + G * (distance_ratio);

% Start plot
ball_plot = plot([position(1), position(1)],...
    [position(2), position(2)],...
    'ko', 'MarkerFaceColor', color, "MarkerSize", BALL_RADIUS);
set(gca, "XLim", [-FIELD_SIZE/2, FIELD_SIZE/2],...
    "YLim", [0 - FIELD_SIZE/2, FIELD_SIZE/2],...
    "XTick", [], "YTick", [])
title('Press Ctrl-C to exit')
axis square; hold on

% Animate
while true
    if position(1) + v_x >= FIELD_SIZE/2
        v_x = - v_x;
        position(1) = FIELD_SIZE/2;
    elseif position(1) + v_x <= - FIELD_SIZE/2
        v_x = - v_x;
        position(1) = - FIELD_SIZE/2;
    else
        position(1) = position(1) + v_x;
    end

    if position(2) + v_y >= FIELD_SIZE/2
        v_y = - v_y;
        position(2) = FIELD_SIZE/2;
    elseif position(2) + v_y <= - FIELD_SIZE/2
        v_y = - v_y;
        position(2) = - FIELD_SIZE/2;
    else
        position(2) = position(2) + v_y;
    end

    distance_ratio = sqrt(position(1)^2+position(2)^2)/(sqrt(2)*(FIELD_SIZE/2));
    color = R * (1 - distance_ratio) + G * (distance_ratio);

    plot([position(1), position(1)], [position(2), position(2)], 'o', "Color", color, "MarkerSize", BALL_RADIUS*1.5);

    set(ball_plot, "XData", [position(1), position(1)], "YData", [position(2), position(2)], "MarkerFaceColor", color)
    drawnow;
    pause(0.01)
end