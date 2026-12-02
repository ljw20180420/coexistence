clc
clear
Omega=1/4;
alpha=1/4;
beta=1/8;
x_d=(Omega+beta-alpha)/(2*Omega);
y_d=(Omega+beta+alpha)/2;
y_b=beta+Omega;
figure
plot([0,x_d],[alpha,y_d],'-k',[x_d,x_d],[y_d,1-y_d],'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
hold on
[hAx,hLine1,hLine2]=plotyy([x_d,1],[1-y_d,1-beta],[0,x_d],[1-y_b,1-y_d]);
set(hLine1,'LineStyle','-','LineWidth',2,'MarkerSize',8,'Color','k')
set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',x_d,'ytick',[alpha,y_b,0.5,1-y_b],'xticklabel',{'$x_d$'},'yticklabel',{'$\alpha$','$y_b$','$0.5$','$\overline{y}_b$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[beta,1-beta],'yticklabel',{'$\beta$','$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
xlim=get(hAx(1),'xlim');
ylim=get(hAx(1),'ylim');
line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

clc
clear
Omega=1/4;
alpha=7/16;
beta=1/8;
y_b=beta+Omega;
figure
plot([0,1],[1-beta-Omega,1-beta],'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
hold on
[hAx,hLine1,hLine2]=plotyy([0,1],[1-beta-Omega,1-beta],[0,1],[1-beta-Omega,1-beta]);
set(hLine1,'LineStyle','-','LineWidth',2,'MarkerSize',8,'Color','k')
set(hLine2,'LineStyle','-','LineWidth',2,'MarkerSize',8,'Color','k')
set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_b,alpha,0.5,1-y_b],'xticklabel',{},'yticklabel',{'$y_b$','$\alpha$','$0.5$','$\overline{y_b}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',1-beta,'yticklabel',{'$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
xlim=get(hAx(1),'xlim');
ylim=get(hAx(1),'ylim');
line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

clc
clear
Omega=1/4;
alpha=13/16;
beta=1/8;
y_b=beta+Omega;
figure
plot([0,1],[1-beta-Omega,1-beta],'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
hold on
[hAx,hLine1,hLine2]=plotyy([0,1],[1-beta-Omega,1-beta],[0,1],[1-beta-Omega,1-beta]);
set(hLine1,'LineStyle','-','LineWidth',2,'MarkerSize',8,'Color','k')
set(hLine2,'LineStyle','-','LineWidth',2,'MarkerSize',8,'Color','k')
set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,1-y_b,alpha],'xticklabel',{},'yticklabel',{'$0.5$','$\overline{y_b}$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',1-beta,'yticklabel',{'$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
xlim=get(hAx(1),'xlim');
ylim=get(hAx(1),'ylim');
line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

clc
clear
Omega=1/4;
alpha=3/8;
beta=1/3;
x_d=(Omega+beta-alpha)/(2*Omega);
y_d=(Omega+beta+alpha)/2;
y_b=beta+Omega;
figure
plot([0,x_d],[alpha,y_d],'-k',[x_d,x_d],[y_d,1-y_d],'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
hold on
[hAx,hLine1,hLine2]=plotyy([x_d,1],[1-y_d,1-beta],[0,x_d],[1-y_b,1-y_d]);
set(hLine1,'LineStyle','-','LineWidth',2,'MarkerSize',8,'Color','k')
set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',x_d,'ytick',[alpha,1-y_b,0.5],'xticklabel','$x_d$','yticklabel',{'$\alpha$','$\overline{y}_b$','$0.5$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[beta,1-beta],'yticklabel',{'$\beta$','$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
xlim=get(hAx(1),'xlim');
ylim=get(hAx(1),'ylim');
line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

clc
clear
Omega=1/4;
alpha=11/24;
beta=1/3;
x_p=(0.5-alpha)/Omega;
x_q=1-(0.5-beta)/Omega;
y_b=beta+Omega;
figure
plot([0,x_p],[alpha,0.5],'-k',[x_p,x_q],[0.5,0.5],'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
hold on
[hAx,hLine1,hLine2]=plotyy([x_q,1],[0.5,1-beta],[0,x_q],[1-y_b,0.5]);
set(hLine1,'LineStyle','-','LineWidth',2,'MarkerSize',8,'Color','k')
set(hLine2,'LineStyle','--','LineWidth',2,'MarkerSize',8,'Color','k')
set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[x_p,x_q],'ytick',[1-y_b,alpha,0.5],'xticklabel',{'$x_p$','$x_q$'},'yticklabel',{'$\overline{y}_b$','$\alpha$','$0.5$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',1-beta,'yticklabel',{'$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
xlim=get(hAx(1),'xlim');
ylim=get(hAx(1),'ylim');
line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

clc
clear
Omega=1/4;
alpha=3/4;
beta=1/3;
x_q=1-(0.5-beta)/Omega;
figure
plot([0,x_q],[0.5,0.5],'-k',[x_q,1],[0.5,1-beta],'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
hold on
[hAx,hLine1,hLine2]=plotyy([0,x_q],[0.5,0.5],[x_q,1],[0.5,1-beta]);
set(hLine1,'LineStyle','-','LineWidth',2,'MarkerSize',8,'Color','k')
set(hLine2,'LineStyle','-','LineWidth',2,'MarkerSize',8,'Color','k')
set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',x_q,'ytick',[0.5,alpha],'xticklabel',{'$x_q$'},'yticklabel',{'$0.5$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',1-beta,'yticklabel',{'$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
xlim=get(hAx(1),'xlim');
ylim=get(hAx(1),'ylim');
line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');

clc
clear
Omega=1/4;
alpha=3/4;
beta=2/3;
figure
plot([0,1],[0.5,0.5],'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[],'xticklabel',{},'yticklabel',{},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
hold on
[hAx,hLine1,hLine2]=plotyy([0,1],[0.5,0.5],[0,1],[0.5,0.5]);
set(hLine1,'LineStyle','-','LineWidth',2,'MarkerSize',8,'Color','k')
set(hLine2,'LineStyle','-','LineWidth',2,'MarkerSize',8,'Color','k')
set(hAx(1),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,alpha],'xticklabel',{},'yticklabel',{'$0.5$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on','Box','off')
set(hAx(2),'XColor','k','YColor','k','xlim',[0,1],'ylim',[0,1],'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',1-beta,'yticklabel',{'$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on') 
xlim=get(hAx(1),'xlim');
ylim=get(hAx(1),'ylim');
line(xlim,ylim(2)*[1 1],'Linewidth',2,'color','k','Clipping','off');