clc
clear
mp.Digits(64);
K=mp(1);
omega_D=mp(1e-3*0.1);
n=1000;
t_2=mp(0.2);
% M=mp(3.667348400612373);
M=mp(1+1e-15);
for i=1:length(M)
    t_1=mp(t_2-M(i)*omega_D);
    tvec=mp(iterationformation(t_1,t_2,n,omega_D,K));
    figure
    plot(1:length(tvec),tvec)
end