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


%% Plotting Concentrations
    figure;
    subplot(2,3,1)
    plot(Y(:,1), Y(:,2))
    xlabel('Dopamine Concentration');
    ylabel('GABA Concentration');

    subplot(2,3,2)
    plot(Y(:,1), Y(:,3))
    xlabel('Dopamine Concentration');
    ylabel('Glutamate Concentration');

    subplot(2,3,3)
    plot(Y(:,1), Y(:,4))
    xlabel('Dopamine Concentration');
    ylabel('Serotonin Concentration');

    subplot(2,3,4)
    plot(Y(:,2), Y(:,3))
    xlabel('GABA Concentration');
    ylabel('Glutamate Concentration');

    subplot(2,3,5)
    plot(Y(:,2), Y(:,4))
    xlabel('GABA Concentration');
    ylabel('Serotonin Concentration');

    subplot(2,3,6)
    plot(Y(:,3), Y(:,4))
    xlabel('Glutamate Concentration');
    ylabel('Serotonin Concentration');

    hold off;



end


