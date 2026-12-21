function optionPrice=EuropeanOptionKOCRR(F0,K,KO,B,T,sigma,N)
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
% KO Barrier Value 


dt=T/N; %lenght of each interval
u=exp(sigma*sqrt(dt));
d=1/u;
q=(1-d)/(u-d);
forwardfinal = F0.*u.^[N:-2:-N]; % value on each final leaves
for i=1:N
    if (forwardfinal(i)>=KO) %Barrier control
        forwardfinal(i)=0;
    end
end

optionPrice = max(forwardfinal-K,0);
% Bacward procedure 
while size(optionPrice,2) > 1
    optionPrice = q.*optionPrice(1:(end-1))+(1-q).*optionPrice(2:end);
end
% at the end i need to discount the value at time t0
optionPrice=optionPrice*B;
end


