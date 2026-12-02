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
% plot(x_vec,rhoL,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec_u,rhoL,x_vec_l,rhoL);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[alpha_l,alpha,alpha_u,K/(K+1)],'yticklabel',{'$\alpha_l$','$\alpha$','$\alpha_u$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_a,y_au,beta_u,0.5,1-beta,1-beta_u],'yticklabel',{'$y_a$','$y_a^u$','$\beta_u$','$0.5$','$\overline{\beta}$','$\overline{\beta}_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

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
% plot(x_vec,rhoL,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec_u,rhoL,x_vec_l,rhoL);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[alpha_l,alpha,alpha_u,K/(K+1)],'yticklabel',{'$\alpha_l$','$\alpha$','$\alpha_u$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1-beta_l,1-beta,y_al,y_a,0.5],'yticklabel',{'$\overline{\beta}_l$','$\overline{\beta}$','$y_a^l$','$y_a$','$0.5$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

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
% plot(x_vec,rhoH,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec_u,rhoH,x_vec_l,rhoH);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_b,y_bl,alpha_l,alpha,K/(K+1),1-y_bl,1-y_b],'yticklabel',{'$y_b$','$y_b^l$','$\alpha_l$','$\alpha$','$\overline{r}_K$','$\overline{y}_b^l$','$\overline{y}_b$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,1-beta_l,1-beta,1-beta_u],'yticklabel',{'$0.5$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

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
% plot(x_vec,rhoH,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec_u,rhoH,x_vec_l,rhoH);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[K/(K+1),1-y_b,1-y_bu,alpha,alpha_u],'yticklabel',{'$\overline{r}_K$','$\overline{y}_b$','$\overline{y}_b^u$','$\alpha$','$\alpha_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,1-beta_l,1-beta,1-beta_u],'yticklabel',{'$0.5$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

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
% plot(x_vec,rhoM,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec_u,rhoM,x_vec_l,rhoM);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_b,y_bl,alpha_l,alpha,1-y_bl,1-y_b,K/(K+1)],'yticklabel',{'$y_b$','$y_b^l$','$\alpha_l$','$\alpha$','$\overline{y}_b^l$','$\overline{y}_b$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,1-beta_l,1-beta,1-beta_u],'yticklabel',{'$0.5$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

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
% plot(x_vec,rhoM,'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec_u,rhoM,x_vec_l,rhoM);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1-y_b,1-y_bu,K/(K+1),alpha],'yticklabel',{'$\overline{y}_b$','$\overline{y}_b^u$','$\overline{r}_K$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,1-beta_l,1-beta,1-beta_u],'yticklabel',{'$0.5$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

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
% plot(x_vec,rhoM,'-k',x_vec_l,rhoM,':k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec_u,rhoM,x_vec_l,rhoM-delta_l1);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_b,y_bl,y_bl+delta_l1,alpha_l,alpha,1-y_bl-delta_l1,1-y_bl,1-y_b,K/(K+1)],'yticklabel',{'$y_b$','$y_b^l$','$y_b^l+\delta_{l,1}$','$\alpha_l$','$\alpha$','$\overline{y}_b^l-\delta_{l,1}$','$\overline{y}_b^l$','$\overline{y}_b$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1-beta_l,1-beta,0.5-delta_l1,0.5,1-beta_u],'yticklabel',{'$\overline{\beta}_l$','$\overline{\beta}$','$0.5-\delta_{l,1}$','$0.5$','$\overline{\beta}_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% clc
% clear
% Omega_D=0.01;
% K=20;
% cutnum=10000;
% rhoM=linspace(1/2,K/(K+1),cutnum+2);
% 
% beta=0.75;
% betaC=neglect_quad_int_x_plus_c(K,Omega_D,0.5)-1;
% x_vec=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
% end
% [val,index]=min(abs(x_vec));
% y_b=1-rhoM(index);
% alpha=1/2+K/(K+1)/2;
% 
% delta_u=y_b;
% beta_u=0.5-delta_u;
% betaCu=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_u)-1;
% x_vec_u=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaCu;
% end
% [val,index]=min(abs(x_vec_u));
% y_bu=1-rhoM(index);
% 
% Omega_Dl=Omega_D-0.005;
% betaCl=neglect_quad_int_x_plus_c(K,Omega_Dl,0.5)-1;
% x_vec_l=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl,rhoM(i))-betaCl;
% end
% [val,index]=min(abs(x_vec_l));
% y_bl=1-rhoM(index);
% delta_l1=(0.5-y_bl)/3;
% beta_l=beta+delta_l1;
% 
% 
% figure
% plot(x_vec,rhoM,'-k',x_vec_l,rhoM,':k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec_u,rhoM,x_vec_l,rhoM-delta_l1);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1-y_bl-delta_l1,1-y_bl,1-y_b,1-y_bu,K/(K+1),alpha],'yticklabel',{'$\overline{y}_b^l-\delta_{l,1}$','$\overline{y}_b^l$','$\overline{y}_b$','$\overline{y}_b^u$','$\overline{r}_K$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1-beta_l,1-beta,0.5-delta_l1,0.5,1-beta_u],'yticklabel',{'$\overline{\beta}_l$','$\overline{\beta}$','$0.5-\delta_{l,1}$','$0.5$','$\overline{\beta}_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% clc
% clear
% Omega_D=0.3;
% K=1.5;
% cutnum=10000;
% rhoL=linspace(0,0.5,cutnum+2);
% rhoH=linspace(K/(K+1),1,cutnum+2);
% 
% x_d=0.5;
% y_d=1/(K+1)-0.1;
% leftC=neglect_quad_int_x_plus_c(K,Omega_D,y_d)-0.5;
% x_vec_left=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec_left(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftC;
% end
% [val,index]=min(abs(x_vec_left));
% alpha=rhoL(index);
% [val,index]=min(abs(x_vec_left-1));
% y_a=rhoL(index);
% [val,index_left]=min(abs(x_vec_left-x_d));
% rightC=neglect_quad_int_x_plus_c(K,Omega_D,1-y_d)-0.5;
% x_vec_right=zeros(size(rhoH));
% for i=1:length(rhoH)
%     x_vec_right(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-rightC;
% end
% [val,index]=min(abs(x_vec_right));
% y_b=1-rhoH(index);
% [val,index]=min(abs(x_vec_right-1));
% beta=1-rhoH(index);
% [val,index_right]=min(abs(x_vec_right-x_d));
% 
% delta_u=0.15;
% x_du=x_d-delta_u;
% [val,index_left_u]=min(abs(x_vec_left-x_du));
% y_du1_tape=rhoL(index_left_u);
% [val,index_right_u]=min(abs(x_vec_right-x_du));
% y_du2_tape=1-rhoH(index_right_u);
% delta_u1=(y_du2_tape-y_du1_tape)*5/11;
% y_du1=y_du1_tape+delta_u1;
% y_du2=y_du2_tape-delta_u1;
% Omega_Du1=Omega_D+0.03;
% leftCu0=neglect_quad_int_x_plus_c(K,Omega_D,y_du1)-x_du;
% leftCu=neglect_quad_int_x_plus_c(K,Omega_Du1,y_du1)-x_du;
% x_vec_left_u0=zeros(size(rhoL));
% x_vec_left_u=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec_left_u0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftCu0;
%     x_vec_left_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du1,rhoL(i))-leftCu;
% end
% [val,index]=min(abs(x_vec_left_u));
% alpha_u=rhoL(index);
% [val,index_left_u0]=min(abs(x_vec_left_u0-x_du));
% [val,index_left_u]=min(abs(x_vec_left_u-x_du));
% Omega_Du2=Omega_D-0.05;
% rightCu0=neglect_quad_int_x_plus_c(K,Omega_D,1-y_du2)-x_du;
% rightCu=neglect_quad_int_x_plus_c(K,Omega_Du2,1-y_du2)-x_du;
% x_vec_right_u0=zeros(size(rhoH));
% x_vec_right_u=zeros(size(rhoH));
% for i=1:length(rhoH)
%     x_vec_right_u0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-rightCu0;
%     x_vec_right_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du2,rhoH(i))-rightCu;
% end
% [val,index]=min(abs(x_vec_right_u-1));
% beta_u=1-rhoH(index);
% [val,index_right_u0]=min(abs(x_vec_right_u0-x_du));
% [val,index_right_u]=min(abs(x_vec_right_u-x_du));
% 
% delta_l=0.15;
% x_dl=x_d+delta_l;
% [val,index_left_l]=min(abs(x_vec_left-x_dl));
% y_dl1_tape=rhoL(index_left_l);
% [val,index_right_l]=min(abs(x_vec_right-x_dl));
% y_dl2_tape=1-rhoH(index_right_l);
% delta_l1=(y_dl1_tape-y_dl2_tape)*5/11;
% y_dl1=y_dl1_tape-delta_l1;
% y_dl2=y_dl2_tape+delta_l1;
% Omega_Dl1=Omega_D-0.02;
% leftCl0=neglect_quad_int_x_plus_c(K,Omega_D,y_dl1)-x_dl;
% leftCl=neglect_quad_int_x_plus_c(K,Omega_Dl1,y_dl1)-x_dl;
% x_vec_left_l0=zeros(size(rhoL));
% x_vec_left_l=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec_left_l0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftCl0;
%     x_vec_left_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl1,rhoL(i))-leftCl;
% end
% [val,index]=min(abs(x_vec_left_l));
% alpha_l=rhoL(index);
% [val,index_left_l0]=min(abs(x_vec_left_l0-x_dl));
% [val,index_left_l]=min(abs(x_vec_left_l-x_dl));
% rightCl=neglect_quad_int_x_plus_c(K,Omega_D,1-y_dl2)-x_dl;
% x_vec_right_l=zeros(size(rhoH));
% for i=1:length(rhoH)
%     x_vec_right_l(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-rightCl;
% end
% [val,index]=min(abs(x_vec_right_l-1));
% beta_l=1-rhoH(index);
% [val,index_right_l]=min(abs(x_vec_right_l-x_dl));
% 
% 
% figure
% plot(x_vec_left(1:index_left),rhoL(1:index_left),'-k',x_vec_right(index_right:end),rhoH(index_right:end),'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_du,x_du],[y_du1,1-y_du2],'--k',x_vec_left_u0(1:index_left_u0),rhoL(1:index_left_u0),':k',x_vec_right_u0(index_right_u0:end),rhoH(index_right_u0:end),':k',x_vec_left_l(1:index_left_l),rhoL(1:index_left_l),'--k',x_vec_left_l0(1:index_left_l0),rhoL(1:index_left_l0),':k',x_vec_right_l(index_right_l:end),rhoH(index_right_l:end),'--k',[x_dl,x_dl],[y_dl1,1-y_dl2],'--k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec_left_u(1:index_left_u),rhoL(1:index_left_u),x_vec_right_u(index_right_u:end),rhoH(index_right_u:end));
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[x_du,x_d,x_dl],'ytick',[alpha_l,alpha,alpha_u,y_du1,y_dl1,0.5,K/(K+1),1-y_dl2,1-y_du2],'xticklabel',{'$x_d^u$','$x_d$','$x_d^l$'},'yticklabel',{'$\alpha_l$','$\alpha$','$\alpha_u$','$y_d^{u,a}$','$y_d^{l,a}$','$0.5$','$\overline{r}_K$','$\overline{y}_d^{l,b}$','$\overline{y}_d^{u,b}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_d,1-y_d,1-beta_l,1-beta,1-beta_u],'yticklabel',{'$y_d$','$\overline{y}_d$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% clc
% clear
% Omega_D=0.11;
% K=3.5;
% cutnum=10000;
% rhoL=linspace(0,0.5,cutnum+2);
% rhoM=linspace(0.5,K/(K+1),cutnum+2);
% 
% x_d=0.5;
% y_d=1/(K+1)+0.06;
% leftC=neglect_quad_int_x_plus_c(K,Omega_D,y_d)-0.5;
% x_vec_left=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec_left(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftC;
% end
% [val,index]=min(abs(x_vec_left));
% alpha=rhoL(index);
% [val,index]=min(abs(x_vec_left-1));
% y_a=rhoL(index);
% [val,index_left]=min(abs(x_vec_left-x_d));
% rightC=neglect_quad_int_x_plus_c(K,Omega_D,1-y_d)-0.5;
% x_vec_right=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec_right(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-rightC;
% end
% [val,index]=min(abs(x_vec_right));
% y_b=1-rhoM(index);
% [val,index]=min(abs(x_vec_right-1));
% beta=1-rhoM(index);
% [val,index_right]=min(abs(x_vec_right-x_d));
% 
% delta_u=0.15;
% x_du=x_d-delta_u;
% [val,index_left_u]=min(abs(x_vec_left-x_du));
% y_du1_tape=rhoL(index_left_u);
% [val,index_right_u]=min(abs(x_vec_right-x_du));
% y_du2_tape=1-rhoM(index_right_u);
% delta_u1=(y_du2_tape-y_du1_tape)*5/11;
% y_du1=y_du1_tape+delta_u1;
% y_du2=y_du2_tape-delta_u1;
% Omega_Du1=Omega_D+0.006;
% leftCu0=neglect_quad_int_x_plus_c(K,Omega_D,y_du1)-x_du;
% leftCu=neglect_quad_int_x_plus_c(K,Omega_Du1,y_du1)-x_du;
% x_vec_left_u0=zeros(size(rhoL));
% x_vec_left_u=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec_left_u0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftCu0;
%     x_vec_left_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du1,rhoL(i))-leftCu;
% end
% [val,index]=min(abs(x_vec_left_u));
% alpha_u=rhoL(index);
% [val,index_left_u0]=min(abs(x_vec_left_u0-x_du));
% [val,index_left_u]=min(abs(x_vec_left_u-x_du));
% rightCu=neglect_quad_int_x_plus_c(K,Omega_D,1-y_du2)-x_du;
% x_vec_right_u=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec_right_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-rightCu;
% end
% [val,index]=min(abs(x_vec_right_u-1));
% beta_u=1-rhoM(index);
% [val,index_right_u]=min(abs(x_vec_right_u-x_du));
% 
% delta_l=0.15;
% x_dl=x_d+delta_l;
% [val,index_left_l]=min(abs(x_vec_left-x_dl));
% y_dl1_tape=rhoL(index_left_l);
% [val,index_right_l]=min(abs(x_vec_right-x_dl));
% y_dl2_tape=1-rhoM(index_right_l);
% delta_l1=(y_dl1_tape-y_dl2_tape)*5/11;
% y_dl1=y_dl1_tape-delta_l1;
% y_dl2=y_dl2_tape+delta_l1;
% Omega_Dl1=Omega_D-0.004;
% leftCl0=neglect_quad_int_x_plus_c(K,Omega_D,y_dl1)-x_dl;
% leftCl=neglect_quad_int_x_plus_c(K,Omega_Dl1,y_dl1)-x_dl;
% x_vec_left_l0=zeros(size(rhoL));
% x_vec_left_l=zeros(size(rhoL));
% for i=1:length(rhoL)
%     x_vec_left_l0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftCl0;
%     x_vec_left_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl1,rhoL(i))-leftCl;
% end
% [val,index]=min(abs(x_vec_left_l));
% alpha_l=rhoL(index);
% [val,index_left_l0]=min(abs(x_vec_left_l0-x_dl));
% [val,index_left_l]=min(abs(x_vec_left_l-x_dl));
% Omega_Dl2=Omega_D-0.02;
% rightCl0=neglect_quad_int_x_plus_c(K,Omega_D,1-y_dl2)-x_dl;
% rightCl=neglect_quad_int_x_plus_c(K,Omega_Dl2,1-y_dl2)-x_dl;
% x_vec_right_l0=zeros(size(rhoM));
% x_vec_right_l=zeros(size(rhoM));
% for i=1:length(rhoM)
%     x_vec_right_l0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-rightCl0;
%     x_vec_right_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl2,rhoM(i))-rightCl;
% end
% [val,index]=min(abs(x_vec_right_l-1));
% beta_l=1-rhoM(index);
% [val,index_right_l0]=min(abs(x_vec_right_l0-x_dl));
% [val,index_right_l]=min(abs(x_vec_right_l-x_dl));
% 
% 
% figure
% plot(x_vec_left(1:index_left),rhoL(1:index_left),'-k',x_vec_right(1:index_right),rhoM(1:index_right),'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_du,x_du],[y_du1,1-y_du2],'--k',x_vec_left_u0(1:index_left_u0),rhoL(1:index_left_u0),':k',x_vec_left_l(1:index_left_l),rhoL(1:index_left_l),'--k',x_vec_left_l0(1:index_left_l0),rhoL(1:index_left_l0),':k',x_vec_right_l(1:index_right_l),rhoM(1:index_right_l),'--k',x_vec_right_l0(1:index_right_l0),rhoM(1:index_right_l0),':k',[x_dl,x_dl],[y_dl1,1-y_dl2],'--k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec_left_u(1:index_left_u),rhoL(1:index_left_u),x_vec_right_u(1:index_right_u),rhoM(1:index_right_u));
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[x_du,x_d,x_dl],'ytick',[alpha_l,alpha_u,y_du1,y_d,y_dl1,0.5,1-beta,1-y_d,1-y_du2],'xticklabel',{'$x_d^u$','$x_d$','$x_d^l$'},'yticklabel',{'$\alpha_l$','$\alpha_u$','$y_d^{u,a}$','$y_d$','$y_d^{l,a}$','$0.5$','$\overline{\beta}$','$\overline{y}_d$','$\overline{y}_d^{u,b}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[alpha,1-beta_l,1-y_dl2,1-beta_u,K/(K+1)],'yticklabel',{'$\alpha$','$\overline{\beta}_l$','$\overline{y}_d^{l,b}$','$\overline{\beta}_u$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc
clear
Omega_D=0.11;
K=3.5;
cutnum=10000;
rhoL=linspace(0,0.5,cutnum+2);
rhoM=linspace(0.5,K/(K+1),cutnum+2);

rightC=neglect_quad_int_x_plus_c(K,Omega_D,0.5)-1;
x_vec_right=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_right(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-rightC;
end
[val,index]=min(abs(x_vec_right));
y_b=1-rhoM(index);
x_d=0.5;
[val,index_right]=min(abs(x_vec_right-x_d));
y_d=1-rhoM(index_right);
leftC=neglect_quad_int_x_plus_c(K,Omega_D,y_d)-x_d;
x_vec_left=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_left(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftC;
end
[val,index]=min(abs(x_vec_left));
alpha=rhoL(index);
[val,index]=min(abs(x_vec_left-1));
y_a=rhoL(index);
[val,index_left]=min(abs(x_vec_left-x_d));
beta=0.8;

delta_u=0.15;
x_du=x_d-delta_u;
[val,index_left_u]=min(abs(x_vec_left-x_du));
y_du1_tape=rhoL(index_left_u);
[val,index_right_u]=min(abs(x_vec_right-x_du));
y_du2_tape=1-rhoM(index_right_u);
delta_u1=(y_du2_tape-y_du1_tape)*5/11;
y_du1=y_du1_tape+delta_u1;
y_du2=y_du2_tape-delta_u1;
Omega_Du1=Omega_D+0.006;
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
rightCu=neglect_quad_int_x_plus_c(K,Omega_D,1-y_du2)-x_du;
x_vec_right_u=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_right_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-rightCu;
end
[val,index]=min(abs(x_vec_right_u-1));
beta_u=1-rhoM(index);
[val,index_right_u]=min(abs(x_vec_right_u-x_du));

delta_l=0.15;
x_dl=x_d+delta_l;
[val,index_left_l]=min(abs(x_vec_left-x_dl));
y_dl1_tape=rhoL(index_left_l);
[val,index_right_l]=min(abs(x_vec_right-x_dl));
y_dl2_tape=1-rhoM(index_right_l);
Omega_Dl2=Omega_D-0.05;
rightCl=neglect_quad_int_x_plus_c(K,Omega_Dl2,0.5)-1;
x_vec_right_l=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_right_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl2,rhoM(i))-rightCl;
end
[val,index_right_l]=min(abs(x_vec_right_l-x_dl));
y_dl2=1-rhoM(index_right_l);
delta_l1=y_dl2-y_dl2_tape;
y_dl1=y_dl1_tape-delta_l1;
delta_l2=(y_dl1-y_dl2)*2/3;
beta_l=beta+delta_l2;
Omega_Dl1=Omega_D-0.003;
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



figure
plot(x_vec_left(1:index_left),rhoL(1:index_left),'-k',x_vec_right(1:index_right),rhoM(1:index_right),'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_du,x_du],[y_du1,1-y_du2],'--k',x_vec_left_u0(1:index_left_u0),rhoL(1:index_left_u0),':k',x_vec_left_l(1:index_left_l),rhoL(1:index_left_l),'--k',x_vec_left_l0(1:index_left_l0),rhoL(1:index_left_l0),':k',x_vec_right_l(1:index_right_l),rhoM(1:index_right_l)-delta_l2,'--k',[x_dl,x_dl],[y_dl1,1-y_dl2-delta_l2],'--k',x_vec_right_l(1:index_right_l),rhoM(1:index_right_l),':k',[x_dl,x_dl],[1-y_dl2-delta_l2,1-y_dl2],':k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
hold on
[hAx,hLine1,hLine2]=plotyy(x_vec_left_u(1:index_left_u),rhoL(1:index_left_u),x_vec_right_u(1:index_right_u),rhoM(1:index_right_u));
set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[x_du,x_d,x_dl],'ytick',[alpha_l,alpha_u,1-beta_l,y_du1,y_d,y_dl1,0.5,1-y_dl2-delta_l2,1-y_d,1-y_du2],'xticklabel',{'$x_d^u$','$x_d$','$x_d^l$'},'yticklabel',{'$\alpha_l$','$\alpha_u$','$\overline{\beta}_l$','$y_d^{u,a}$','$y_d$','$y_d^{l,a}$','$0.5$','$\overline{y}_d^{l,b}-\delta_{l,2}$','$\overline{y}_d$','$\overline{y}_d^{u,b}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[alpha,1-beta,0.5-delta_l2,1-y_dl2,1-beta_u,K/(K+1)],'yticklabel',{'$\alpha$','$\overline{\beta}$','$0.5-\delta_{l,2}$','$\overline{y}_d^{l,b}$','$\overline{\beta}_u$','$\overline{r}_K$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
xlim=get(hAx(1),'xlim');
ylim=get(hAx(1),'ylim');
line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');


