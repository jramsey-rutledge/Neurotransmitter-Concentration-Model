function dYdt = simplified_system(~, Y, ...
    delta_D, beta_D, gamma_G, gamma_S, ...
    alpha_D, alpha_S, theta_L, alpha_gg, delta_G, ...
    rho_gg, phi_GABA, rho_D, delta_L, ...
    eta_D, eta_glu, mu_ss, mu_GABA, delta_S)

    % Define variables
    D = Y(1); % Dopamine
    G = Y(2); % GABA
    L = Y(3); % Glutamate
    S = Y(4); % Serotonin

    % Synthesis Equations
    sigma_D = 0.1 / (1 + exp(4 * (D - 1)));  % Derived from Dopamine Model in Springer Textbook
    sigma_G =  0.1 / (1 + exp(5 * (G - 0.8))); 
    sigma_L = 0.1 / (1 + exp(3 * (L - 1)));
    sigma_S = 0.1 / (1 + exp(4 * (S - 1))); 

    % Dopamine Equation
    dDdt = sigma_D + D*tanh( beta_D * D - gamma_G * G  - gamma_S * S - delta_D * D);

    % GABA Equation
    dGdt = sigma_G + G*tanh(theta_L * L  -alpha_D * D - alpha_S * S - alpha_gg*G - delta_G * G);

    % Glutamate Equation
    dLdt = sigma_L + L*tanh( rho_gg * L   + rho_D * D - phi_GABA * G - delta_L * L);

    % Serotonin Equation
    dSdt = sigma_S + S*tanh(eta_D * D + eta_glu * L  - mu_GABA* G - mu_ss * S - delta_S * S);

    % Pack derivatives
    dYdt = [dDdt; dGdt; dLdt; dSdt];
end