function optionprice=EuropeanOptionKOEX(F0,K,KO,T,B,sigma)
%INPUT
% F0:    forward price
% B:     discount factor
% K:     strike
% T:     time-to-maturity
% sigma: volatility
% KO barrier value
call=EuropeanOptionClosed(F0,K,B,T,sigma,1);
callKO=EuropeanOptionClosed(F0,KO,B,T,sigma,1);
%creation of the bull spread
optionprice=call-callKO;


d1dig=((log(F0.*B./KO)+(-log(B)/T+sigma^2/2)*T))./(sigma*sqrt(T));
d2dig=d1dig-sigma*sqrt(T);
%creation of the Up&uot Payoff
optionprice=optionprice-(KO-K)*B*normcdf(d2dig);
end
