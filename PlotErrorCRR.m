function [M,ErrorCRR]=PlotErrorCRR(F0,K,B,T,sigma)
%  omputes the error for CRR Method as difference in absolute value
% of the computed value and the exact value, then plots
%
% F0:    forward price
% B:     discount factor
% K:     strike
% T:     time-to-maturity
% sigma: volatility
pricexact= EuropeanOptionClosed(F0,K,B,T,sigma,flag);


m=1:10;
M=2.^m;
ErrorCRR=zeros(1,10);

for i=1:10
    OptionPrice = EuropeanOptionCRR(F0,K,B,T,sigma,M(i),flag);
    ErrorCRR(i)=abs(pricexact-OptionPrice);
end
%% Plot 
spread=ones(1,length(M))*10^(-4);
figure()
loglog(M, ErrorCRR,'r','LineWidth',2)
hold on
loglog(M,1./M,'b--','LineWidth',2)
loglog(M,spread,'g','LineWidth',2);
title('CRR Error')
xlabel('M')
ylabel('Error')
legend('CRR Error','1/M','bidask')
grid on 
hold off



