clc
clear

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

trow=2;
tcol=3;
thr=0.05;
thc=0.05;
hei_pix=305;
wid2th_pix=360;
h_fig=figure('Position',[0 0 wid2th_pix*tcol hei_pix*trow]);
num=0;
FZ=10;
LW=1;
lambdax=0.93;
lambday=0.95;
flabs={'(a)','(b)','(c)','(d)','(e)'};

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=0.25;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,[0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\Omega$','$.5$','$1-\Omega$'};
textpairs=text_pos(thc,tcol,[Omega,0.5,1-Omega],'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\beta$'};
textpairs=text_pos(thc,tcol,0.5,'right');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\Omega$','$.5$','$1-\Omega$'};
textpairs=text_pos(thr,trow,[Omega,0.5,1-Omega],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\alpha$'};
textpairs=text_pos(thr,trow,0.5,'up');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax-0.06,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);
ldx=0.8;
ldy=0.125;
text(ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.125;
ldy=0.8;
text(ldx,ldy,'4''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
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
text(ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.65;
ldy=0.85;
text(ldx,ldy,'5''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=0;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,[0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$'};
textpairs=text_pos(thc,tcol,0.5,'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\beta$'};
textpairs=text_pos(thc,tcol,0.5,'right');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$.5$'};
textpairs=text_pos(thr,trow,0.5,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\alpha$'};
textpairs=text_pos(thr,trow,0.5,'up');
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
text(axdis,ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.35;
ldy=0.8;
text(axdis,ldx,ldy,'4''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.85;
ldy=0.65;
text(axdis,ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.65;
ldy=0.85;
text(axdis,ldx,ldy,'5''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=0.5;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,[0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$'};
textpairs=text_pos(thc,tcol,0.5,'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\beta$'};
textpairs=text_pos(thc,tcol,0.5,'right');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$.5$'};
textpairs=text_pos(thr,trow,0.5,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\alpha$'};
textpairs=text_pos(thr,trow,0.5,'up');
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
text(ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.65;
ldy=0.85;
text(ldx,ldy,'5''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=0.75;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,[0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$1-\Omega$','$.5$'};
textpairs=text_pos(thc,tcol,[1-Omega,0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\beta$'};
textpairs=text_pos(thc,tcol,0.5,'right');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$1-\Omega$','$.5$'};
textpairs=text_pos(thr,trow,[1-Omega,0.5],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\alpha$'};
textpairs=text_pos(thr,trow,0.5,'up');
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
text(ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.65;
ldy=0.85;
text(ldx,ldy,'5''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,[0,1-Omega],[1-Omega,0],'-k',[0,1/2-Omega],[Omega,1/2],'-k',[Omega,1/2],[0,1/2-Omega],'-k',[1/2-Omega,1],[1/2,1/2],'-k',[1/2-Omega,1/2-Omega],[1/2,1],'-k'...
    ,[1/2,1/2],[1/2-Omega,1],'-k',[1/2,1],[1/2-Omega,1/2-Omega],'-k',[0,1],[0,1],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$'};
textpairs=text_pos(thc,tcol,0.5,'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\beta$'};
textpairs=text_pos(thc,tcol,0.5,'right');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$.5$'};
textpairs=text_pos(thr,trow,0.5,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\alpha$'};
textpairs=text_pos(thr,trow,0.5,'up');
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
text(ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.65;
ldy=0.85;
text(ldx,ldy,'5''','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

print(h_fig,'~/new_fold/old_desktop/coexistence/special_space','-depsc');
system('chmod -R 777 ~/new_fold/old_desktop/coexistence/special_space.eps')

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

h_fig=figure('Position',[0 0 wid2th_pix*tcol hei_pix*trow]);
num=0;
flabs={'(a)','(b)','(c)','(d)','(e)','(f)'};

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=5/8;
alpha=1/32;
beta=1/32;
x_d=(Omega+beta-alpha)/(2*Omega);
y_d=(Omega+beta+alpha)/2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,[0,x_d],[alpha,y_d],'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_d,1],[1-y_d,1-beta],'-k','LineWidth',LW)
set(axdis,'xtick',x_d,'ytick',sort([alpha,y_d,1-y_d,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$\frac{\Omega+\alpha+\beta}{2}$'};
textpairs=text_pos(thc,tcol,[alpha,y_d],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$1-\beta$','$1-\frac{\Omega+\alpha+\beta}{2}$'};
textpairs=text_pos(thc,tcol,[1-beta,1-y_d],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\frac{\Omega+\beta-\alpha}{2\Omega}$'};
textpairs=text_pos(thr,trow,x_d,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1;
alpha=1/8;
beta=1/8;
x_p=(0.5-alpha)/Omega;
x_q=1-(0.5-beta)/Omega;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,[0,x_p],[alpha,0.5],'-k',[x_p,x_q],[0.5,0.5],'-k',[x_q,1],[0.5,1-beta],'-k','LineWidth',LW)
set(axdis,'xtick',[x_p,x_q],'ytick',[alpha,0.5,1-beta],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$.5$'};
textpairs=text_pos(thc,tcol,[alpha,0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$1-\beta$'};
textpairs=text_pos(thc,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\frac{1-2\alpha}{2\Omega}$','$\frac{2\Omega+2\beta-1}{2\Omega}$'};
textpairs=text_pos(thr,trow,[x_p,x_q],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1;
alpha=3/4;
beta=1/8;
x_q=1-(0.5-beta)/Omega;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,[0,x_q],[0.5,0.5],'-k',[x_q,1],[0.5,1-beta],'-k','LineWidth',LW)
set(axdis,'xtick',x_q,'ytick',[0.5,alpha,1-beta],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$\alpha$'};
textpairs=text_pos(thc,tcol,[0.5,alpha],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$1-\beta$'};
textpairs=text_pos(thc,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\frac{2\Omega+2\beta-1}{2\Omega}$'};
textpairs=text_pos(thr,trow,x_q,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=7/16;
beta=1/8;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,[0,1],[1-beta-Omega,1-beta],'-k','LineWidth',LW)
set(axdis,'xtick',[],'ytick',[alpha,1-beta],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$1-\beta-\Omega$'};
textpairs=text_pos(thc,tcol,[alpha,1-beta-Omega],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$1-\beta$'};
textpairs=text_pos(thc,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thr,trow,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=3/4;
beta=1/8;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,[0,1],[1-beta-Omega,1-beta],'-k','LineWidth',LW)
set(axdis,'xtick',[],'ytick',[alpha,1-beta],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$1-\beta-\Omega$'};
textpairs=text_pos(thc,tcol,[alpha,1-beta-Omega],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$1-\beta$'};
textpairs=text_pos(thc,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thr,trow,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega=1/4;
alpha=3/4;
beta=3/4;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,[0,1],[0.5,0.5],'-k','LineWidth',LW)
set(axdis,'xtick',[],'ytick',[1-beta,0.5,alpha],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$\alpha$'};
textpairs=text_pos(thc,tcol,[0.5,alpha],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$1-\beta$'};
textpairs=text_pos(thc,tcol,1-beta,'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thr,trow,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

print(h_fig,'~/new_fold/old_desktop/coexistence/special_phase','-depsc');
system('chmod -R 777 ~/new_fold/old_desktop/coexistence/special_phase.eps')
