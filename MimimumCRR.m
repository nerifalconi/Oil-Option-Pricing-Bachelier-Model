function M = MimimumCRR(F0,K,B,T,sigma,flag,bidask)
% Calculate the minimum number of iteration st the error calculated with CRR is sufficently low
% F0:    forward price
% B:     discount factor
% K:     strike
% T:     time-to-maturity
% sigma: volatility
% bidask  Option bid/ask 
%Flag:  1 call, -1 put
%taking an inital high error to enter in the while
ErrorCRR=1;
%since the error of the bid ask should be less than 1 basis point, we considered
% a fraction of it in order to remain inside the interval 
bidask=bidask/2;
%initialize M
M=0;
%Find the BS exact price to calculate the error
pricexact= EuropeanOptionClosed(F0,K,B,T,sigma,flag);
while (ErrorCRR>bidask) %condition on the error
    %iterate M
    M=M+1;
    %calculate the option price with the M of the iteration
    OptionPrice = EuropeanOptionCRR(F0,K,B,T,sigma,M,flag);
    %calculate the error 
    ErrorCRR=abs(pricexact-OptionPrice);
end
end

