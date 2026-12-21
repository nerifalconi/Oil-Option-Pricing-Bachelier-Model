function M = MimimumMC(F0,K,B,T,sigma,bidask)
% Calculate the minimum number of iteration st the error calculated with MC is sufficently low
% F0:    forward price
% B:     discount factor
% K:     strike
% T:     time-to-maturity
% sigma: volatility
% bidask  Option bid/ask 
% g vector of std normal r.v.
%the unbiased standard deviation  initialized with high value 
stdEstim=1;
%since the error of the bid ask should be less than 1 basis point, we considered
% a fraction of it in order to remain inside the interval 
bidask=bidask/2;
%initialize a number of iteration
M=1000;
% set the seed for replication matter
rng(0,'twister')

while (stdEstim>bidask) %condition on the unbiased standard deviation 
    %incrementing M
    M=M+1000;
    %create the rv g
    g=randn(M,1);
    %calculate the option price 
    OptionPrice = B*max( F0.*exp(-(sigma.^2).*T./2 - sigma.*sqrt(T).*g) - K,0);
    %calculate the estimation of the unbiased standard deviation of the MC price
    stdEstim = std(OptionPrice)/sqrt(M);
end

end
