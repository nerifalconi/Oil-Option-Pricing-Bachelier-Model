% Assignment_1
%  Group 7, AA2024-2025
%%
clc
clear 
close all
%% Pricing parameters
S0=1;       %Underlying
K=1.05;     %Strike Price
r=0.025;    %TTM-zero-rate
T=1/3;      %Time to Maturity
sigma=0.21; %Volatility 
flag=1;     % Flag:  1 call, -1 put
d=0.02;     %Dividend Yield
ncontract=10^6; %number of contract
KO=1.4;         %barrier
bidask=0.0001; %Option bid/ask 
exerciseTimes=[1/12,2/12,3/12,4/12]; %exercise time for bermuda

%% Quantity of interest
B=exp(-r*T); % Discount

%% Pricing 
F0=S0*exp(-d*T)/B;     % Forward in G&C Model

%pricingMode  % 1 ClosedFormula, 2 CRR, 3 Monte Carlo
M=100; % M =steps for CRR;
OptionPrice=zeros(3,1);
for i=1:3
    if i==3
        M=1e6; %step of MC
    end
    OptionPrice(i)=ncontract*EuropeanOptionPrice(F0,K,B,T,sigma,i,M,flag);
end


%% Errors Rescaling 

% plot Errors for CRR varing the number of steps

[nCRR,errCRR]=PlotErrorCRR(F0,K,B,T,sigma);

% MCRR find the Minimum M such that the error of the CRR is lower than bidask

MCRR=MimimumCRR(F0,K,B,T,sigma,flag,bidask);

%plot Errors for MC varing the number of steps

[nMC,stdEstim]=PlotErrorMC(F0,K,B,T,sigma);

% MMC find the Minimum M such that the error of MC is lower than bidask

MMC = MimimumMC(F0,K,B,T,sigma,bidask);




%% European KO Option
M=1e5; % Step for MC, higher M to take a better simulation for the KOMC 

% Pricing an option with MC and with an upper barrier of value K0
OptionPriceKOMC=ncontract*EuropeanOptionKOMC(F0,K,KO,B,T,sigma,M);

M=100; % M steps for the CRR

% Pricing an option with CRR and with an upper barrier of value K0
OptionPriceKOCRR=ncontract*EuropeanOptionKOCRR(F0,K,KO,B,T,sigma,M);

% Pricing an option with the exact formula and with an upper barrier of value K0
OptionPriceKOEX=ncontract*EuropeanOptionKOEX(F0,K,KO,T,B,sigma);

%% KO option VEGA
S=0.65:0.01:1.45;
F=S.*exp(-d*T)/B;
%FlagNUM=1 CRR, FlagNUM2=MC, FlagNUM
for FlagNUM=1:3
    if(FlagNUM==1)
        M=10000;
        Vega=VegaKO(F,K,KO,B,T,sigma,M,FlagNUM);
        %plot initialization
        figure()
        title('CRR Vega')
        hold on 
        plot(S,Vega,'LineWidth',2)
        xlabel('S0')
        ylabel('Vega')
        grid on
        hold off
    elseif(FlagNUM==2)
        M=100000;
        Vega=VegaKO(F,K,KO,B,T,sigma,M,FlagNUM);
    %plot initialization
        figure()
        title('MC Vega')
        hold on 
        plot(S,Vega,'LineWidth',2)
        xlabel('S0')
        ylabel('Vega')
        grid on
        hold off
    elseif(FlagNUM==3)
        Vega=VegaKO(F,K,KO,B,T,sigma,M,FlagNUM);

        %plot initialization
        figure()
        title('Closed Formula Vega')
        hold on 
        plot(S,Vega,'LineWidth',2)
        xlabel('S0')
        ylabel('Vega')
        grid on
        hold off
    end
end

%% Antithetic Variables
[Mant,stdEstimant]=AntitheticMC(F0,K,B,T,sigma);
%plot of the error
m=1:20;
M=2.^m;
figure()
loglog(M, stdEstim, 'r', 'LineWidth', 2)  % MC Error
hold on
loglog(M, 1 ./ sqrt(M), 'b--', 'LineWidth', 2)  % Theoretical rate
loglog(Mant, stdEstimant, 'g', 'LineWidth', 2)  % Antithetic variates

title('MC Error')
xlabel('M')
ylabel('Error')
legend('MC Error', '1/sqrt(M)', 'MC Antithetic')  % Define legend once
grid on 
hold off

%% punto g bermuda
% Price with the Tree a Bermudan option

N=1000;  % number of steps

BermudaPrice=BermudanOption(S0, K, r, T, sigma, N, d, exerciseTimes, flag)*ncontract;
%% Plot of the dividends  
d_values = 0:0.001:0.05; % Vector of dividend yields
num_d = length(d_values); % Number of iterations
BermudaPriceByDividend = zeros(1, num_d); % Pre-allocate for speed
N=1000;

for i = 1:num_d
    d = d_values(i);
    F0 = S0 * exp(-d*T) / B; % Adjusted forward price
    BermudaPriceByDividend(i)=BermudanOption(S0, K, r, T, sigma, N, d, exerciseTimes, flag);
end


% plot Bermudan Option with Dividend Yield Variation (0% - 5%)
d_values = 0:0.001:0.05; % Vector of dividend yields
num_d = length(d_values); % Number of iterations
EuropeanOptionPrices = zeros(1, num_d); % Pre-allocate for speed

for i = 1:num_d
    d = d_values(i);
    F0 = S0 * exp(-d*T) / B; % Adjusted forward price
    EuropeanOptionPrices(i) = EuropeanOptionClosed(F0, K,B,T, sigma, 1);
end
figure()
plot(d_values,BermudaPriceByDividend, 'o-', 'LineWidth', 2, 'MarkerSize', 6, 'MarkerFaceColor', 'b');
hold on
plot(d_values,EuropeanOptionPrices, 'o-', 'LineWidth', 2, 'MarkerSize', 6, 'MarkerFaceColor', 'g');
title('Option Price Variation with Dividend', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Dividend', 'FontSize', 12);
ylabel('Option Price', 'FontSize', 12);
legend('Bermuda Option','European Option')


