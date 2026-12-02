clc
clear
Omega_D=0.3;
K=1.5;
cutnum=10000;
rhoL=linspace(0,0.5,cutnum+2);
rhoH=linspace(K/(K+1),1,cutnum+2);

x_d=0.5;
y_d=1/(K+1)-0.1;
leftC=neglect_quad_int_x_plus_c(K,Omega_D,y_d)-0.5;
x_vec_left=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_left(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftC;
end
[val,index]=min(abs(x_vec_left));
alpha=rhoL(index);
[val,index]=min(abs(x_vec_left-1));
y_a=rhoL(index);
[val,index_left]=min(abs(x_vec_left-x_d));
rightC=neglect_quad_int_x_plus_c(K,Omega_D,1-y_d)-0.5;
x_vec_right=zeros(size(rhoH));
for i=1:length(rhoH)
    x_vec_right(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-rightC;
end
[val,index]=min(abs(x_vec_right));
y_b=1-rhoH(index);
[val,index]=min(abs(x_vec_right-1));
beta=1-rhoH(index);
[val,index_right]=min(abs(x_vec_right-x_d));

delta_u=0.15;
x_du=x_d-delta_u;
[val,index_left_u]=min(abs(x_vec_left-x_du));
y_du1_tape=rhoL(index_left_u);
[val,index_right_u]=min(abs(x_vec_right-x_du));
y_du2_tape=1-rhoH(index_right_u);
delta_u1=(y_du2_tape-y_du1_tape)*5/11;
y_du1=y_du1_tape+delta_u1;
y_du2=y_du2_tape-delta_u1;
Omega_Du1=Omega_D+0.001;
leftCu0=neglect_quad_int_x_plus_c(K,Omega_D,y_du1)-x_du;
leftCu=neglect_quad_int_x_plus_c(K,Omega_Du1,y_du1)-x_du;
x_vec_left_u0=zeros(size(rhoL));
x_vec_left_u=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_left_u0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftCu0;
    x_vec_left_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du1,rhoL(i))-leftCu;
end
[val,index]=min(abs(x_vec_left_u));
alpha_u=rhoL(index);
[val,index_left_u0]=min(abs(x_vec_left_u0-x_du));
[val,index_left_u]=min(abs(x_vec_left_u-x_du));
Omega_Du2=Omega_D-0.001;
rightCu0=neglect_quad_int_x_plus_c(K,Omega_D,1-y_du2)-x_du;
rightCu=neglect_quad_int_x_plus_c(K,Omega_Du2,1-y_du2)-x_du;
x_vec_right_u0=zeros(size(rhoH));
x_vec_right_u=zeros(size(rhoH));
for i=1:length(rhoH)
    x_vec_right_u0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-rightCu0;
    x_vec_right_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du2,rhoH(i))-rightCu;
end
[val,index]=min(abs(x_vec_right_u-1));
beta_u=1-rhoH(index);
[val,index_right_u0]=min(abs(x_vec_right_u0-x_du));
[val,index_right_u]=min(abs(x_vec_right_u-x_du));

delta_l=0.15;
x_dl=x_d+delta_l;
[val,index_left_l]=min(abs(x_vec_left-x_dl));
y_dl1_tape=rhoL(index_left_l);
[val,index_right_l]=min(abs(x_vec_right-x_dl));
y_dl2_tape=1-rhoH(index_right_l);
delta_l1=(y_dl1_tape-y_dl2_tape)*5/11;
y_dl1=y_dl1_tape-delta_l1;
y_dl2=y_dl2_tape+delta_l1;
Omega_Dl1=Omega_D-0.001;
leftCl0=neglect_quad_int_x_plus_c(K,Omega_D,y_dl1)-x_dl;
leftCl=neglect_quad_int_x_plus_c(K,Omega_Dl1,y_dl1)-x_dl;
x_vec_left_l0=zeros(size(rhoL));
x_vec_left_l=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_left_l0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftCl0;
    x_vec_left_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl1,rhoL(i))-leftCl;
end
[val,index]=min(abs(x_vec_left_l));
alpha_l=rhoL(index);
[val,index_left_l0]=min(abs(x_vec_left_l0-x_dl));
[val,index_left_l]=min(abs(x_vec_left_l-x_dl));
rightCl=neglect_quad_int_x_plus_c(K,Omega_D,1-y_dl2)-x_dl;
x_vec_right_l=zeros(size(rhoH));
for i=1:length(rhoH)
    x_vec_right_l(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-rightCl;
end
[val,index]=min(abs(x_vec_right_l-1));
beta_l=1-rhoH(index);
[val,index_right_l]=min(abs(x_vec_right_l-x_dl));


figure
plot(x_vec_left(1:index_left),rhoL(1:index_left),'-k',x_vec_right(index_right:end),rhoH(index_right:end),'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_du,x_du],[y_du1,1-y_du2],'--k',x_vec_left_u0(1:index_left_u0),rhoL(1:index_left_u0),':k',x_vec_right_u0(index_right_u0:end),rhoH(index_right_u0:end),':k',x_vec_left_l(1:index_left_l),rhoL(1:index_left_l),'--k',x_vec_left_l0(1:index_left_l0),rhoL(1:index_left_l0),':k',x_vec_right_l(index_right_l:end),rhoH(index_right_l:end),'--k',[x_dl,x_dl],[y_dl1,1-y_dl2],'--k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
hold on
[hAx,hLine1,hLine2]=plotyy(x_vec_left_u(1:index_left_u),rhoL(1:index_left_u),x_vec_right_u(index_right_u:end),rhoH(index_right_u:end));
set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[x_du,x_d,x_dl],'ytick',[alpha_l,alpha,alpha_u,y_du1,y_dl1,0.5,K/(K+1),1-y_dl2,1-y_du2],'xticklabel',{'$x_d^u$','$x_d$','$x_d^l$'},'yticklabel',{'$\alpha_l$','$\alpha$','$\alpha_u$','$y_d^{u,a}$','$y_d^{l,a}$','$0.5$','$\overline{r}_K$','$\overline{y}_d^{l,b}$','$\overline{y}_d^{u,b}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_d,1-y_d,1-beta_l,1-beta,1-beta_u],'yticklabel',{'$y_d$','$\overline{y}_d$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
