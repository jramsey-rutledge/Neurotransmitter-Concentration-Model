function simplfied_interaction_model()
    % === Parameters ===
    % Dopamine dynamics
    beta_D  = 0.3;        % Self-excitation (Both Interaction)
    gamma_G = 0.1;        % Inhibition from GABA to DA
    gamma_S = 0.1;        % Inhibition from Serotonin
    delta_D   = 0.04;     % Dopamine Decay Rate
    
    % GABA dynamics
    theta_L  = 0.2;     % Excitation from glutamate
    alpha_D = 0.1;      % Inhibition from Dopamine
    alpha_S  = 0.1;     % Inhibition from Serotonin
    alpha_gg = 0.1;     % Self-inhibition
    delta_G = 0.01;     % Decay Rate for GABA
    
    % Glutamate dynamics 
    rho_gg   = 0.1;     % Self-excitation
    rho_D    = 0.2;     % Excitation by Dopamine
    phi_GABA = 0.2;     % Inhibition by GABA
    delta_L  = 0.01;    % Decay Rate for Glutamate
    
    % Serotonin dynamics
    eta_D    = 0.3;     % Excitation from dopamine
    eta_glu  = 0.3;     % Excitation from glutamate
    mu_GABA  = 0.1;     % Inhibition from GABA
    mu_ss    = 0.3;     % Self-Inhibition
    delta_S  = 0.01;    % Decay Rate for Serotonin


    % Initial conditions: [x, G, L, S]
    %Y0 = [0.0001; 0.25; 2; 1];
    Y0 = [0.5; 0.5; 0.5; 0.5];

    % Time span
    tspan = [0 1000];

    % Solve ODEs
    [t, Y] = ode15s(@(t, Y) simplified_system(t, Y, ...
    delta_D, beta_D, gamma_G, gamma_S, ...
    alpha_D, alpha_S, theta_L, alpha_gg, delta_G, ...
    rho_gg, phi_GABA, rho_D, delta_L, ...
    eta_D, eta_glu, mu_ss, mu_GABA, delta_S), tspan, Y0);

    % Plotting
    figure;
    hold on;
    plot(t, Y(:,1), 'k', 'DisplayName', 'Dopamine (x)');
    plot(t, Y(:,2), 'b', 'DisplayName', 'GABA (G)');
    plot(t, Y(:,3), 'r', 'DisplayName', 'Glutamate (L)');
    plot(t, Y(:,4), 'y', 'DisplayName', 'Serotonin (S)');
    xlabel('Time');
    ylabel('Concentration / Activity');
    title('Simplified Interaction Model');
    legend show;
    grid on;
    hold off;
    
    %%

v = VideoWriter('neuro_animation.mp4', 'MPEG-4');
v.FrameRate = 30;  
open(v);

% Animation setup
figure;
hold on;

% Create animated lines for each variable
line_D = animatedline('Color', 'k', 'DisplayName', 'Dopamine (x)');
line_G = animatedline('Color', 'b', 'DisplayName', 'GABA (G)');
line_L = animatedline('Color', 'r', 'DisplayName', 'Glutamate (L)');
line_S = animatedline('Color', 'y', 'DisplayName', 'Serotonin (S)');

xlabel('Time');
ylabel('Concentration / Activity');
title('Simplified Interaction Model (Animated)');
legend;
grid on;

% Set axis limits (optional — adjust based on your data)
xlim([1 200]);
ylim([0 15]);

% Draw each frame
for k = 1:length(t)
    pause(0.01);  % slows it down enough to watch
    addpoints(line_D, t(k), Y(k,1));
    addpoints(line_G, t(k), Y(k,2));
    addpoints(line_L, t(k), Y(k,3));
    addpoints(line_S, t(k), Y(k,4));
    drawnow;
    % Capture frame
    frame = getframe(gcf);
    writeVideo(v, frame);
end

hold off;
close(v);