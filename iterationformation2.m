function fvec=iterationformation2(M_min_K,f_2,n,omega_D,K)
mp.Digits(1024);
inv_omega_D=mp(1/omega_D);
fvec=mp(zeros(1,n));
fvec(1)=mp(f_2-M_min_K-K);
fvec(2)=mp(f_2);
delta_f_min_K=mp(M_min_K);
for i=3:n
    delta_f_min_1=mp(mp(mp(inv_omega_D-fvec(i-1))/fvec(i-1))*delta_f_min_K);
    fvec(i)=mp(mp(fvec(i-1)+delta_f_min_1)+mp(1));
    delta_f_min_K=mp(delta_f_min_1-mp(K-1));
end
end