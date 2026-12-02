clc
clear
mp.Digits(1024);
K=mp(1);
omega_D=mp(mp(1e-3)*mp(0.1));
n=1000;
f_2=mp(mp(0.2)/omega_D);
% M=mp(3.667348400612373);
M_min_K=mp(1e-512);
for i=1:length(M_min_K)
    fvec=iterationformation2(M_min_K,f_2,n,omega_D,K);
    figure
    plot(1:length(fvec),mp(fvec/omega_D))
end