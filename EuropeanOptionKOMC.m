function OptionPrice = EuropeanOptionKOMC(F0,K,KO,B,T,sigma,N)
 %INPUT
% F0:    forward price
% B:     discount factor
% K:     strike
% T:     time-to-maturity
% sigma: volatility
% N number of intervals
% g vector of std normal r.v.
% KO barrier value
rng(0,"twister")
g = randn(N, 1);
OptionPrice=0;
for i=1:N
       %using the formula for tge payoff of a montecarlo 
   forwardfinal = F0*exp((-sigma^2/2)*(T)+sigma*sqrt(T)*g(i));
   if (forwardfinal>=KO) %Barrier control
       forwardfinal=0;
   end
      %create the sum of all the payoff of the g
   OptionPrice=OptionPrice+max(forwardfinal-K,0);
end
%making the avg
OptionPrice=OptionPrice*B/N;

end


