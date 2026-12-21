function [M,stdEstim]=PlotErrorMC(F0,K,B,T,sigma)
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
    OptionPrice = max(0, F0.*exp(-(sigma.^2).*T./2 - sigma.*sqrt(T).*g) - K);
    stdEstim(i) = std(B*OptionPrice)/sqrt(M(i));
end
%% Plot 
spread=ones(1,length(M))*10^(-4);
figure()
loglog(M,stdEstim,'r','LineWidth',2)
hold on
loglog(M,1./sqrt(M),'b--','LineWidth',2)
loglog(M,spread,'g','LineWidth',2)
title('MC Error')
xlabel('M')
ylabel('Error')
legend('MC Error','1/sqrt(M)','bidask')
grid on 
hold off