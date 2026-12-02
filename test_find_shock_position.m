clc
clear
digits 64
K=3;
Omega_D=10;
alpha=0.2;
beta=0.6;
c1=neglect_quad_int_x_plus_c(K,Omega_D,alpha)-0;
tape=neglect_quad_int_x_plus_c(K,Omega_D,0.5);
c2=tape-1;
x_inf=tape-c1;
rho_vec1=linspace(0.2,0.5,1000);
rho_vec2=linspace(0.5,0.75-1e-32,1000);
x_vec1=zeros(1,length(rho_vec1));
x_vec2=zeros(1,length(rho_vec2));
for i=1:length(rho_vec1)
    x_vec1(i)=neglect_quad_int_x_plus_c(K,Omega_D,rho_vec1(i))-c1;
end
for i=1:length(rho_vec2)
    x_vec2(i)=neglect_quad_int_x_plus_c(K,Omega_D,rho_vec2(i))-c2;
end  
plot(x_vec1,rho_vec1,x_vec2,rho_vec2)
axis([0 1 0 1])
f=@(rho) neglect_quad_int_x_plus_c(K,Omega_D,rho)-neglect_quad_int_x_plus_c(K,Omega_D,1-rho)-c1+c2;
rho_shock=fzero(f,[0.2500001 0.5]);
x_shock=neglect_quad_int_x_plus_c(K,Omega_D,rho_shock)-c1;
rho_vec1=linspace(0.2,rho_shock,1000);
rho_vec2=linspace(0.5,1-rho_shock,1000);
x_vec1=zeros(1,length(rho_vec1));
x_vec2=zeros(1,length(rho_vec2));
for i=1:length(rho_vec1)
    x_vec1(i)=neglect_quad_int_x_plus_c(K,Omega_D,rho_vec1(i))-c1;
end
for i=1:length(rho_vec2)
    x_vec2(i)=neglect_quad_int_x_plus_c(K,Omega_D,rho_vec2(i))-c2;
end
figure
plot(x_vec1,rho_vec1,x_vec2,rho_vec2)
axis([0 1 0 1])