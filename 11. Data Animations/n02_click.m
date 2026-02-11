% This is the exercise for '2. The Square Chases the Mouse'

%% CONSTANTS
SQUARE_SIZE = 20;
FIELD_SIZE = 100;
START_POSITION = [0 0];

%% Speed
velocity = 0.01*FIELD_SIZE;

%% Plot
figure(1), clf

% Start values
position = START_POSITION;

% Start plot
square_plot = plot([position(1), position(1)],...
    [position(2), position(2)],...
    'ks', 'MarkerFaceColor', 'b', "MarkerSize", SQUARE_SIZE);

hold on;

target_plot = plot([position(1), position(1)],...
    [position(2), position(2)],...
    'ko', 'MarkerFaceColor', 'r', "MarkerSize", SQUARE_SIZE*0.5);

set(gca, "XLim", [-FIELD_SIZE/2, FIELD_SIZE/2],...
    "YLim", [0 - FIELD_SIZE/2, FIELD_SIZE/2],...
    "XTick", [], "YTick", [])

title('Press Ctrl-C to exit')
axis square; hold on

% Animate
while true
    target_position = get(gca, "CurrentPoint");
    target_x = target_position(:, 1)';
    target_y = target_position(:, 2)';

    set(target_plot, "XData", target_x, "YData", target_y)

    square_x = get(square_plot, "XData");
    square_y = get(square_plot, "YData");

    distance = sqrt((target_x(1) - square_x(1))^2 + (target_y(1) - square_y(1))^2);

    v_x = velocity * (target_x(1) - square_x(1))/distance;
    v_y = velocity * (target_y(1) - square_y(1))/distance;

    if any(square_x + v_x <= FIELD_SIZE/2) && any(square_x + v_x >= -FIELD_SIZE/2)
        square_x = square_x + v_x;
    end
    if any(square_y + v_y <= FIELD_SIZE/2) && any(square_y + v_y >= -FIELD_SIZE/2)
        square_y = square_y + v_y;
    end

    set(square_plot, "XData", square_x, "YData", square_y)

    pause(0.01)
end