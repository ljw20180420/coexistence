clc
clear

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

trow=1;
tcol=3;
thr=0.05;
thc=0.03;
hei_pix=280;
wid2th_pix=300;
h_fig=figure('Position',[0 0 wid2th_pix*tcol hei_pix*trow]);
num=0;
FZ=10;
LW=1;
lambdax=0.93;
lambday=0.95;
flabs={'(a)','(b)','(c)'};

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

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
    [~,index]=min(abs(alphaCH(2,:)-betaCH(2,i)));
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
    [~,index]=min(abs(alphaCM(2,:)-betaCM(2,i)));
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
    [~,index]=min(abs(alphaCL(2,:)-betaCL(2,i)));
    if abs(alphaCL(2,index)-betaCL(2,i))<10/cutnum
        k=k+1;
        abL(1,k)=alphaCL(1,index);
        abL(2,k)=betaCL(1,i);
    end
end
abL=abL(:,1:k);

abtopMH=[[abM(1,1);1],abM,abH];
[~,index]=min(abs(abL(2,:)-K/(K+1)));

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[abL(1,:),abL(1,k:-1:1)],[abL(2,:),1-abL(2,k:-1:1)],'-k',[abL(1,end),abL(1,end)],[1/2,1],'-k',[abL(1,end),1],[1/2,1/2],'-k',...
    [abL(1,index),1],[1/(K+1),1/(K+1)],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\frac{1}{K+1}$','$.5$'};
textpairs=text_pos(thc,tcol,[1/(K+1),0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thc,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thr,trow,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);
ldx=0.47;
ldy=0.75;
text(axdis,ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.8;
ldy=0.75;
text(axdis,ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.25;
ldy=0.75;
text(axdis,ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.05;
ldy=0.85;
text(axdis,ldx,ldy,'1','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.05;
ldy=0.5;
text(axdis,ldx,ldy,'1','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.22;
ldy=0.42;
text(axdis,ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.44;
ldy=0.42;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.77;
ldy=0.42;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.1;
ldy=0.2;
text(axdis,ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.47;
ldy=0.15;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.85;
ldy=0.2;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega_D=0.1;
K=2.7;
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
    [~,index]=min(abs(alphaCH(2,:)-betaCH(2,i)));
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
    [~,index]=min(abs(alphaCM(2,:)-betaCM(2,i)));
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
    [~,index]=min(abs(alphaCL(2,:)-betaCL(2,i)));
    if abs(alphaCL(2,index)-betaCL(2,i))<10/cutnum
        k=k+1;
        abL(1,k)=alphaCL(1,index);
        abL(2,k)=betaCL(1,i);
    end
end
abL=abL(:,1:k);

abtopMH=[[abM(1,1);1],abM,abH];
[~,index]=min(abs(abL(2,:)-K/(K+1)));

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[abL(1,:),abL(1,k:-1:1)],[abL(2,:),1-abL(2,k:-1:1)],'-k',[abL(1,end),abL(1,end)],[1/2,1],'-k',[abL(1,end),1],[1/2,1/2],'-k',...
        [abL(1,index),1],[1/(K+1),1/(K+1)],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\frac{1}{1+K}$','$.5$'};
textpairs=text_pos(thc,tcol,[1/(K+1),0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thc,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thr,trow,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);
ldx=0.47;
ldy=0.75;
text(axdis,ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.8;
ldy=0.75;
text(axdis,ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.18;
ldy=0.75;
text(axdis,ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.01;
ldy=0.85;
text(axdis,ldx,ldy,'1','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.01;
ldy=0.5;
text(axdis,ldx,ldy,'1','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.16;
ldy=0.39;
text(axdis,ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.44;
ldy=0.39;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.81;
ldy=0.39;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.08;
ldy=0.17;
text(axdis,ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.47;
ldy=0.12;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.87;
ldy=0.17;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega_D=0.1;
K=4;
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
    [~,index]=min(abs(alphaCH(2,:)-betaCH(2,i)));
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
    [~,index]=min(abs(alphaCM(2,:)-betaCM(2,i)));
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
    [~,index]=min(abs(alphaCL(2,:)-betaCL(2,i)));
    if abs(alphaCL(2,index)-betaCL(2,i))<10/cutnum
        k=k+1;
        abL(1,k)=alphaCL(1,index);
        abL(2,k)=betaCL(1,i);
    end
end
abL=abL(:,1:k);

abtopMH=[[abM(1,1);1],abM,abH];

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[0,1],[1/2,1/2],'-k',[0,1],[1/(K+1),1/(K+1)],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\frac{1}{1+K}$','$.5$'};
textpairs=text_pos(thc,tcol,[1/(K+1),0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thc,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thr,trow,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);
ldx=0.47;
ldy=0.75;
text(axdis,ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.85;
ldy=0.75;
text(axdis,ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.1;
ldy=0.75;
text(axdis,ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.1;
ldy=0.35;
text(axdis,ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.44;
ldy=0.35;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.85;
ldy=0.35;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.05;
ldy=0.1;
text(axdis,ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.47;
ldy=0.1;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.9;
ldy=0.1;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

print(h_fig,'~/new_fold/old_desktop/coexistence/gene_space','-depsc');
system('chmod -R 777 ~/new_fold/old_desktop/coexistence/gene_space.eps')

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

trow=4;
tcol=3;
thr=0.03;
thc=0.04;
hei_pix=250;
wid2th_pix=300;
h_fig=figure('Position',[0 0 wid2th_pix*tcol hei_pix*trow]);
num=0;
flabs={'(a)','(b)','(c)','(d)','(e)','(f)','(g)','(h)','(i)','(j)','(k)','(l)'};


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega_D=0.1;
K=2;
cutnum=10000;

rhoL=linspace(0,K/(K+1),cutnum+2);
CL=neglect_quad_int_x_plus_c(K,Omega_D,0.5);
xL=zeros(size(rhoL));
for i=1:length(rhoL)
    xL(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-CL;
end

rhoH=linspace(K/(K+1),2,cutnum+2);
CH=neglect_quad_int_x_plus_c(K,Omega_D,(1+K/(K+1))/2)-1;
xH=zeros(size(rhoH));
for i=1:length(rhoH)
    xH(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-CH;
end

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,xL+0.5,rhoL,'-k',xL+1,rhoL,'-k',xL+1.5,rhoL,'-k',[-0.5,1.5],[K/(K+1),K/(K+1)],'-k',xH,rhoH,'-k','LineWidth',LW)
set(axdis,'xtick',[],'ytick',[0.5,K/(K+1)],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$\frac{K}{K+1}$'};
textpairs=text_pos(thc,tcol,[0.5,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thc,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thr,trow,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega_D=0.1;
K=2;
cutnum=10000;
rhoL=linspace(0,1/2,cutnum+2);

alpha=0.03;
alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
x_vec=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
end
[~,index]=min(abs(x_vec-1));
y_a=rhoL(index);
beta=0.5*4/5+y_a/5;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoL,'-k','LineWidth',LW)
set(axdis,'xtick',[],'ytick',[alpha,y_a,0.5,1-beta,K/(K+1)],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$.5$','$\frac{K}{K+1}$'};
textpairs=text_pos(thc,tcol,[alpha,0.5,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$l^\alpha(1)$','$1-\beta$'};
textpairs=text_pos(thc,tcol,[y_a,1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thr,trow,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega_D=0.1;
K=2;
cutnum=10000;
rhoL=linspace(0,1/2,cutnum+2);

alpha=0.06;
alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
x_vec=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
end
[~,index]=min(abs(x_vec-1));
y_a=rhoL(index);
beta=1-y_a*2/3;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoL,'-k','LineWidth',LW)
set(axdis,'xtick',[],'ytick',[alpha,1-beta,y_a,0.5,K/(K+1)],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$.5$','$\frac{K}{K+1}$'};
textpairs=text_pos(thc,tcol,[alpha,0.5,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$1-\beta$','$l^\alpha(1)$'};
textpairs=text_pos(thc,tcol,[1-beta,y_a],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thr,trow,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega_D=0.1;
K=2;
cutnum=10000;
rhoH=linspace(K/(K+1),1,cutnum+2);

beta=0.1;
betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
x_vec=zeros(size(rhoH));
for i=1:length(rhoH)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-betaC;
end
[~,index]=min(abs(x_vec));
y_b=1-rhoH(index);
alpha=0.5*3/4+y_b/4;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoH,'-k','LineWidth',LW)
set(axdis,'xtick',[],'ytick',[alpha,0.5,K/(K+1),1-y_b,1-beta],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$\alpha$','$\frac{K}{K+1}$','$h^\beta(0)$'};
textpairs=text_pos(thc,tcol,[0.5,alpha,K/(K+1),1-y_b],'left');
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

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega_D=0.2;
K=2;
cutnum=10000;
rhoH=linspace(K/(K+1),1,cutnum+2);

beta=0.15;
betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
x_vec=zeros(size(rhoH));
for i=1:length(rhoH)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-betaC;
end
[~,index]=min(abs(x_vec));
y_b=1-rhoH(index);
alpha=1*3/4+(1-y_b)/4;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoH,'-k','LineWidth',LW)
set(axdis,'xtick',[],'ytick',[0.5,K/(K+1),1-y_b,1-beta,alpha],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$\frac{K}{K+1}$','$h^\beta(0)$','$\alpha$'};
textpairs=text_pos(thc,tcol,[0.5,K/(K+1),1-y_b,alpha],'left');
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

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega_D=0.02;
K=20;
cutnum=10000;
rhoM=linspace(1/2,K/(K+1),cutnum+2);

beta=0.2;
betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
x_vec=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
end
[~,index]=min(abs(x_vec));
y_b=1-rhoM(index);
alpha=0.5*3/4+y_b/4;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoM,'-k','LineWidth',LW)
set(axdis,'xtick',[],'ytick',[alpha,0.5,1-beta,1-y_b,K/(K+1)],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$\alpha$','$h^\beta(0)$','$\frac{K}{K+1}$'};
textpairs=text_pos(thc,tcol,[0.5,alpha,1-y_b,K/(K+1)],'left');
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

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega_D=0.013;
K=20;
cutnum=10000;
rhoM=linspace(1/2,K/(K+1),cutnum+2);

beta=0.3;
betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
x_vec=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
end
[~,index]=min(abs(x_vec));
y_b=1-rhoM(index);
alpha=1/2+K/(K+1)/2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoM,'-k','LineWidth',LW)
set(axdis,'xtick',[],'ytick',[0.5,1-beta,1-y_b,K/(K+1),alpha],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$h^\beta(0)$','$\alpha$'};
textpairs=text_pos(thc,tcol,[0.5,1-y_b,alpha],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$1-\beta$','$\frac{K}{K+1}$'};
textpairs=text_pos(thc,tcol,[1-beta,K/(K+1)],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thr,trow,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega_D=0.02;
K=20;
cutnum=10000;
rhoM=linspace(1/2,K/(K+1),cutnum+2);

beta=0.58;
betaC=neglect_quad_int_x_plus_c(K,Omega_D,0.5)-1;
x_vec=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
end
[~,index]=min(abs(x_vec));
y_b=1-rhoM(index);
alpha=0.5/2+y_b/2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoM,'-k','LineWidth',LW)
set(axdis,'xtick',[],'ytick',[alpha,1-beta,0.5,1-y_b,K/(K+1)],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$\alpha$','$h^{0.5}(0)$','$\frac{K}{K+1}$'};
textpairs=text_pos(thc,tcol,[0.5,alpha,1-y_b,K/(K+1)],'left');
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

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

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
[~,index]=min(abs(x_vec));
y_b=1-rhoM(index);
alpha=1/2+K/(K+1)/2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoM,'-k','LineWidth',LW)
set(axdis,'xtick',[],'ytick',[1-beta,0.5,1-y_b,K/(K+1),alpha],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$h^\beta(0)$','$\alpha$'};
textpairs=text_pos(thc,tcol,[0.5,1-y_b,alpha],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$1-\beta$','$\frac{K}{K+1}$'};
textpairs=text_pos(thc,tcol,[1-beta,K/(K+1)],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(thr,trow,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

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
[~,index]=min(abs(x_vec_left));
alpha=rhoL(index);
[~,index]=min(abs(x_vec_left-1));
y_a=rhoL(index);
[~,index_left]=min(abs(x_vec_left-x_d));
rightC=neglect_quad_int_x_plus_c(K,Omega_D,1-y_d)-0.5;
x_vec_right=zeros(size(rhoH));
for i=1:length(rhoH)
    x_vec_right(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-rightC;
end
[~,index]=min(abs(x_vec_right));
y_b=1-rhoH(index);
[~,index]=min(abs(x_vec_right-1));
beta=1-rhoH(index);
[~,index_right]=min(abs(x_vec_right-x_d));

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_left(1:index_left),rhoL(1:index_left),'-k',x_vec_right(index_right:end),rhoH(index_right:end),'-k',[x_d,x_d],[y_d,1-y_d],'-k','LineWidth',LW)
set(axdis,'xtick',x_d,'ytick',[alpha,y_d,0.5,K/(K+1),1-y_d,1-beta],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$.5$','$\frac{K}{K+1}$'};
textpairs=text_pos(thc,tcol,[alpha,0.5,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$l^\alpha(x_d)$','$h^\beta(x_d)$','$1-\beta$'};
textpairs=text_pos(thc,tcol,[y_d,1-y_d,1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d$'};
textpairs=text_pos(thr,trow,x_d,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Omega_D=0.11;
K=3.5;
cutnum=10000;
rhoL=linspace(0,0.5,cutnum+2);
rhoM=linspace(0.5,K/(K+1),cutnum+2);

x_d=0.5;
y_d=1/(K+1)+0.06;
leftC=neglect_quad_int_x_plus_c(K,Omega_D,y_d)-0.5;
x_vec_left=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_left(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftC;
end
[~,index]=min(abs(x_vec_left));
alpha=rhoL(index);
[~,index]=min(abs(x_vec_left-1));
y_a=rhoL(index);
[~,index_left]=min(abs(x_vec_left-x_d));
rightC=neglect_quad_int_x_plus_c(K,Omega_D,1-y_d)-0.5;
x_vec_right=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_right(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-rightC;
end
[~,index]=min(abs(x_vec_right));
y_b=1-rhoM(index);
[~,index]=min(abs(x_vec_right-1));
beta=1-rhoM(index);
[~,index_right]=min(abs(x_vec_right-x_d));

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_left(1:index_left),rhoL(1:index_left),'-k',x_vec_right(1:index_right),rhoM(1:index_right),'-k',[x_d,x_d],[y_d,1-y_d],'-k','LineWidth',LW)
set(axdis,'xtick',x_d,'ytick',[alpha,y_d,0.5,1-beta,1-y_d,K/(K+1)],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$l^\alpha(x_d)$','$.5$','$h^\beta(x_d)$'};
textpairs=text_pos(thc,tcol,[alpha,y_d,0.5,1-y_d],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\frac{K}{K+1}$','$1-\beta$'};
textpairs=text_pos(thc,tcol,[K/(K+1),1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d$'};
textpairs=text_pos(thr,trow,x_d,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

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
[~,index]=min(abs(x_vec_right));
y_b=1-rhoM(index);
x_d=0.5;
[~,index_right]=min(abs(x_vec_right-x_d));
y_d=1-rhoM(index_right);
leftC=neglect_quad_int_x_plus_c(K,Omega_D,y_d)-x_d;
x_vec_left=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_left(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftC;
end
[~,index]=min(abs(x_vec_left));
alpha=rhoL(index);
[~,index]=min(abs(x_vec_left-1));
y_a=rhoL(index);
[~,index_left]=min(abs(x_vec_left-x_d));
beta=0.8;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,thr,thc,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_left(1:index_left),rhoL(1:index_left),'-k',x_vec_right(1:index_right),rhoM(1:index_right),'-k',[x_d,x_d],[y_d,1-y_d],'-k','LineWidth',LW)
set(axdis,'xtick',x_d,'ytick',[alpha,1-beta,y_d,0.5,1-y_d,K/(K+1)],'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$l^\alpha(x_d)$','$.5$','$h^{0.5}(x_d)$'};
textpairs=text_pos(thc,tcol,[alpha,y_d,0.5,1-y_d],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$1-\beta$','$\frac{K}{K+1}$'};
textpairs=text_pos(thc,tcol,[1-beta,K/(K+1)],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d$'};
textpairs=text_pos(thr,trow,x_d,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,1-lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

print(h_fig,'~/new_fold/old_desktop/coexistence/gene_phase','-depsc');
system('chmod -R 777 ~/new_fold/old_desktop/coexistence/gene_phase.eps')