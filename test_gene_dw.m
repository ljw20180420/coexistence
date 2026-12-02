clc
clear
Omega_D=0.1;
K=2;
cutnum=10000;
rhoH=linspace(K/(K+1),1,cutnum+2);
rhoH=rhoH(2:end-1);
alphaCH=zeros(2,length(rhoH));
betaCH=zeros(2,length(rhoH));
alphaCH(1,:)=rhoH;
betaCH(1,:)=1-rhoH;
for i=1:length(rhoH)
    alphaCH(2,i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i));
    betaCH(2,i)=alphaCH(2,i)-1;
end
abH=zeros(2,length(rhoH));
k=0;
for i=1:length(rhoH)
    [val,index]=min(abs(alphaCH(2,:)-betaCH(2,i)));
    if abs(alphaCH(2,index)-betaCH(2,i))<10/cutnum
        k=k+1;
        abH(1,k)=alphaCH(1,index);
        abH(2,k)=betaCH(1,i);
    end
end
abH=abH(:,1:k);

rhoM=linspace(1/2,K/(K+1),cutnum+2);
rhoM=rhoM(2:end-1);
alphaCM=zeros(2,length(rhoM));
betaCM=zeros(2,length(rhoM));
alphaCM(1,:)=rhoM;
betaCM(1,:)=1-rhoM;
for i=1:length(rhoM)
    alphaCM(2,i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i));
    betaCM(2,i)=alphaCM(2,i)-1;
end
abM=zeros(2,length(rhoM));
k=0;
for i=1:length(rhoM)
    [val,index]=min(abs(alphaCM(2,:)-betaCM(2,i)));
    if abs(alphaCM(2,index)-betaCM(2,i))<10/cutnum
        k=k+1;
        abM(1,k)=alphaCM(1,index);
        abM(2,k)=betaCM(1,i);
    end
end
abM=abM(:,1:k);

rhoL=linspace(0,1/2,cutnum+2);
rhoL=rhoL(2:end-1);
alphaCL=zeros(2,length(rhoL));
betaCL=zeros(2,length(rhoL));
alphaCL(1,:)=rhoL;
betaCL(1,:)=1-rhoL;
for i=1:length(rhoL)
    alphaCL(2,i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i));
    betaCL(2,i)=alphaCL(2,i)-1;
end
abL=zeros(2,length(rhoL));
k=0;
for i=1:length(rhoL)
    [val,index]=min(abs(alphaCL(2,:)-betaCL(2,i)));
    if abs(alphaCL(2,index)-betaCL(2,i))<10/cutnum
        k=k+1;
        abL(1,k)=alphaCL(1,index);
        abL(2,k)=betaCL(1,i);
    end
end
abL=abL(:,1:k);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

[val,index]=min(abL(1,:));
beta=(1-abL(2,index)+1/(K+1))/2;
[val,index]=min(abs(abL(2,:)-(1-beta)));
alpha_1=abL(1,index);
alpha=alpha_1/2;
alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
x_vec=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
end
[val,index]=min(abs(x_vec-1));
y_a=rhoL(index);
figure
plot(x_vec,rhoL,'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[alpha,y_a,beta,0.5,K/(K+1),1-beta],'xticklabel',{},'yticklabel',{'$\alpha$','$y_a$','$\beta$','$0.5$','$\overline{r}_K$','$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])

[val,index]=min(abs(abH(2,:)-beta));
alpha_2=1-abH(1,index);
alpha=alpha_1*3/4+alpha_2/4;
alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
x_vec_L=zeros(size(rhoL));
x_vec_H=zeros(size(rhoH));
for i=1:length(rhoL)
    x_vec_L(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
end
for i=1:length(rhoH)
    x_vec_H(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-betaC;
end
rLrH=zeros(4,length(rhoH));
k=0;
for i=1:length(rhoH)
    [val,index]=min(abs(x_vec_L(:)-x_vec_H(i)));
    if abs(x_vec_L(index)-x_vec_H(i))<10/cutnum
        k=k+1;
        rLrH(1,k)=rhoL(index);
        rLrH(2,k)=rhoH(i);
        rLrH(3,k)=index;
        rLrH(4,k)=i;
    end
end
rLrH=rLrH(:,1:k);
[val,index]=min(abs(rLrH(1,:)+rLrH(2,:)-1));
index_L=rLrH(3,index);
index_H=rLrH(4,index);
x_dL=x_vec_L(index_L);
x_dH=x_vec_H(index_H);
y_d=rhoL(index_L);
oy_d=rhoH(index_H);
[val,index]=min(abs(x_vec_L-1));
y_a=rhoL(index);
[val,index]=min(abs(x_vec_H));
y_b=1-rhoH(index);
figure
plot(x_vec_L(1:index_L),rhoL(1:index_L),'-k',[x_dL,x_dH],[y_d,oy_d],'-k',x_vec_H(index_H:end),rhoH(index_H:end),'-k',x_vec_L(index_L:end),rhoL(index_L:end),'--k',x_vec_H(1:index_H),rhoH(1:index_H),'--k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',x_dL,'ytick',[alpha,beta,y_b,y_a,0.5,K/(K+1),1-y_b,1-beta],'xticklabel',{'$x_d$'},'yticklabel',{'$\alpha$','$\beta$','$y_b$','$y_a$','$0.5$','$\overline{r}_K$','$\overline{y_b}$','$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])

[val,index]=min(abs(abH(2,:)-beta));
alpha_2=1-abH(1,index);
alpha=(alpha_1+alpha_2)/2;
alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
x_vec_L=zeros(size(rhoL));
x_vec_H=zeros(size(rhoH));
for i=1:length(rhoL)
    x_vec_L(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
end
for i=1:length(rhoH)
    x_vec_H(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-betaC;
end
rLrH=zeros(4,length(rhoH));
k=0;
for i=1:length(rhoH)
    [val,index]=min(abs(x_vec_L(:)-x_vec_H(i)));
    if abs(x_vec_L(index)-x_vec_H(i))<10/cutnum
        k=k+1;
        rLrH(1,k)=rhoL(index);
        rLrH(2,k)=rhoH(i);
        rLrH(3,k)=index;
        rLrH(4,k)=i;
    end
end
rLrH=rLrH(:,1:k);
[val,index]=min(abs(rLrH(1,:)+rLrH(2,:)-1));
index_L=rLrH(3,index);
index_H=rLrH(4,index);
x_dL=x_vec_L(index_L);
x_dH=x_vec_H(index_H);
y_d=rhoL(index_L);
oy_d=rhoH(index_H);
[val,index]=min(abs(x_vec_L-1));
y_a=rhoL(index);
x_p=x_vec_L(index);
[val,index]=min(abs(x_vec_H));
y_b=1-rhoH(index);
figure
plot(x_vec_L(1:index_L),rhoL(1:index_L),'-k',[x_dL,x_dH],[y_d,oy_d],'-k',x_vec_H(index_H:end),rhoH(index_H:end),'-k',x_vec_L(index_L:end),rhoL(index_L:end),'--k',x_vec_H(1:index_H),rhoH(1:index_H),'--k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[x_dL,x_p],'ytick',[alpha,beta,y_b,0.5,K/(K+1),1-y_b,1-beta],'xticklabel',{'$x_d$','$x_p$'},'yticklabel',{'$\alpha$','$\beta$','$y_b$','$0.5$','$\overline{r}_K$','$\overline{y_b}$','$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])

alpha=(alpha_2+0.5)/2;
figure
plot(x_vec_H,rhoH,'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_b,alpha,0.5,K/(K+1),1-y_b,1-beta],'xticklabel',{},'yticklabel',{'$y_b$','$\alpha$','$0.5$','$\overline{r}_K$','$\overline{y_b}$','$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])

alpha=(1+(1-alpha_2))/2;
figure
plot(x_vec_H,rhoH,'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,K/(K+1),1-y_b,1-beta,alpha],'xticklabel',{},'yticklabel',{'$0.5$','$\overline{r}_K$','$\overline{y_b}$','$\overline{\beta}$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% beta=(1/(K+1)+0.5)/2;
% [val,index]=min(abs(abL(2,:)-(1-beta)));
% alpha_1=abL(1,index);
% alpha=alpha_1/2;
% alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
% x_vec=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
% end
% [val,index]=min(abs(x_vec-1));
% y_a=rhoL(index);
% figure
% plot(x_vec,rhoL,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[alpha,y_a,beta,0.5,1-beta,K/(K+1)],'xticklabel',{},'yticklabel',{'$\alpha$','$y_a$','$\beta$','$0.5$','$\overline{\beta}$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])
% 
% [val,index]=min(abs(abM(2,:)-beta));
% alpha_2=1-abM(1,index);
% alpha=alpha_1*15/16+alpha_2/16;
% alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
% betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
% x_vec_L=zeros(size(rhoL));
% x_vec_M=zeros(size(rhoM));
% for i=1:length(rhoL)
%     x_vec_L(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
% end
% for i=1:length(rhoM)
%     x_vec_M(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
% end
% rLrM=zeros(4,length(rhoM));
% k=0;
% for i=1:length(rhoM)
%     [val,index]=min(abs(x_vec_L(:)-x_vec_M(i)));
%     if abs(x_vec_L(index)-x_vec_M(i))<10/cutnum
%         k=k+1;
%         rLrM(1,k)=rhoL(index);
%         rLrM(2,k)=rhoM(i);
%         rLrM(3,k)=index;
%         rLrM(4,k)=i;
%     end
% end
% rLrM=rLrM(:,1:k);
% [val,index]=min(abs(rLrM(1,:)+rLrM(2,:)-1));
% index_L=rLrM(3,index);
% index_M=rLrM(4,index);
% x_dL=x_vec_L(index_L);
% x_dM=x_vec_M(index_M);
% y_d=rhoL(index_L);
% oy_d=rhoM(index_M);
% [val,index]=min(abs(x_vec_L-1));
% y_a=rhoL(index);
% [val,index]=min(abs(x_vec_M));
% y_b=1-rhoM(index);
% figure
% plot(x_vec_L(1:index_L),rhoL(1:index_L),'-k',[x_dL,x_dM],[y_d,oy_d],'-k',x_vec_M(1:index_M),rhoM(1:index_M),'-k',x_vec_L(index_L:end),rhoL(index_L:end),'--k',x_vec_M(index_M:end),rhoM(index_M:end),'--k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',x_dL,'ytick',[alpha,y_b,beta,y_a,0.5,1-beta,1-y_b,K/(K+1)],'xticklabel',{'$x_d$'},'yticklabel',{'$\alpha$','$y_b$','$\beta$','$y_a$','$0.5$','$\overline{\beta}$','$\overline{y_b}$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])
% 
% [val,index]=min(abs(abM(2,:)-beta));
% alpha_2=1-abM(1,index);
% alpha=alpha_1/2+alpha_2/2;
% alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
% betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
% x_vec_L=zeros(size(rhoL));
% x_vec_M=zeros(size(rhoM));
% for i=1:length(rhoL)
%     x_vec_L(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
% end
% for i=1:length(rhoM)
%     x_vec_M(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
% end
% rLrM=zeros(4,length(rhoM));
% k=0;
% for i=1:length(rhoM)
%     [val,index]=min(abs(x_vec_L(:)-x_vec_M(i)));
%     if abs(x_vec_L(index)-x_vec_M(i))<10/cutnum
%         k=k+1;
%         rLrM(1,k)=rhoL(index);
%         rLrM(2,k)=rhoM(i);
%         rLrM(3,k)=index;
%         rLrM(4,k)=i;
%     end
% end
% rLrM=rLrM(:,1:k);
% [val,index]=min(abs(rLrM(1,:)+rLrM(2,:)-1));
% index_L=rLrM(3,index);
% index_M=rLrM(4,index);
% x_dL=x_vec_L(index_L);
% x_dM=x_vec_M(index_M);
% y_d=rhoL(index_L);
% oy_d=rhoM(index_M);
% [val,index]=min(abs(x_vec_L-1));
% y_a=rhoL(index);
% x_p=x_vec_L(index);
% [val,index]=min(abs(x_vec_M));
% y_b=1-rhoM(index);
% figure
% plot(x_vec_L(1:index_L),rhoL(1:index_L),'-k',[x_dL,x_dM],[y_d,oy_d],'-k',x_vec_M(1:index_M),rhoM(1:index_M),'-k',x_vec_L(index_L:end),rhoL(index_L:end),'--k',x_vec_M(index_M:end),rhoM(index_M:end),'--k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[x_dL,x_p],'ytick',[alpha,y_b,beta,0.5,1-beta,1-y_b,K/(K+1)],'xticklabel',{'$x_d$','$x_p$'},'yticklabel',{'$\alpha$','$y_b$','$\beta$','$0.5$','$\overline{\beta}$','$\overline{y_b}$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])
% 
% alpha=(alpha_2+0.5)/2;
% figure
% plot(x_vec_M,rhoM,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_b,alpha,0.5,1-beta,1-y_b,K/(K+1)],'xticklabel',{},'yticklabel',{'$y_b$','$\alpha$','$0.5$','$\overline{\beta}$','$\overline{y_b}$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])
% 
% alpha=(1+(1-alpha_2))/2;
% figure
% plot(x_vec_M,rhoM,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,1-beta,1-y_b,K/(K+1),alpha],'xticklabel',{},'yticklabel',{'$0.5$','$\overline{\beta}$','$\overline{y_b}$','$\overline{r}_K$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% [val,index]=min(abL(1,:));
% beta=abL(2,index)*3/4+0.5/4;
% [val,index]=min(abs(abL(2,:)-beta));
% alpha_1=abL(1,index);
% alpha=alpha_1/2;
% alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
% x_vec=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
% end
% [val,index]=min(abs(x_vec-1));
% y_a=rhoL(index);
% figure
% plot(x_vec,rhoL,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[alpha,y_a,1-beta,0.5],'xticklabel',{},'yticklabel',{'$\alpha$','$y_a$','$\overline{\beta}$','$0.5$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])
% 
% [val,index]=max(abL(1,:));
% alpha_15=abL(1,index);
% alpha=(alpha_1+alpha_15)/2;
% alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
% x_vec=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
% end
% [val,index]=min(abs(x_vec-1));
% y_a=rhoL(index);
% figure
% plot(x_vec,rhoL,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[alpha,1-beta,y_a,0.5],'xticklabel',{},'yticklabel',{'$\alpha$','$\overline{\beta}$','$y_a$','$0.5$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])
% 
% [val,index]=min(abM(1,:));
% alpha_2=1-abM(1,index);
% alpha=alpha_15/2+alpha_2/2;
% alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
% betaC=neglect_quad_int_x_plus_c(K,Omega_D,0.5)-1;
% x_vec_L=zeros(size(rhoL));
% x_vec_M=zeros(size(rhoM));
% for i=1:length(rhoL)
%     x_vec_L(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
% end
% for i=1:length(rhoM)
%     x_vec_M(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
% end
% rLrM=zeros(4,length(rhoM));
% k=0;
% for i=1:length(rhoM)
%     [val,index]=min(abs(x_vec_L(:)-x_vec_M(i)));
%     if abs(x_vec_L(index)-x_vec_M(i))<10/cutnum
%         k=k+1;
%         rLrM(1,k)=rhoL(index);
%         rLrM(2,k)=rhoM(i);
%         rLrM(3,k)=index;
%         rLrM(4,k)=i;
%     end
% end
% rLrM=rLrM(:,1:k);
% [val,index]=min(abs(rLrM(1,:)+rLrM(2,:)-1));
% index_L=rLrM(3,index);
% index_M=rLrM(4,index);
% x_dL=x_vec_L(index_L);
% x_dM=x_vec_M(index_M);
% y_d=rhoL(index_L);
% oy_d=rhoM(index_M);
% [val,index]=min(abs(x_vec_L-1));
% y_a=rhoL(index);
% x_p=x_vec_L(index);
% [val,index]=min(abs(x_vec_M));
% y_b=1-rhoM(index);
% figure
% plot(x_vec_L(1:index_L),rhoL(1:index_L),'-k',[x_dL,x_dM],[y_d,oy_d],'-k',x_vec_M(1:index_M),rhoM(1:index_M),'-k',x_vec_L(index_L:end),rhoL(index_L:end),'--k',x_vec_M(index_M:end),rhoM(index_M:end),'--k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[x_dL,x_p],'ytick',[alpha,1-beta,y_b,0.5,1-y_b,K/(K+1)],'xticklabel',{'$x_d$','$x_p$'},'yticklabel',{'$\alpha$','$\overline{\beta}$','$y_b$','$0.5$','$\overline{y_b}$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])
% 
% alpha=(alpha_2+0.5)/2;
% figure
% plot(x_vec_M,rhoM,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1-beta,y_b,alpha,0.5,1-y_b,K/(K+1)],'xticklabel',{},'yticklabel',{'$\overline{\beta}$','$y_b$','$\alpha$','$0.5$','$\overline{y_b}$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])
% 
% alpha=(1+(1-alpha_2))/2;
% figure
% plot(x_vec_M,rhoM,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1-beta,0.5,1-y_b,K/(K+1),alpha],'xticklabel',{},'yticklabel',{'$\overline{\beta}$','$0.5$','$\overline{y_b}$','$\overline{r}_K$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])