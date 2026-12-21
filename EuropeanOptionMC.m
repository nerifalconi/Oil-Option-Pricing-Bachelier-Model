function OptionPrice = EuropeanOptionMC(F0,K,B,T,sigma,N,flag)

%European option price with MC formula
% F0:    forward price
% B:     discount factor
% K:     strike
% T:     time-to-maturity
% sigma: volatility
% N number of intervals
% flag:  1 call, -1 put
% g vector of std normal r.v.
rng(0,'twister');
g = randn(N, 1);
OptionPrice=0;
if flag==1
    for i=1:N
        %using the formula for tge payoff of a montecarlo and create the
        %sum of all the payoff of the g
        OptionPrice=OptionPrice+max(F0*exp((-sigma^2/2)*(T)+sigma*sqrt(T)*g(i))-K,0);
    end
    %create te avg
    OptionPrice=OptionPrice*B/N;
else
    for i=1:N
        OptionPrice=OptionPrice+max(K-F0*exp((-sigma^2/2)*(T)+sigma*sqrt(T)*g(i)),0);
    end
    OptionPrice=OptionPrice*B/N;
end






