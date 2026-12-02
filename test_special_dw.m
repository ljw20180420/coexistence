clc
clear
Omega=1/4;
alpha=1/4;
beta=1/8;
x_d=(Omega+beta-alpha)/(2*Omega);
y_d=(Omega+beta+alpha)/2;
y_b=beta+Omega;
figure
plot([0,x_d],[alpha,y_d],'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_d,1],[1-y_d,1-beta],'-k',[0,x_d],[1-y_b,1-y_d],'--k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',x_d,'ytick',[beta,alpha,y_b,0.5,1-y_b,1-beta],'xticklabel','$x_d$','yticklabel',{'$\beta$','$\alpha$','$y_b$','$0.5$','$\overline{y}_b$','$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])

clc
clear
Omega=1/4;
alpha=7/16;
beta=1/8;
y_b=beta+Omega;
figure
plot([0,1],[1-beta-Omega,1-beta],'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[y_b,alpha,0.5,1-y_b,1-beta],'yticklabel',{'$y_b$','$\alpha$','$0.5$','$\overline{y_b}$','$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])

clc
clear
Omega=1/4;
alpha=13/16;
beta=1/8;
y_b=beta+Omega;
figure
plot([0,1],[1-beta-Omega,1-beta],'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[0.5,1-y_b,alpha,1-beta],'yticklabel',{'$0.5$','$\overline{y_b}$','$\alpha$','$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])


clc
clear
Omega=1/4;
alpha=3/8;
beta=1/3;
x_d=(Omega+beta-alpha)/(2*Omega);
y_d=(Omega+beta+alpha)/2;
y_b=beta+Omega;
figure
plot([0,x_d],[alpha,y_d],'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_d,1],[1-y_d,1-beta],'-k',[0,x_d],[1-y_b,1-y_d],'--k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',x_d,'ytick',[beta,alpha,1-y_b,0.5,1-beta],'xticklabel','$x_d$','yticklabel',{'$\beta$','$\alpha$','$\overline{y}_b$','$0.5$','$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])

clc
clear
Omega=1/4;
alpha=11/24;
beta=1/3;
x_p=(0.5-alpha)/Omega;
x_q=1-(0.5-beta)/Omega;
y_b=beta+Omega;
figure
plot([0,x_p],[alpha,0.5],'-k',[x_p,x_q],[0.5,0.5],'-k',[x_q,1],[0.5,1-beta],'-k',[0,x_q],[1-y_b,0.5],'--k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[x_p,x_q],'ytick',[1-y_b,alpha,0.5,1-beta],'xticklabel',{'$x_p$','$x_q$'},'yticklabel',{'$\overline{y}_b$','$\alpha$','$0.5$','$\overline{\beta}$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])

clc
clear
Omega=1/4;
alpha=3/4;
beta=1/3;
x_q=1-(0.5-beta)/Omega;
figure
plot([0,x_q],[0.5,0.5],'-k',[x_q,1],[0.5,1-beta],'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',x_q,'ytick',[0.5,1-beta,alpha],'xticklabel','$x_q$','yticklabel',{'$0.5$','$\overline{\beta}$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])

clc
clear
Omega=1/4;
alpha=3/4;
beta=2/3;
figure
plot([0,1],[0.5,0.5],'-k','LineWidth',2,'MarkerSize',8)
set(gca,'FontName','Times New Roman','FontSize',15,'LineWidth',2,'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1-beta,0.5,alpha],'xticklabel',{},'yticklabel',{'$\overline{\beta}$','$0.5$','$\alpha$'},'TickLabelInterpreter','latex','xgrid','on','ygrid','on')
axis([0,1,0,1])
