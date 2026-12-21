function [M,stdEstim]=AntitheticMC(F0,K,B,T,sigma)

% The function computes the error for CRR Method as difference in absolute value
% of the computed value and the exact value, then plots
%
%INPUT
% F0:    forward price
% B:     discount factor
% K:     strike
% T:     time-to-maturity
% sigma: volatility
m=1:20;
M=2.^m;
stdEstim=zeros(1,20);
% set the seed for replication matter
rng(0,'twister')

for i=1:20
    g = randn(1,M(i));
    %calculate the option price with the Mc formula
    OptionPrice = max(0, F0.*exp(-(sigma.^2).*T./2 - sigma.*sqrt(T).*g) - K);
    OptionPrice2 = max(0, F0.*exp(-(sigma.^2).*T./2 + sigma.*sqrt(T).*g) - K);
    %calculate the average of the options prices
    avg=(OptionPrice+OptionPrice2)./2;
    %calculate the Estimator
    stdEstim(i) = std(B.*avg)/sqrt(M(i));
end
