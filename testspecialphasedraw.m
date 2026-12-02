clc
clear
Omega=0;
subplot(2,2,1)
plot([0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',2,'MarkerSize',8)
% xlabel('$\alpha$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
% ylabel('$\beta$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
set(gca,'FontName','Times New Roman','FontSize',20,'LineWidth',2,'Position',[.13 .58 .28 .395],'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',0.5,'ytick',0.5,'xticklabel',{'$0.5$'},'yticklabel',{'$0.5$'},'TickLabelInterpreter','latex')
axis([0,1,0,1])
xlimx=get(gca,'xlim');
ylimy=get(gca,'ylim');
lambdax=0.5;
lambday=0.2;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'4','Interpreter','tex','FontName','Times New Roman','FontSize',20)
lambdax=0.2;
lambday=0.5;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'4''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.8;
lambday=0.35;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'5','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.35;
lambday=0.8;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'5''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.85;
lambday=0.65;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.65;
lambday=0.85;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.8;
lambday=0.95;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'(a)','Interpreter','tex','FontName','Times New Roman','FontSize',20)

Omega=0.5;
subplot(2,2,2)
plot([0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',2,'MarkerSize',8)
% xlabel('$\alpha$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
% ylabel('$\beta$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
set(gca,'FontName','Times New Roman','FontSize',20,'LineWidth',2,'Position',[.6 .58 .28 .395],'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',0.5,'ytick',0.5,'xticklabel',{'$0.5$'},'yticklabel',{'$0.5$'},'TickLabelInterpreter','latex')
axis([0,1,0,1])
xlimx=get(gca,'xlim');
ylimy=get(gca,'ylim');
lambdax=0.25;
lambday=0.1;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'1','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.1;
lambday=0.25;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'1''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.4;
lambday=0.25;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'2','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.25;
lambday=0.4;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'2''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.75;
lambday=0.25;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'3','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.25;
lambday=0.75;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'3''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.85;
lambday=0.65;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.65;
lambday=0.85;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.8;
lambday=0.95;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'(b)','Interpreter','tex','FontName','Times New Roman','FontSize',20)

Omega=0.75;
subplot(2,2,3)
plot([0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',2,'MarkerSize',8)
% xlabel('$\alpha$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
% ylabel('$\beta$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
set(gca,'FontName','Times New Roman','FontSize',20,'LineWidth',2,'Position',[.13 .09 .28 .395],'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[1-Omega,0.5],'ytick',[1-Omega,0.5],'xticklabel',{'$\overline{\Omega}$','$0.5$'},'yticklabel',{'$\overline{\Omega}$','$0.5$'},'TickLabelInterpreter','latex')
axis([0,1,0,1])
xlimx=get(gca,'xlim');
ylimy=get(gca,'ylim');
lambdax=0.1;
lambday=0.03;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'1','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.03;
lambday=0.1;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'1''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.35;
lambday=0.15;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'2','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.15;
lambday=0.35;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'2''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.75;
lambday=0.25;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'3','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.25;
lambday=0.75;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'3''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.85;
lambday=0.65;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.65;
lambday=0.85;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.8;
lambday=0.95;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'(c)','Interpreter','tex','FontName','Times New Roman','FontSize',20)


Omega=2;
subplot(2,2,4)
plot([0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',2,'MarkerSize',8)
% xlabel('$\alpha$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
% ylabel('$\beta$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
set(gca,'FontName','Times New Roman','FontSize',20,'LineWidth',2,'Position',[.6 .09 .28 .395],'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',0.5,'ytick',0.5,'xticklabel',{'$0.5$'},'yticklabel',{'$0.5$'},'TickLabelInterpreter','latex')
axis([0,1,0,1])
xlimx=get(gca,'xlim');
ylimy=get(gca,'ylim');
lambdax=0.35;
lambday=0.15;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'2','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.15;
lambday=0.35;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'2''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.75;
lambday=0.25;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'3','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.25;
lambday=0.75;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'3''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.85;
lambday=0.65;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.65;
lambday=0.85;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.8;
lambday=0.95;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'(d)','Interpreter','tex','FontName','Times New Roman','FontSize',20)

figure
Omega=0.25;
plot([0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',2,'MarkerSize',8)
% xlabel('$\alpha$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
% ylabel('$\beta$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
set(gca,'FontName','Times New Roman','FontSize',20,'LineWidth',2,'Position',[.2 .09 .62 .89],'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[Omega,0.5,1-Omega],'ytick',[Omega,0.5,1-Omega],'xticklabel',{'$\Omega$','$0.5$','$\overline{\Omega}$'},'yticklabel',{'$\Omega$','$0.5$','$\overline{\Omega}$'},'TickLabelInterpreter','latex')
axis([0,1,0,1])
xlimx=get(gca,'xlim');
ylimy=get(gca,'ylim');
lambdax=0.8;
lambday=0.125;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'5','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.125;
lambday=0.8;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'5''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.5;
lambday=0.1;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'4','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.1;
lambday=0.5;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'4''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.25;
lambday=0.15;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'1','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.15;
lambday=0.25;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'1''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.45;
lambday=0.35;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'2','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.35;
lambday=0.45;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'2''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.75;
lambday=0.375;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'3','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.375;
lambday=0.75;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'3''','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.85;
lambday=0.65;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6','Interpreter','latex','FontName','Times New Roman','FontSize',20)
lambdax=0.65;
lambday=0.85;
text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6''','Interpreter','latex','FontName','Times New Roman','FontSize',20)