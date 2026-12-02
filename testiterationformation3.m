clc
clear
mp.Digits(2048);
K=mp(3);
omega_D=mp(mp(1e-3)*mp(0.1));
n=1000;
f_2=mp(mp(0.2)/omega_D);
% M=mp(3.667348400612373);
M_min_K=mp('0.66734840061237303113403725');
for i=1:length(M_min_K)
    inv_omega_D=mp(1/omega_D);
    fvec=mp(zeros(1,n));
    fvec(1)=mp(f_2-mp(M_min_K(i))-K);
    fvec(2)=mp(f_2);
    delta_f_min_K=mp(M_min_K(i));
    for ii=3:n
        delta_f_min_1=mp(mp(mp(inv_omega_D-fvec(ii-1))/fvec(ii-1))*delta_f_min_K);
        fvec(ii)=mp(mp(fvec(ii-1)+delta_f_min_1)+mp(1));
        delta_f_min_K=mp(delta_f_min_1-mp(K-1));
    end
    figure
    plot(1:length(fvec),mp(fvec*omega_D))
end