function x_plus_c=neglect_quad_int_x_plus_c(K,Omega_D,rho)
x_plus_c=2*rho/(K+1)/Omega_D+(K-1)*log(abs((K+1)*Omega_D*rho-K*Omega_D))/(K+1)^2/Omega_D;
end