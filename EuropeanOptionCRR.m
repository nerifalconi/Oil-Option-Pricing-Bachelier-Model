function optionPrice=EuropeanOptionCRR(F0,K,B,T,sigma,N,flag)
%European option price with CRR formula
% F0:    forward price
% B:     discount factor
% K:     strike
% T:     time-to-maturity
% sigma: volatility
% N number of intervals
% flag:  1 call, -1 put
% q probability of going up
% 1-q probability of going down
% u is the up factor
% d is the down factor defined as u^(-1)


dt=T/N; %lenght of each interval
u=exp(sigma*sqrt(dt));
d=1/u;
q=(1-d)/(u-d);
forwardfinal = F0.*u.^[N:-2:-N]; % value on each final leaves

if (flag == 1)   % in case of a call
    optionPrice = max(forwardfinal-K,0);
else    %in case of a put
    optionPrice = max(K-forwardfinal,0);
end
% Bacward procedure 
while size(optionPrice,2) > 1
    optionPrice = q.*optionPrice(1:(end-1))+(1-q).*optionPrice(2:end);
end
% at the end i need to discount the value at time t0
optionPrice=optionPrice*B;
end



