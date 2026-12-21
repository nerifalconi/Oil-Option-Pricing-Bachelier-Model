function Vega=VegaKO(F0,K,KO,B,T,sigma,N,flagNum)
%INPUT
% F0:    forward price
% B:     discount factor
% K:     strike
% KO     barrier value
% T:     time-to-maturity
% sigma: volatility
% FlagNUM=1 CRR case, FlagNUM=2 MC case, FlagNUM=3 Closed formula case
dsigma=0.01;

if(flagNum==1)%CRR case
    for i = 1:length(F0)
        %using the centered difference method as numeriucal method for the calculation of derivative
        Vega(i) = ((EuropeanOptionKOCRR(F0(i),K,KO,B,T,sigma+dsigma,N)-EuropeanOptionKOCRR(F0(i),K,KO,B,T,sigma-dsigma,N))/(2*dsigma))*dsigma;
    end


elseif(flagNum==2)%MC case
    N=100000;
   
    for i = 1:length(F0)
         %using the centered difference method as numeriucal method for the calculation of derivative
        Vega(i) = ((EuropeanOptionKOMC(F0(i),K,KO,B,T,sigma+dsigma,N)-EuropeanOptionKOMC(F0(i),K,KO,B,T,sigma-dsigma,N))/(2*dsigma))*dsigma;
    end

elseif(flagNum==3)%Closed formula case
    %calculating all the derivative of the parameters for the calculation
    %of all the vegas
    d1=log(F0./K)./(sigma*sqrt(T))+1/2*sigma*sqrt(T);
    d1KO=log(F0./KO)./(sigma*sqrt(T))+1/2*sigma*sqrt(T);
    d2=log(F0./K)./(sigma*sqrt(T))-1/2*sigma*sqrt(T);
    d2KO=log(F0./KO)./(sigma*sqrt(T))-1/2*sigma*sqrt(T);
    derd1=-log(F0./K)./(sigma^2*sqrt(T))+1/2*sqrt(T);
    derd1KO=-log(F0./KO)./(sigma^2*sqrt(T))+1/2*sqrt(T);
    derd2=-log(F0./K)./(sigma^2*sqrt(T))-1/2*sqrt(T);
    derd2KO=-log(F0./KO)./(sigma^2*sqrt(T))-1/2*sqrt(T);
    r=-log(B)/T;
    d1_digital=(log(F0*B/KO)+(r+sigma^2/2)*T)/(sigma*sqrt(T));
    d2_digital=d1_digital-sigma*sqrt(T);

    derdigital=(KO-K).*normpdf(d2_digital,0,1).*(-sqrt(T).*(log(F0.*B/KO)+(r+sigma^2/2)))/sigma^2;

    Vega=B*(((F0.*(normpdf(d1,0,1).*derd1-normpdf(d1KO,0,1).*derd1KO)-K*(normpdf(d2,0,1).*derd2-normpdf(d2KO,0,1).*derd2KO)))-derdigital)*dsigma;
    
end


    

