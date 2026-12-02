% clc
% clear
% Omega_D=0.1;
% K=2;
% cutnum=10000;
% rhoL=linspace(0,1/2,cutnum+2);
% 
% alpha=0.03;
% alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
% x_vec=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
% end
% [val,index]=min(abs(x_vec-1));
% y_a=rhoL(index);
% beta=0.5*4/5+y_a/5;
% 
% delta_u=(0.5-y_a)/10;
% Omega_Du=Omega_D+0.01;
% alpha_u=alpha+delta_u;
% alphaCu=neglect_quad_int_x_plus_c(K,Omega_Du,alpha_u);
% x_vec_u=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du,rhoL(i))-alphaCu;
% end
% [val,index]=min(abs(x_vec_u-1));
% y_au=rhoL(index);
% delta_u1=(0.5-y_a)/5;
% beta_u=beta-delta_u1;
% 
% delta_l=delta_u;
% alpha_l=alpha-delta_l;
% alphaCl=neglect_quad_int_x_plus_c(K,Omega_D,alpha_l);
% x_vec_l=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaCl;
% end
% [val,index]=min(abs(x_vec_l-1));
% y_al=rhoL(index);
% 
% 
% figure
% plot(x_vec,rhoL,'-k',x_vec_u,rhoL,'--k',x_vec_l,rhoL,'--k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[alpha_l,alpha,alpha_u,y_a,y_au,beta_u,0.5,1-beta,1-beta_u,K/(K+1)],'xticklabel',{},'yticklabel',{'$\alpha_l$','$\alpha$','$\alpha_u$','$y_a$','$y_a^u$','$\beta_u$','$0.5$','$\overline{\beta}$','$\overline{\beta}_u$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% clc
% clear
% Omega_D=0.1;
% K=2;
% cutnum=10000;
% rhoL=linspace(0,1/2,cutnum+2);
% 
% alpha=0.06;
% alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
% x_vec=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
% end
% [val,index]=min(abs(x_vec-1));
% y_a=rhoL(index);
% beta=1-y_a*2/3;
% 
% delta_u=(0.5-y_a)/5;
% Omega_Du=Omega_D+0.01;
% alpha_u=alpha+delta_u;
% alphaCu=neglect_quad_int_x_plus_c(K,Omega_Du,alpha_u);
% x_vec_u=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du,rhoL(i))-alphaCu;
% end
% [val,index]=min(abs(x_vec_u-1));
% y_au=rhoL(index);
% 
% delta_l=delta_u;
% alpha_l=alpha-delta_l;
% alphaCl=neglect_quad_int_x_plus_c(K,Omega_D,alpha_l);
% x_vec_l=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaCl;
% end
% [val,index]=min(abs(x_vec_l-1));
% y_al=rhoL(index);
% delta_l1=(y_a-y_al)*3/4;
% beta_l=beta+delta_l1;
% 
% 
% figure
% plot(x_vec,rhoL,'-k',x_vec_u,rhoL,'--k',x_vec_l,rhoL,'--k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[alpha_l,alpha,alpha_u,1-beta_l,1-beta,y_al,y_a,0.5,K/(K+1)],'xticklabel',{},'yticklabel',{'$\alpha_l$','$\alpha$','$\alpha_u$','$\overline{\beta}_l$','$\overline{\beta}$','$y_a^l$','$y_a$','$0.5$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% clc
% clear
% Omega_D=0.1;
% K=2;
% cutnum=10000;
% rhoH=linspace(K/(K+1),1,cutnum+2);
% 
% beta=0.1;
% betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
% x_vec=zeros(size(rhoH));
% for i=1:length(rhoH)
%     x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-betaC;
% end
% [val,index]=min(abs(x_vec));
% y_b=1-rhoH(index);
% alpha=0.5*3/4+y_b/4;
% 
% delta_u=(0.5-y_b)/7;
% Omega_Du=Omega_D-0.01;
% beta_u=beta-delta_u;
% betaCu=neglect_quad_int_x_plus_c(K,Omega_Du,1-beta_u)-1;
% x_vec_u=zeros(size(rhoH));
% for i=1:length(rhoH)
%     x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du,rhoH(i))-betaCu;
% end
% [val,index]=min(abs(x_vec_u));
% y_bu=1-rhoH(index);
% 
% delta_l=delta_u;
% beta_l=beta+delta_l;
% betaCl=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_l)-1;
% x_vec_l=zeros(size(rhoH));
% for i=1:length(rhoH)
%     x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-betaCl;
% end
% [val,index]=min(abs(x_vec_l));
% y_bl=1-rhoH(index);
% delta_l1=(alpha-y_bl)/5;
% alpha_l=alpha-delta_l1;
% 
% 
% figure
% plot(x_vec,rhoH,'-k',x_vec_u,rhoH,'--k',x_vec_l,rhoH,'--k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_b,y_bl,alpha_l,alpha,0.5,K/(K+1),1-y_bl,1-y_b,1-beta_l,1-beta,1-beta_u],'xticklabel',{},'yticklabel',{'$y_b$','$y_b^l$','$\alpha_l$','$\alpha$','$0.5$','$\overline{r}_K$','$\overline{y}_b^l$','$\overline{y}_b$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% clc
% clear
% Omega_D=0.2;
% K=2;
% cutnum=10000;
% rhoH=linspace(K/(K+1),1,cutnum+2);
% 
% beta=0.15;
% betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
% x_vec=zeros(size(rhoH));
% for i=1:length(rhoH)
%     x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-betaC;
% end
% [val,index]=min(abs(x_vec));
% y_b=1-rhoH(index);
% alpha=1*3/4+(1-y_b)/4;
% 
% delta_u=y_b/6;
% Omega_Du=Omega_D-0.01;
% beta_u=beta-delta_u;
% betaCu=neglect_quad_int_x_plus_c(K,Omega_Du,1-beta_u)-1;
% x_vec_u=zeros(size(rhoH));
% for i=1:length(rhoH)
%     x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du,rhoH(i))-betaCu;
% end
% [val,index]=min(abs(x_vec_u));
% y_bu=1-rhoH(index);
% delta_u1=y_b-y_bu;
% alpha_u=alpha+delta_u1;
% 
% delta_l=delta_u;
% beta_l=beta+delta_l;
% betaCl=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_l)-1;
% x_vec_l=zeros(size(rhoH));
% for i=1:length(rhoH)
%     x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-betaCl;
% end
% [val,index]=min(abs(x_vec_l));
% y_bl=1-rhoH(index);
% 
% 
% figure
% plot(x_vec,rhoH,'-k',x_vec_u,rhoH,'--k',x_vec_l,rhoH,'--k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,K/(K+1),1-y_b,1-y_bu,1-beta_l,1-beta,1-beta_u,alpha,alpha_u],'xticklabel',{},'yticklabel',{'$0.5$','$\overline{r}_K$','$\overline{y}_b$','$\overline{y}_b^u$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$','$\alpha$','$\alpha_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% clc
% clear
% Omega_D=0.02;
% K=20;
% cutnum=10000;
% rhoM=linspace(1/2,K/(K+1),cutnum+2);
% 
% beta=0.2;
% betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
% x_vec=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
% end
% [val,index]=min(abs(x_vec));
% y_b=1-rhoM(index);
% alpha=0.5*3/4+y_b/4;
% 
% delta_u=(0.5-y_b)/4;
% beta_u=beta-delta_u;
% betaCu=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_u)-1;
% x_vec_u=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaCu;
% end
% [val,index]=min(abs(x_vec_u));
% y_bu=1-rhoM(index);
% 
% delta_l=delta_u;
% Omega_Dl=Omega_D-0.005;
% beta_l=beta+delta_l;
% betaCl=neglect_quad_int_x_plus_c(K,Omega_Dl,1-beta_l)-1;
% x_vec_l=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl,rhoM(i))-betaCl;
% end
% [val,index]=min(abs(x_vec_l));
% y_bl=1-rhoM(index);
% delta_l1=(alpha-y_bl)/5;
% alpha_l=alpha-delta_l1;
% 
% 
% figure
% plot(x_vec,rhoM,'-k',x_vec_u,rhoM,'--k',x_vec_l,rhoM,'--k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_b,y_bl,alpha_l,alpha,0.5,1-beta_l,1-beta,1-beta_u,K/(K+1)],'xticklabel',{},'yticklabel',{'$y_b$','$y_b^l$','$\alpha_l$','$\alpha$','$0.5$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% clc
% clear
% Omega_D=0.013;
% K=20;
% cutnum=10000;
% rhoM=linspace(1/2,K/(K+1),cutnum+2);
% 
% beta=0.3;
% betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
% x_vec=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
% end
% [val,index]=min(abs(x_vec));
% y_b=1-rhoM(index);
% alpha=1/2+K/(K+1)/2;
% 
% delta_u=y_b/3;
% beta_u=beta-delta_u;
% betaCu=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_u)-1;
% x_vec_u=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaCu;
% end
% [val,index]=min(abs(x_vec_u));
% y_bu=1-rhoM(index);
% 
% delta_l=delta_u;
% Omega_Dl=Omega_D-0.001;
% beta_l=beta+delta_l;
% betaCl=neglect_quad_int_x_plus_c(K,Omega_Dl,1-beta_l)-1;
% x_vec_l=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl,rhoM(i))-betaCl;
% end
% [val,index]=min(abs(x_vec_l));
% y_bl=1-rhoM(index);
% 
% 
% figure
% plot(x_vec,rhoM,'-k',x_vec_u,rhoM,'--k',x_vec_l,rhoM,'--k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,1-beta_l,1-beta,1-beta_u,1-y_b,1-y_bu,K/(K+1),alpha],'xticklabel',{},'yticklabel',{'$0.5$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$','$\overline{y}_b$','$\overline{y}_b^u$','$\overline{r}_K$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% clc
% clear
% Omega_D=0.02;
% K=20;
% cutnum=10000;
% rhoM=linspace(1/2,K/(K+1),cutnum+2);
% 
% beta=0.58;
% betaC=neglect_quad_int_x_plus_c(K,Omega_D,0.5)-1;
% x_vec=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
% end
% [val,index]=min(abs(x_vec));
% y_b=1-rhoM(index);
% alpha=0.5/2+y_b/2;
% 
% delta_u=(0.5-y_b)/3;
% beta_u=0.5-delta_u;
% betaCu=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_u)-1;
% x_vec_u=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaCu;
% end
% [val,index]=min(abs(x_vec_u));
% y_bu=1-rhoM(index);
% 
% Omega_Dl=Omega_D-0.007;
% betaCl=neglect_quad_int_x_plus_c(K,Omega_Dl,0.5)-1;
% x_vec_l=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl,rhoM(i))-betaCl;
% end
% [val,index]=min(abs(x_vec_l));
% y_bl=1-rhoM(index);
% delta_l1=(alpha-y_bl)/3;
% beta_l=beta+delta_l1;
% delta_l2=delta_l1;
% alpha_l=alpha-delta_l2;
% 
% 
% figure
% plot(x_vec,rhoM,'-k',x_vec_u,rhoM,'--k',x_vec_l,rhoM-delta_l1,'--k',x_vec_l,rhoM,':k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_b,y_bl,y_bl+delta_l1,alpha_l,alpha,1-beta_l,1-beta,0.5-delta_l1,0.5,1-beta_u,1-y_bl-delta_l1,1-y_bl,1-y_b,K/(K+1)],'xticklabel',{},'yticklabel',{'$y_b$','$y_b^l$','$y_b^l+\delta_{l,1}$','$\alpha_l$','$\alpha$','$\overline{\beta}_l$','$\overline{\beta}$','$0.5-\delta_{l,1}$','$0.5$','$\overline{\beta}_u$','$\overline{y}_b^l-\delta_{l,1}$','$\overline{y}_b^l$','$\overline{y}_b$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% axis([0,1,0,1])

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc
clear
Omega_D=0.01;
K=20;
cutnum=10000;
rhoM=linspace(1/2,K/(K+1),cutnum+2);

beta=0.75;
betaC=neglect_quad_int_x_plus_c(K,Omega_D,0.5)-1;
x_vec=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
end
[val,index]=min(abs(x_vec));
y_b=1-rhoM(index);
alpha=1/2+K/(K+1)/2;

delta_u=1.1*y_b;
beta_u=0.5-delta_u;
betaCu=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_u)-1;
x_vec_u=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaCu;
end
[val,index]=min(abs(x_vec_u));
y_bu=1-rhoM(index);

Omega_Dl=Omega_D-0.005;
betaCl=neglect_quad_int_x_plus_c(K,Omega_Dl,0.5)-1;
x_vec_l=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl,rhoM(i))-betaCl;
end
[val,index]=min(abs(x_vec_l));
y_bl=1-rhoM(index);
delta_l1=(0.5-y_bl)/3;
beta_l=beta+delta_l1;


figure
plot(x_vec,rhoM,'-k',x_vec_u,rhoM,'--k',x_vec_l,rhoM-delta_l1,'--k',x_vec_l,rhoM,':k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1-beta_l,1-beta,0.5-delta_l1,0.5,1-y_bl-delta_l1,1-y_bl,1-y_b,1-beta_u,1-y_bu,K/(K+1),alpha],'xticklabel',{},'yticklabel',{'$\overline{\beta}_l=\overline{\beta}-\delta_{l,1}$','$\overline{\beta}$','$0.5-\delta_{l,1}$','$0.5$','$\overline{y}_b^l-\delta_{l,1}$','$\overline{y}_b^l$','$\overline{y}_b$','$\overline{\beta}_u$','$\overline{y}_b^u$','$\overline{r}_K$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])