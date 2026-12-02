% clc
% clear
% Omega=5/8;
% alpha=1/32;
% beta=1/32;
% delta=0.1;
% diff_Omega=0.04;
% Omega_u=Omega-diff_Omega;
% Omega_l=Omega-diff_Omega;
% x_d=(Omega+beta-alpha)/(2*Omega);
% y_d=(Omega+beta+alpha)/2;
% 
% x_vec=linspace(0,1,1000);
% x_du=x_d-delta;
% x_tu=x_d-delta/2;
% w_u=zeros(size(x_vec));
% v_u=zeros(size(x_vec));
% right_num=0;
% v_u2=zeros(size(x_vec));
% for i=1:length(x_vec)
%     if x_vec(i)<=x_du
%         w_u(i)=y_d;
%     else
%         w_u(i)=1-y_d;
%     end
%     if x_vec(i)<=x_tu
%         v_u(i)=Omega*(x_vec(i)-x_tu);
%     else
%         v_u(i)=Omega_u*(x_vec(i)-x_tu);
%         right_num=right_num+1;
%         v_u2(i)=Omega*(x_vec(i)-x_tu);
%     end
% end
% hatrho_u=w_u+v_u;
% v_u2=v_u2(end-right_num+1:end);
% 
% 
% x_dl=x_d+delta;
% x_tl=x_d+delta/2;
% w_l=zeros(size(x_vec));
% v_l=zeros(size(x_vec));
% left_num=0;
% v_l2=zeros(size(x_vec));
% for i=1:length(x_vec)
%     if x_vec(i)<=x_dl
%         w_l(i)=y_d;
%     else
%         w_l(i)=1-y_d;
%     end
%     if x_vec(i)<=x_tl
%         v_l(i)=Omega_l*(x_vec(i)-x_tl);
%         left_num=left_num+1;
%         v_l2(i)=Omega*(x_vec(i)-x_tl);
%     else
%         v_l(i)=Omega*(x_vec(i)-x_tl);
%     end
% end
% hatrho_l=w_l+v_l;
% v_l2=v_l2(1:left_num);
% 
% 
% figure
% plot([0,x_d],[alpha,y_d],'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_d,1],[1-y_d,1-beta],'-k',x_vec(end-right_num+1:end),v_u2+1-y_d,':k',x_vec(1:left_num),v_l2+y_d,':k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec,hatrho_u,x_vec,hatrho_l);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[x_du,x_tu,x_d,x_tl,x_dl],'ytick',[alpha,y_d,0.5,1-y_d],'xticklabel',{'$x_d^u$','$x_t^u$','$x_d$','$x_t^l$','$x_d^l$'},'yticklabel',{'$\alpha$','$y_d$','$0.5$','$\overline{y}_d$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',1-beta,'yticklabel',{'$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


% clc
% clear
% Omega=1;
% alpha=1/8;
% beta=1/8;
% x_p=(0.5-alpha)/Omega;
% x_q=1-(0.5-beta)/Omega;
% delta=3/32;
% Omega_u=Omega-0.08;
% Omega_l=Omega-0.08;
% C_u=40;
% C_l=40;
% 
% x_vec=linspace(0,1,1000);
% y_u=0.5+delta;
% z_u=0.5+delta/2;
% x_1u=-sqrt(delta/(2*C_u))+x_q;
% x_2u=Omega_u/(2*C_u)+x_q;
% q_2u=z_u+C_u*(x_2u-x_q)^2;
% x_2u2=Omega/(2*C_u)+x_q;
% q_2u2=z_u+C_u*(x_2u2-x_q)^2;
% phi_u=zeros(size(x_vec));
% right_num=0;
% phi_u2=zeros(size(x_vec));
% for i=1:length(x_vec)
%     if x_vec(i)<=x_p
%         phi_u(i)=y_u+Omega*(x_vec(i)-x_p);
%     else if x_vec(i)<=x_1u
%             phi_u(i)=y_u;
%         else if x_vec(i)<=x_2u
%                 phi_u(i)=z_u+C_u*(x_vec(i)-x_q)^2;
%             else if x_vec(i)<=x_2u2
%                     phi_u(i)=q_2u+Omega_u*(x_vec(i)-x_2u);
%                     right_num=right_num+1;
%                     phi_u2(i)=z_u+C_u*(x_vec(i)-x_q)^2;
%                 else
%                     phi_u(i)=q_2u+Omega_u*(x_vec(i)-x_2u);
%                     right_num=right_num+1;
%                     phi_u2(i)=q_2u2+Omega*(x_vec(i)-x_2u2);
%                 end
%             end
%         end
%     end
% end
% phi_u2=phi_u2(end-right_num+1:end);
% 
% 
% y_l=0.5-delta;
% z_l=0.5-delta/2;
% x_1l=sqrt(delta/(2*C_l))+x_p;
% x_2l=-Omega_u/(2*C_l)+x_p;
% q_2l=z_l-C_l*(x_2l-x_p)^2;
% x_2l2=-Omega/(2*C_l)+x_p;
% q_2l2=z_l-C_l*(x_2l2-x_p)^2;
% phi_l=zeros(size(x_vec));
% left_num=0;
% phi_l2=zeros(size(x_vec));
% for i=1:length(x_vec)
%     if x_vec(i)>=x_q
%         phi_l(i)=y_l+Omega*(x_vec(i)-x_q);
%     else if x_vec(i)>=x_1l
%             phi_l(i)=y_l;
%         else if x_vec(i)>=x_2l
%                 phi_l(i)=z_l-C_l*(x_vec(i)-x_p)^2;
%             else if x_vec(i)>=x_2l2
%                     phi_l(i)=q_2l+Omega_l*(x_vec(i)-x_2l);
%                     left_num=left_num+1;
%                     phi_l2(i)=z_l-C_l*(x_vec(i)-x_p)^2;
%                 else
%                     phi_l(i)=q_2l+Omega_l*(x_vec(i)-x_2l);
%                     left_num=left_num+1;
%                     phi_l2(i)=q_2l2+Omega*(x_vec(i)-x_2l2);
%                 end
%             end
%         end
%     end
% end
% phi_l2=phi_l2(1:left_num);
% 
% 
% 
% 
% figure
% plot([0,x_p],[alpha,0.5],'-k',[x_p,x_q],[0.5,0.5],'-k',[x_q,1],[0.5,1-beta],'-k',x_vec(end-right_num+1:end),phi_u2,':k',x_vec(1:left_num),phi_l2,':k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec,phi_u,x_vec,phi_l);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[x_2l,x_p,x_1l,x_1u,x_q,x_2u],'ytick',[alpha,y_l,z_l,0.5,z_u,y_u],'xticklabel',{'$x_2^l$','','$x_1^l$','$x_1^u$','','$x_2^u$'},'yticklabel',{'$\alpha$','$y_l$','$z_l$','$0.5$','$z_u$','$y_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',1-beta,'yticklabel',{'$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% clc
% clear
% Omega=1;
% alpha=3/4;
% beta=1/8;
% x_q=1-(0.5-beta)/Omega;
% delta=3/32;
% Omega_u=Omega-0.08;
% C_u=40;
% 
% 
% x_vec=linspace(0,1,1000);
% y_u=0.5+delta;
% z_u=0.5+delta/2;
% x_1u=-sqrt(delta/(2*C_u))+x_q;
% x_2u=Omega_u/(2*C_u)+x_q;
% q_2u=z_u+C_u*(x_2u-x_q)^2;
% x_2u2=Omega/(2*C_u)+x_q;
% q_2u2=z_u+C_u*(x_2u2-x_q)^2;
% phi_u=zeros(size(x_vec));
% right_num=0;
% phi_u2=zeros(size(x_vec));
% for i=1:length(x_vec)
%     if x_vec(i)<=x_1u
%         phi_u(i)=y_u;
%     else if x_vec(i)<=x_2u
%             phi_u(i)=z_u+C_u*(x_vec(i)-x_q)^2;
%         else if x_vec(i)<=x_2u2
%                 phi_u(i)=q_2u+Omega_u*(x_vec(i)-x_2u);
%                 right_num=right_num+1;
%                 phi_u2(i)=z_u+C_u*(x_vec(i)-x_q)^2;
%             else
%                 phi_u(i)=q_2u+Omega_u*(x_vec(i)-x_2u);
%                 right_num=right_num+1;
%                 phi_u2(i)=q_2u2+Omega*(x_vec(i)-x_2u2);
%             end
%         end
%     end
% end
% phi_u2=phi_u2(end-right_num+1:end);
% 
% 
% y_l=0.5-delta;
% phi_l=zeros(size(x_vec));
% for i=1:length(x_vec)
%     if x_vec(i)<=x_q
%         phi_l(i)=y_l;
%     else 
%         phi_l(i)=y_l+Omega*(x_vec(i)-x_q);
%     end
% end
% 
% 
% figure
% plot([0,x_q],[0.5,0.5],'-k',[x_q,1],[0.5,1-beta],'-k',x_vec(end-right_num+1:end),phi_u2,':k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_l,0.5,z_u,y_u,alpha,1-beta],'xticklabel',{'$x_1^u$','','$x_2^u$'},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy(x_vec,phi_u,x_vec,phi_l);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[x_1u,x_q,x_2u],'ytick',[y_l,0.5,z_u,y_u,alpha],'xticklabel',{'$x_1^u$','','$x_2^u$'},'yticklabel',{'$y_l$','$0.5$','$z_u$','$y_u$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',1-beta,'yticklabel',{'$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% clc
% clear
% Omega=1/4;
% alpha=7/16;
% beta=1/8;
% y_b=beta+Omega;
% delta=1/16;
% 
% 
% figure
% plot([0,1],[1-beta-Omega,1-beta],'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy([0,1],[1-beta-Omega,1-beta],[0,1],[1-beta-Omega+delta,1-beta+delta]);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',alpha,'yticklabel',{'$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,1-beta,1-beta+delta],'yticklabel',{'$0.5$','$\overline{\beta}$','$\overline{\beta}_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

%%%%%%%%%%%%%%%%%%%%%%%%%%%

% clc
% clear
% Omega=1/4;
% alpha=3/4;
% beta=1/8;
% y_b=beta+Omega;
% delta=1/16;
% 
% 
% figure
% plot([0,1],[1-beta-Omega,1-beta],'-k','LineWidth',2,'MarkerSize',8)
% set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
% hold on
% [hAx,hLine1,hLine2]=plotyy([0,1],[1-beta-Omega,1-beta],[0,1],[1-beta-Omega-delta,1-beta-delta]);
% set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
% set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',alpha,'yticklabel',{'$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
% set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,1-beta-delta,1-beta],'yticklabel',{'$0.5$','$\overline{\beta}_l$','$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
% xlim=get(hAx(1),'xlim');
% ylim=get(hAx(1),'ylim');
% line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc
clear
Omega=1/4;
alpha=3/4;
beta=3/4;
delta=1/16;

figure
plot([0,1],[0.5,0.5],'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
hold on
[hAx,hLine1,hLine2]=plotyy([0,1],[0.5+delta,0.5+delta],[0,1],[0.5-delta,0.5-delta]);
set(hLine1,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5-delta,alpha],'yticklabel',{'$y_l$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1-beta,0.5,0.5+delta],'yticklabel',{'$\overline{\beta}$','$0.5$','$y_u$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
xlim=get(hAx(1),'xlim');
ylim=get(hAx(1),'ylim');
line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');