clc
clear

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

trow=3;
tcol=3;
th=0.03;
hei_pix=180;
wid2th_pix=300;
h_fig=figure('Position',[0 0 wid2th_pix*tcol hei_pix*trow]);
num=0;
FZ=10;
LW=1;
lambdax=0.93;
lambday=0.95;
flabs={'(a)','(b)','(c)','(d)','(e)','(f)','(g)','(h)','(i)','(j)','(k)','(l)','(m)','(n)','(o)','(p)','(q)','(r)'};

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=1/4;
beta=1/8;
x_d=(Omega+beta-alpha)/(2*Omega);
y_d=(Omega+beta+alpha)/2;
y_b=beta+Omega;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,x_d],[alpha,y_d],'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_d,1],[1-y_d,1-beta],'--k',[0,x_d],[1-y_b,1-y_d],'--k','LineWidth',LW)
set(axdis,'xtick',sort(x_d),'ytick',sort([alpha,y_b,0.5,1-y_b,beta,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$y_b$','$.5$','$\overline{y}_b$'};
textpairs=text_pos(th,tcol,[alpha,y_b,0.5,1-y_b],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\beta$','$\overline{\beta}$'};
textpairs=text_pos(th,tcol,[beta,1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d$'};
textpairs=text_pos(th,tcol,x_d,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=7/16;
beta=1/8;
y_b=beta+Omega;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,1],[1-beta-Omega,1-beta],'-k',[0,1],[1-beta-Omega,1-beta],'-k',[0,1],[1-beta-Omega,1-beta],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([y_b,alpha,0.5,1-y_b,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$y_b$','$\alpha$','$.5$','$\overline{y_b}$'};
textpairs=text_pos(th,tcol,[y_b,alpha,0.5,1-y_b],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$'};
textpairs=text_pos(th,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=13/16;
beta=1/8;
y_b=beta+Omega;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,1],[1-beta-Omega,1-beta],'-k',[0,1],[1-beta-Omega,1-beta],'-k',[0,1],[1-beta-Omega,1-beta],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([0.5,1-y_b,alpha,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$\overline{y_b}$','$\alpha$'};
textpairs=text_pos(th,tcol,[0.5,1-y_b,alpha],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$'};
textpairs=text_pos(th,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=3/8;
beta=1/3;
x_d=(Omega+beta-alpha)/(2*Omega);
y_d=(Omega+beta+alpha)/2;
y_b=beta+Omega;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,x_d],[alpha,y_d],'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_d,1],[1-y_d,1-beta],'-k',[0,x_d],[1-y_b,1-y_d],'--k','LineWidth',LW)
set(axdis,'xtick',sort(x_d),'ytick',sort([alpha,1-y_b,0.5,beta,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$\overline{y}_b$','$.5$'};
textpairs=text_pos(th,tcol,[alpha,1-y_b,0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\beta$','$\overline{\beta}$'};
textpairs=text_pos(th,tcol,[beta,1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d$'};
textpairs=text_pos(th,tcol,x_d,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=11/24;
beta=1/3;
x_p=(0.5-alpha)/Omega;
x_q=1-(0.5-beta)/Omega;
y_b=beta+Omega;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,x_p],[alpha,0.5],'-k',[x_p,x_q],[0.5,0.5],'-k',[x_q,1],[0.5,1-beta],'-k',[0,x_q],[1-y_b,0.5],'--k','LineWidth',LW)
set(axdis,'xtick',sort([x_p,x_q]),'ytick',sort([1-y_b,alpha,0.5,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\overline{y}_b$','$\alpha$','$.5$'};
textpairs=text_pos(th,tcol,[1-y_b,alpha,0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$'};
textpairs=text_pos(th,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_p$','$x_q$'};
textpairs=text_pos(th,tcol,[x_p,x_q],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=3/4;
beta=1/3;
x_q=1-(0.5-beta)/Omega;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,x_q],[0.5,0.5],'-k',[x_q,1],[0.5,1-beta],'-k',[0,x_q],[0.5,0.5],'-k',[x_q,1],[0.5,1-beta],'-k','LineWidth',LW)
set(axdis,'xtick',sort(x_q),'ytick',sort([0.5,alpha,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$\alpha$'};
textpairs=text_pos(th,tcol,[0.5,alpha],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$'};
textpairs=text_pos(th,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_q$'};
textpairs=text_pos(th,tcol,x_q,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=3/4;
beta=2/3;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,1],[0.5,0.5],'-k',[0,1],[0.5,0.5],'-k',[0,1],[0.5,0.5],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([0.5,alpha,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$\alpha$'};
textpairs=text_pos(th,tcol,[0.5,alpha],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$'};
textpairs=text_pos(th,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=0.25;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\Omega$','$.5$','$\overline{\Omega}$'};
textpairs=text_pos(th,tcol,[Omega,0.5,1-Omega],'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\Omega$','$.5$','$\overline{\Omega}$'};
textpairs=text_pos(th,tcol,[Omega,0.5,1-Omega],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax-0.06,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);
ldx=0.8;
ldy=0.125;
text(ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.125;
ldy=0.8;
text(ldx,ldy,'5''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.5;
ldy=0.1;
text(ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.1;
ldy=0.5;
text(ldx,ldy,'4''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.25;
ldy=0.15;
text(ldx,ldy,'1','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.15;
ldy=0.25;
text(ldx,ldy,'1''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.45;
ldy=0.35;
text(ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.35;
ldy=0.45;
text(ldx,ldy,'2''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.75;
ldy=0.375;
text(ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.375;
ldy=0.75;
text(ldx,ldy,'3''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.85;
ldy=0.65;
text(ldx,ldy,'6','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.65;
ldy=0.85;
text(ldx,ldy,'6''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=0;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$'};
textpairs=text_pos(th,tcol,0.5,'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$.5$'};
textpairs=text_pos(th,tcol,0.5,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax-0.06,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);
ldx=0.5;
ldy=0.2;
text(axdis,ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.2;
ldy=0.5;
text(axdis,ldx,ldy,'4''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.8;
ldy=0.35;
text(axdis,ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.35;
ldy=0.8;
text(axdis,ldx,ldy,'5''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.85;
ldy=0.65;
text(axdis,ldx,ldy,'6','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.65;
ldy=0.85;
text(axdis,ldx,ldy,'6''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

print(h_fig,'~/new_fold/old_desktop/coexistence/special_dw_together_1','-depsc');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

h_fig=figure('Position',[0 0 wid2th_pix*tcol hei_pix*trow]);
num=0;
flabs={'(j)','(k)','(l)','(m)','(n)','(o)','(p)','(q)','(r)'};

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


Omega=0.5;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$'};
textpairs=text_pos(th,tcol,0.5,'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$.5$'};
textpairs=text_pos(th,tcol,0.5,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax-0.06,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);
ldx=0.25;
ldy=0.1;
text(ldx,ldy,'1','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.1;
ldy=0.25;
text(ldx,ldy,'1''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.4;
ldy=0.25;
text(ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.25;
ldy=0.4;
text(ldx,ldy,'2''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.75;
ldy=0.25;
text(ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.25;
ldy=0.75;
text(ldx,ldy,'3''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.85;
ldy=0.65;
text(ldx,ldy,'6','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.65;
ldy=0.85;
text(ldx,ldy,'6''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=0.75;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\overline{\Omega}$','$.5$'};
textpairs=text_pos(th,tcol,[1-Omega,0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\Omega}$','$.5$'};
textpairs=text_pos(th,tcol,[1-Omega,0.5],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax-0.06,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);
ldx=0.1;
ldy=0.03;
text(ldx,ldy,'1','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.03;
ldy=0.1;
text(ldx,ldy,'1''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.35;
ldy=0.15;
text(ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.15;
ldy=0.35;
text(ldx,ldy,'2''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.75;
ldy=0.25;
text(ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.25;
ldy=0.75;
text(ldx,ldy,'3''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.85;
ldy=0.65;
text(ldx,ldy,'6','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.65;
ldy=0.85;
text(ldx,ldy,'6''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$'};
textpairs=text_pos(th,tcol,0.5,'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$.5$'};
textpairs=text_pos(th,tcol,0.5,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax-0.06,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);
ldx=0.35;
ldy=0.15;
text(ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.15;
ldy=0.35;
text(ldx,ldy,'2''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.75;
ldy=0.25;
text(ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.25;
ldy=0.75;
text(ldx,ldy,'3''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.85;
ldy=0.65;
text(ldx,ldy,'6','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.65;
ldy=0.85;
text(ldx,ldy,'6''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=5/8;
alpha=1/32;
beta=1/32;
delta=0.1;
diff_Omega=0.04;
Omega_u=Omega-diff_Omega;
Omega_l=Omega-diff_Omega;
x_d=(Omega+beta-alpha)/(2*Omega);
y_d=(Omega+beta+alpha)/2;

x_vec=linspace(0,1,1000);
x_du=x_d-delta;
x_tu=x_d-delta/2;
w_u=zeros(size(x_vec));
v_u=zeros(size(x_vec));
right_num=0;
v_u2=zeros(size(x_vec));
for i=1:length(x_vec)
    if x_vec(i)<=x_du
        w_u(i)=y_d;
    else
        w_u(i)=1-y_d;
    end
    if x_vec(i)<=x_tu
        v_u(i)=Omega*(x_vec(i)-x_tu);
    else
        v_u(i)=Omega_u*(x_vec(i)-x_tu);
        right_num=right_num+1;
        v_u2(i)=Omega*(x_vec(i)-x_tu);
    end
end
hatrho_u=w_u+v_u;
v_u2=v_u2(end-right_num+1:end);

x_dl=x_d+delta;
x_tl=x_d+delta/2;
w_l=zeros(size(x_vec));
v_l=zeros(size(x_vec));
left_num=0;
v_l2=zeros(size(x_vec));
for i=1:length(x_vec)
    if x_vec(i)<=x_dl
        w_l(i)=y_d;
    else
        w_l(i)=1-y_d;
    end
    if x_vec(i)<=x_tl
        v_l(i)=Omega_l*(x_vec(i)-x_tl);
        left_num=left_num+1;
        v_l2(i)=Omega*(x_vec(i)-x_tl);
    else
        v_l(i)=Omega*(x_vec(i)-x_tl);
    end
end
hatrho_l=w_l+v_l;
v_l2=v_l2(1:left_num);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,x_d],[alpha,y_d],'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_d,1],[1-y_d,1-beta],'-k',x_vec(end-right_num+1:end),v_u2+1-y_d,':k',x_vec(1:left_num),v_l2+y_d,':k',x_vec,hatrho_u,'--k',x_vec,hatrho_l,'--k','LineWidth',LW)
set(axdis,'xtick',sort([x_du,x_tu,x_d,x_tl,x_dl]),'ytick',sort([alpha,y_d,0.5,1-y_d,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$y_d$','$.5$','$\overline{y}_d$'};
textpairs=text_pos(th,tcol,[alpha,y_d,0.5,1-y_d],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$'};
textpairs=text_pos(th,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d^u$','$x_t^u$','$x_d$','$x_t^l$','$x_d^l$'};
textpairs=text_pos(th,tcol,[x_du,x_tu,x_d,x_tl,x_dl],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),(-1)^(mod(ii-1,2))*textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1;
alpha=1/8;
beta=1/8;
x_p=(0.5-alpha)/Omega;
x_q=1-(0.5-beta)/Omega;
delta=3/32;
Omega_u=Omega-0.08;
Omega_l=Omega-0.08;
C_u=40;
C_l=40;

x_vec=linspace(0,1,1000);
y_u=0.5+delta;
z_u=0.5+delta/2;
x_1u=-sqrt(delta/(2*C_u))+x_q;
x_2u=Omega_u/(2*C_u)+x_q;
q_2u=z_u+C_u*(x_2u-x_q)^2;
x_2u2=Omega/(2*C_u)+x_q;
q_2u2=z_u+C_u*(x_2u2-x_q)^2;
phi_u=zeros(size(x_vec));
right_num=0;
phi_u2=zeros(size(x_vec));
for i=1:length(x_vec)
    if x_vec(i)<=x_p
        phi_u(i)=y_u+Omega*(x_vec(i)-x_p);
    else if x_vec(i)<=x_1u
            phi_u(i)=y_u;
        else if x_vec(i)<=x_2u
                phi_u(i)=z_u+C_u*(x_vec(i)-x_q)^2;
            else if x_vec(i)<=x_2u2
                    phi_u(i)=q_2u+Omega_u*(x_vec(i)-x_2u);
                    right_num=right_num+1;
                    phi_u2(i)=z_u+C_u*(x_vec(i)-x_q)^2;
                else
                    phi_u(i)=q_2u+Omega_u*(x_vec(i)-x_2u);
                    right_num=right_num+1;
                    phi_u2(i)=q_2u2+Omega*(x_vec(i)-x_2u2);
                end
            end
        end
    end
end
phi_u2=phi_u2(end-right_num+1:end);

y_l=0.5-delta;
z_l=0.5-delta/2;
x_1l=sqrt(delta/(2*C_l))+x_p;
x_2l=-Omega_u/(2*C_l)+x_p;
q_2l=z_l-C_l*(x_2l-x_p)^2;
x_2l2=-Omega/(2*C_l)+x_p;
q_2l2=z_l-C_l*(x_2l2-x_p)^2;
phi_l=zeros(size(x_vec));
left_num=0;
phi_l2=zeros(size(x_vec));
for i=1:length(x_vec)
    if x_vec(i)>=x_q
        phi_l(i)=y_l+Omega*(x_vec(i)-x_q);
    else if x_vec(i)>=x_1l
            phi_l(i)=y_l;
        else if x_vec(i)>=x_2l
                phi_l(i)=z_l-C_l*(x_vec(i)-x_p)^2;
            else if x_vec(i)>=x_2l2
                    phi_l(i)=q_2l+Omega_l*(x_vec(i)-x_2l);
                    left_num=left_num+1;
                    phi_l2(i)=z_l-C_l*(x_vec(i)-x_p)^2;
                else
                    phi_l(i)=q_2l+Omega_l*(x_vec(i)-x_2l);
                    left_num=left_num+1;
                    phi_l2(i)=q_2l2+Omega*(x_vec(i)-x_2l2);
                end
            end
        end
    end
end
phi_l2=phi_l2(1:left_num);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,x_p],[alpha,0.5],'-k',[x_p,x_q],[0.5,0.5],'-k',[x_q,1],[0.5,1-beta],'-k',x_vec(end-right_num+1:end),phi_u2,':k',x_vec(1:left_num),phi_l2,':k',x_vec,phi_u,'--k',x_vec,phi_l,'--k','LineWidth',LW)
set(axdis,'xtick',sort([x_2l,x_p,x_1l,x_1u,x_q,x_2u]),'ytick',sort([alpha,y_l,z_l,0.5,z_u,y_u,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$y_l$','$z_l$','$.5$','$z_u$','$y_u$'};
textpairs=text_pos(th,tcol,[alpha,y_l,z_l,0.5,z_u,y_u],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$'};
textpairs=text_pos(th,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_2^l$','$x_p$','$x_1^l$','$x_1^u$','$x_q$','$x_2^u$'};
textpairs=text_pos(th,tcol,[x_2l,x_p,x_1l,x_1u,x_q,x_2u],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),(-1)^(mod(ii-1,2))*textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1;
alpha=3/4;
beta=1/8;
x_q=1-(0.5-beta)/Omega;
delta=3/32;
Omega_u=Omega-0.08;
C_u=40;

x_vec=linspace(0,1,1000);
y_u=0.5+delta;
z_u=0.5+delta/2;
x_1u=-sqrt(delta/(2*C_u))+x_q;
x_2u=Omega_u/(2*C_u)+x_q;
q_2u=z_u+C_u*(x_2u-x_q)^2;
x_2u2=Omega/(2*C_u)+x_q;
q_2u2=z_u+C_u*(x_2u2-x_q)^2;
phi_u=zeros(size(x_vec));
right_num=0;
phi_u2=zeros(size(x_vec));
for i=1:length(x_vec)
    if x_vec(i)<=x_1u
        phi_u(i)=y_u;
    else if x_vec(i)<=x_2u
            phi_u(i)=z_u+C_u*(x_vec(i)-x_q)^2;
        else if x_vec(i)<=x_2u2
                phi_u(i)=q_2u+Omega_u*(x_vec(i)-x_2u);
                right_num=right_num+1;
                phi_u2(i)=z_u+C_u*(x_vec(i)-x_q)^2;
            else
                phi_u(i)=q_2u+Omega_u*(x_vec(i)-x_2u);
                right_num=right_num+1;
                phi_u2(i)=q_2u2+Omega*(x_vec(i)-x_2u2);
            end
        end
    end
end
phi_u2=phi_u2(end-right_num+1:end);

y_l=0.5-delta;
phi_l=zeros(size(x_vec));
for i=1:length(x_vec)
    if x_vec(i)<=x_q
        phi_l(i)=y_l;
    else 
        phi_l(i)=y_l+Omega*(x_vec(i)-x_q);
    end
end

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,x_q],[0.5,0.5],'-k',[x_q,1],[0.5,1-beta],'-k',x_vec(end-right_num+1:end),phi_u2,':k',x_vec,phi_u,'--k',x_vec,phi_l,'--k','LineWidth',LW)
set(axdis,'xtick',sort([x_1u,x_q,x_2u]),'ytick',sort([y_l,0.5,z_u,y_u,alpha,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$y_l$','$.5$','$z_u$','$y_u$','$\alpha$'};
textpairs=text_pos(th,tcol,[y_l,0.5,z_u,y_u,alpha],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$'};
textpairs=text_pos(th,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_1^u$','$x_q$','$x_2^u$'};
textpairs=text_pos(th,tcol,[x_1u,x_q,x_2u],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),(-1)^(mod(ii-1,2))*textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=7/16;
beta=1/8;
y_b=beta+Omega;
delta=1/16;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,1],[1-beta-Omega,1-beta],'-k',[0,1],[1-beta-Omega,1-beta],'--k',[0,1],[1-beta-Omega+delta,1-beta+delta],'--k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([alpha,0.5,1-beta,1-beta+delta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$'};
textpairs=text_pos(th,tcol,alpha,'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$.5$','$\overline{\beta}$','$\overline{\beta}_u$'};
textpairs=text_pos(th,tcol,[0.5,1-beta,1-beta+delta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=3/4;
beta=1/8;
y_b=beta+Omega;
delta=1/16;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,1],[1-beta-Omega,1-beta],'-k',[0,1],[1-beta-Omega,1-beta],'--k',[0,1],[1-beta-Omega-delta,1-beta-delta],'--k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([alpha,0.5,1-beta-delta,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$'};
textpairs=text_pos(th,tcol,alpha,'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$.5$','$\overline{\beta}_l$','$\overline{\beta}$'};
textpairs=text_pos(th,tcol,[0.5,1-beta-delta,1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=3/4;
beta=3/4;
delta=1/16;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,[0,1],[0.5,0.5],'-k',[0,1],[0.5+delta,0.5+delta],'--k',[0,1],[0.5-delta,0.5-delta],'--k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([0.5-delta,alpha,1-beta,0.5,0.5+delta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$y_l$','$\alpha$'};
textpairs=text_pos(th,tcol,[0.5-delta,alpha],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$','$.5$','$y_u$'};
textpairs=text_pos(th,tcol,[1-beta,0.5,0.5+delta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

print(h_fig,'~/new_fold/old_desktop/coexistence/special_dw_together_2','-depsc');
