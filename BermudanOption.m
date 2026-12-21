function bermudanPrice = BermudanOption(S0, K, r, T, sigma, N, div, exerciseTimes, flag)
% Simplified Bermudan Option Pricing using CRR Binomial Tree
% S0: Initial stock price
% K: Strike price
% r: Risk-free rate 
% T: Time to maturity 
% sigma: Volatility
% N: Number of time steps in the tree
% div: Dividend yield
% exerciseTimes: Array of exercise times (in years from today)
% flag: 1 for'call' -1 for 'put'

dt = T/N;                     % Time per step
u = exp(sigma * sqrt(dt));      % Up movement factor
d = 1 / u;             % Down movement factor 
q = (exp((r - div)*dt) - d) / (u - d); %probability
forwardleaves = zeros(N + 1, 1);    % +1 because we start counting from 0

% create the leaves
for i = 0:N
    forwardleaves(i+1) = S0 * (u^i) * (d^(N - i));
end

% create a tree to stack the payoff
forwardtree = zeros(size(forwardleaves));

% Calculate final payoff
for i = 1:N+1
    
    forwardtree(i) = max(0, flag*(forwardleaves(i) - K));  % Payoff
    
end


for i = N-1:-1:0   
    currentt = i*dt; %increasing the time
    
    % Create new option values for this step
    forwardnewtree = zeros(i+1,1);
    
    % Calculate stock prices for this step
    St = S0 * (u.^(0:i))' .* (d.^(i:-1:0))';
    
    for i = 1:i+1
        % Value of holding the option
        holdingvalue = exp(-r * dt) * (q * forwardtree(i+1) + (1-q) * forwardtree(i));
        
        if any(abs(currentt - exerciseTimes) < 1e-6)  % check if it is a excercise step
                payoff = max(0, flag*(St(i) - K));

            
            % Choose between payoff and holding
            forwardnewtree(i) = max(payoff, holdingvalue);
        else
            % not a exercise step
            forwardnewtree(i) = holdingvalue;
        end
    end
    
    % Update the option tree for next iteration
    forwardtree = forwardnewtree;
end
bermudanPrice = forwardtree(1);
end