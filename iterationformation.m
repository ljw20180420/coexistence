function tvec=iterationformation(t_1,t_2,n,omega_D,K)
mp.Digits(64);
tvec=mp(zeros(1,n));
tvec(1)=mp(t_1);
tvec(2)=mp(t_2);
delta_t_min_omega_D=mp(tvec(2)-tvec(1)-omega_D);
for i=3:n
    delta_t_min_omega_D=mp((1-tvec(i-1))/tvec(i-1)*(delta_t_min_omega_D-(K-1)*omega_D));
    tvec(i)=mp(tvec(i-1)+delta_t_min_omega_D+omega_D);
end
end