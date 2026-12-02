clc
clear

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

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

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

trow=5;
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

[~,index]=min(abL(1,:));
beta=(1-abL(2,index)+1/(K+1))/2;
[~,index]=min(abs(abL(2,:)-(1-beta)));
alpha_1=abL(1,index);
alpha=alpha_1/2;
alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
x_vec=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
end
[~,index]=min(abs(x_vec-1));
y_a=rhoL(index);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoL,'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([alpha,0.5,K/(K+1),y_a,beta,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$.5$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[alpha,0.5,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$y_a$','$\beta$','$\overline{\beta}$'};
textpairs=text_pos(th,tcol,[y_a,beta,1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);


[~,index]=min(abs(abH(2,:)-beta));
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
    [~,index]=min(abs(x_vec_L(:)-x_vec_H(i)));
    if abs(x_vec_L(index)-x_vec_H(i))<10/cutnum
        k=k+1;
        rLrH(1,k)=rhoL(index);
        rLrH(2,k)=rhoH(i);
        rLrH(3,k)=index;
        rLrH(4,k)=i;
    end
end
rLrH=rLrH(:,1:k);
[~,index]=min(abs(rLrH(1,:)+rLrH(2,:)-1));
index_L=rLrH(3,index);
index_H=rLrH(4,index);
x_dL=x_vec_L(index_L);
x_dH=x_vec_H(index_H);
y_d=rhoL(index_L);
oy_d=rhoH(index_H);
[~,index]=min(abs(x_vec_L-1));
y_a=rhoL(index);
[~,index]=min(abs(x_vec_H));
y_b=1-rhoH(index);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_L(1:index_L),rhoL(1:index_L),'-k',[x_dL,x_dH],[y_d,oy_d],'-k',x_vec_H(index_H:end),rhoH(index_H:end),'-k',x_vec_L(index_L:end),rhoL(index_L:end),'--k',x_vec_H(1:index_H),rhoH(1:index_H),'--k','LineWidth',LW)
set(axdis,'xtick',sort(x_dL),'ytick',sort([alpha,y_b,0.5,K/(K+1),1-y_b,beta,y_a,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$y_b$','$.5$','$\overline{r}_K$','$\overline{y}_b$'};
textpairs=text_pos(th,tcol,[alpha,y_b,0.5,K/(K+1),1-y_b],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\beta$','$y_a$','$\overline{\beta}$'};
textpairs=text_pos(th,tcol,[beta,y_a,1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d$'};
textpairs=text_pos(th,tcol,x_dL,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);


[~,index]=min(abs(abH(2,:)-beta));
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
    [~,index]=min(abs(x_vec_L(:)-x_vec_H(i)));
    if abs(x_vec_L(index)-x_vec_H(i))<10/cutnum
        k=k+1;
        rLrH(1,k)=rhoL(index);
        rLrH(2,k)=rhoH(i);
        rLrH(3,k)=index;
        rLrH(4,k)=i;
    end
end
rLrH=rLrH(:,1:k);
[~,index]=min(abs(rLrH(1,:)+rLrH(2,:)-1));
index_L=rLrH(3,index);
index_H=rLrH(4,index);
x_dL=x_vec_L(index_L);
x_dH=x_vec_H(index_H);
y_d=rhoL(index_L);
oy_d=rhoH(index_H);
[~,index]=min(abs(x_vec_L-1));
y_a=rhoL(index);
x_p=x_vec_L(index);
[~,index]=min(abs(x_vec_H));
y_b=1-rhoH(index);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_L(1:index_L),rhoL(1:index_L),'-k',[x_dL,x_dH],[y_d,oy_d],'-k',x_vec_H(index_H:end),rhoH(index_H:end),'-k',x_vec_L(index_L:end),rhoL(index_L:end),'--k',x_vec_H(1:index_H),rhoH(1:index_H),'--k','LineWidth',LW)
set(axdis,'xtick',sort([x_dL,x_p]),'ytick',sort([alpha,y_b,0.5,K/(K+1),1-y_b,beta,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$y_b$','$.5$','$\overline{r}_K$','$\overline{y}_b$'};
textpairs=text_pos(th,tcol,[alpha,y_b,0.5,K/(K+1),1-y_b],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\beta$','$\overline{\beta}$'};
textpairs=text_pos(th,tcol,[beta,1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d$','$x_p$'};
textpairs=text_pos(th,tcol,[x_dL,x_p],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);


alpha=(alpha_2+0.5)/2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_H,rhoH,'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([y_b,alpha,0.5,K/(K+1),1-y_b,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$y_b$','$\alpha$','$.5$','$\overline{r}_K$','$\overline{y}_b$'};
textpairs=text_pos(th,tcol,[y_b,alpha,0.5,K/(K+1),1-y_b],'left');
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


alpha=(1+(1-alpha_2))/2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_H,rhoH,'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([0.5,K/(K+1),1-y_b,alpha,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$\overline{r}_K$','$\overline{y}_b$','$\alpha$'};
textpairs=text_pos(th,tcol,[0.5,K/(K+1),1-y_b,alpha],'left');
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

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

beta=(1/(K+1)+0.5)/2;
[~,index]=min(abs(abL(2,:)-(1-beta)));
alpha_1=abL(1,index);
alpha=alpha_1/2;
alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
x_vec=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
end
[~,index]=min(abs(x_vec-1));
y_a=rhoL(index);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoL,'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([alpha,0.5,K/(K+1),y_a,beta,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$.5$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[alpha,0.5,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$y_a$','$\beta$','$\overline{\beta}$'};
textpairs=text_pos(th,tcol,[y_a,beta,1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);


[~,index]=min(abs(abM(2,:)-beta));
alpha_2=1-abM(1,index);
alpha=alpha_1*15/16+alpha_2/16;
alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
x_vec_L=zeros(size(rhoL));
x_vec_M=zeros(size(rhoM));
for i=1:length(rhoL)
    x_vec_L(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
end
for i=1:length(rhoM)
    x_vec_M(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
end
rLrM=zeros(4,length(rhoM));
k=0;
for i=1:length(rhoM)
    [~,index]=min(abs(x_vec_L(:)-x_vec_M(i)));
    if abs(x_vec_L(index)-x_vec_M(i))<10/cutnum
        k=k+1;
        rLrM(1,k)=rhoL(index);
        rLrM(2,k)=rhoM(i);
        rLrM(3,k)=index;
        rLrM(4,k)=i;
    end
end
rLrM=rLrM(:,1:k);
[~,index]=min(abs(rLrM(1,:)+rLrM(2,:)-1));
index_L=rLrM(3,index);
index_M=rLrM(4,index);
x_dL=x_vec_L(index_L);
x_dM=x_vec_M(index_M);
y_d=rhoL(index_L);
oy_d=rhoM(index_M);
[~,index]=min(abs(x_vec_L-1));
y_a=rhoL(index);
[~,index]=min(abs(x_vec_M));
y_b=1-rhoM(index);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_L(1:index_L),rhoL(1:index_L),'-k',[x_dL,x_dM],[y_d,oy_d],'-k',x_vec_M(1:index_M),rhoM(1:index_M),'-k',x_vec_L(index_L:end),rhoL(index_L:end),'--k',x_vec_M(index_M:end),rhoM(index_M:end),'--k','LineWidth',LW)
set(axdis,'xtick',sort(x_dL),'ytick',sort([alpha,y_b,0.5,1-y_b,K/(K+1),beta,y_a,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$y_b$','$.5$','$\overline{y}_b$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[alpha,y_b,0.5,1-y_b,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\beta$','$y_a$','$\overline{\beta}$'};
textpairs=text_pos(th,tcol,[beta,y_a,1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d$'};
textpairs=text_pos(th,tcol,x_dL,'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);


[~,index]=min(abs(abM(2,:)-beta));
alpha_2=1-abM(1,index);
alpha=alpha_1/2+alpha_2/2;
alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
betaC=neglect_quad_int_x_plus_c(K,Omega_D,1-beta)-1;
x_vec_L=zeros(size(rhoL));
x_vec_M=zeros(size(rhoM));
for i=1:length(rhoL)
    x_vec_L(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
end
for i=1:length(rhoM)
    x_vec_M(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
end
rLrM=zeros(4,length(rhoM));
k=0;
for i=1:length(rhoM)
    [~,index]=min(abs(x_vec_L(:)-x_vec_M(i)));
    if abs(x_vec_L(index)-x_vec_M(i))<10/cutnum
        k=k+1;
        rLrM(1,k)=rhoL(index);
        rLrM(2,k)=rhoM(i);
        rLrM(3,k)=index;
        rLrM(4,k)=i;
    end
end
rLrM=rLrM(:,1:k);
[~,index]=min(abs(rLrM(1,:)+rLrM(2,:)-1));
index_L=rLrM(3,index);
index_M=rLrM(4,index);
x_dL=x_vec_L(index_L);
x_dM=x_vec_M(index_M);
y_d=rhoL(index_L);
oy_d=rhoM(index_M);
[~,index]=min(abs(x_vec_L-1));
y_a=rhoL(index);
x_p=x_vec_L(index);
[~,index]=min(abs(x_vec_M));
y_b=1-rhoM(index);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_L(1:index_L),rhoL(1:index_L),'-k',[x_dL,x_dM],[y_d,oy_d],'-k',x_vec_M(1:index_M),rhoM(1:index_M),'-k',x_vec_L(index_L:end),rhoL(index_L:end),'--k',x_vec_M(index_M:end),rhoM(index_M:end),'--k','LineWidth',LW)
set(axdis,'xtick',sort([x_dL,x_p]),'ytick',sort([alpha,y_b,0.5,1-y_b,K/(K+1),beta,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$y_b$','$.5$','$\overline{y}_b$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[alpha,y_b,0.5,1-y_b,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\beta$','$\overline{\beta}$'};
textpairs=text_pos(th,tcol,[beta,1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d$','$x_p$'};
textpairs=text_pos(th,tcol,[x_dL,x_p],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);


alpha=(alpha_2+0.5)/2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_M,rhoM,'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([y_b,alpha,0.5,1-y_b,K/(K+1),1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$y_b$','$\alpha$','$.5$','$\overline{y}_b$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[y_b,alpha,0.5,1-y_b,K/(K+1)],'left');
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


alpha=(1+(1-alpha_2))/2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_M,rhoM,'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([0.5,1-y_b,K/(K+1),alpha,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$.5$','$\overline{y}_b$','$\overline{r}_K$','$\alpha$'};
textpairs=text_pos(th,tcol,[0.5,1-y_b,K/(K+1),alpha],'left');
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

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

[~,index]=min(abL(1,:));
beta=abL(2,index)*3/4+0.5/4;
[~,index]=min(abs(abL(2,:)-beta));
alpha_1=abL(1,index);
alpha=alpha_1/2;
alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
x_vec=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
end
[~,index]=min(abs(x_vec-1));
y_a=rhoL(index);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoL,'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([alpha,0.5,y_a,1-beta]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$.5$'};
textpairs=text_pos(th,tcol,[alpha,0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$y_a$','$\overline{\beta}$'};
textpairs=text_pos(th,tcol,[y_a,1-beta],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);


[~,index]=max(abL(1,:));
alpha_15=abL(1,index);
alpha=(alpha_1+alpha_15)/2;
alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
x_vec=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
end
[~,index]=min(abs(x_vec-1));
y_a=rhoL(index);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoL,'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([alpha,0.5,1-beta,y_a]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$.5$'};
textpairs=text_pos(th,tcol,[alpha,0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$','$y_a$'};
textpairs=text_pos(th,tcol,[1-beta,y_a],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);


[~,index]=min(abM(1,:));
alpha_2=1-abM(1,index);
alpha=alpha_15/2+alpha_2/2;
alphaC=neglect_quad_int_x_plus_c(K,Omega_D,alpha);
betaC=neglect_quad_int_x_plus_c(K,Omega_D,0.5)-1;
x_vec_L=zeros(size(rhoL));
x_vec_M=zeros(size(rhoM));
for i=1:length(rhoL)
    x_vec_L(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaC;
end
for i=1:length(rhoM)
    x_vec_M(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaC;
end
rLrM=zeros(4,length(rhoM));
k=0;
for i=1:length(rhoM)
    [~,index]=min(abs(x_vec_L(:)-x_vec_M(i)));
    if abs(x_vec_L(index)-x_vec_M(i))<10/cutnum
        k=k+1;
        rLrM(1,k)=rhoL(index);
        rLrM(2,k)=rhoM(i);
        rLrM(3,k)=index;
        rLrM(4,k)=i;
    end
end
rLrM=rLrM(:,1:k);
[~,index]=min(abs(rLrM(1,:)+rLrM(2,:)-1));
index_L=rLrM(3,index);
index_M=rLrM(4,index);
x_dL=x_vec_L(index_L);
x_dM=x_vec_M(index_M);
y_d=rhoL(index_L);
oy_d=rhoM(index_M);
[~,index]=min(abs(x_vec_L-1));
y_a=rhoL(index);
x_p=x_vec_L(index);
[~,index]=min(abs(x_vec_M));
y_b=1-rhoM(index);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_L(1:index_L),rhoL(1:index_L),'-k',[x_dL,x_dM],[y_d,oy_d],'-k',x_vec_M(1:index_M),rhoM(1:index_M),'-k',x_vec_L(index_L:end),rhoL(index_L:end),'--k',x_vec_M(index_M:end),rhoM(index_M:end),'--k','LineWidth',LW)
set(axdis,'xtick',sort([x_dL,x_p]),'ytick',sort([alpha,y_b,1-y_b,K/(K+1),1-beta,0.5]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha$','$y_M$','$\overline{y}_M$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[alpha,y_b,1-y_b,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$','$.5$'};
textpairs=text_pos(th,tcol,[1-beta,0.5],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d$','$x_p$'};
textpairs=text_pos(th,tcol,[x_dL,x_p],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);


alpha=(alpha_2+0.5)/2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_M,rhoM,'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([y_b,alpha,1-y_b,K/(K+1),1-beta,0.5]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$y_M$','$\alpha$','$\overline{y}_M$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[y_b,alpha,1-y_b,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$','$.5$'};
textpairs=text_pos(th,tcol,[1-beta,0.5],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);


alpha=(1+(1-alpha_2))/2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_M,rhoM,'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([1-y_b,K/(K+1),alpha,1-beta,0.5]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\overline{y}_M$','$\overline{r}_K$','$\alpha$'};
textpairs=text_pos(th,tcol,[1-y_b,K/(K+1),alpha],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}$','$.5$'};
textpairs=text_pos(th,tcol,[1-beta,0.5],'right');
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

print(h_fig,'~/new_fold/old_desktop/coexistence/MathTASEP(LMS)20190330/gene_dw_together_1','-depsc');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

h_fig=figure('Position',[0 0 wid2th_pix*tcol hei_pix*trow]);
num=0;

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
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[abL(1,:),abL(1,k:-1:1)],[abL(2,:),1-abL(2,k:-1:1)],'-k',[abL(1,end),abL(1,end)],[1/2,1],'-k',[abL(1,end),1],[1/2,1/2],'-k',...
    [abL(1,index),1],[1/(K+1),1/(K+1)],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$r_K$','$.5$'};
textpairs=text_pos(th,tcol,[1/(K+1),0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);
ldx=0.47;
ldy=0.75;
text(axdis,ldx,ldy,'7','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.8;
ldy=0.75;
text(axdis,ldx,ldy,'8','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.25;
ldy=0.75;
text(axdis,ldx,ldy,'11','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.05;
ldy=0.85;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.05;
ldy=0.5;
text(axdis,ldx,ldy,'1','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.22;
ldy=0.42;
text(axdis,ldx,ldy,'10','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.44;
ldy=0.42;
text(axdis,ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.77;
ldy=0.42;
text(axdis,ldx,ldy,'6','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.1;
ldy=0.2;
text(axdis,ldx,ldy,'9','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.47;
ldy=0.15;
text(axdis,ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.85;
ldy=0.2;
text(axdis,ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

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
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[abL(1,:),abL(1,k:-1:1)],[abL(2,:),1-abL(2,k:-1:1)],'-k',[abL(1,end),abL(1,end)],[1/2,1],'-k',[abL(1,end),1],[1/2,1/2],'-k',...
        [abL(1,index),1],[1/(K+1),1/(K+1)],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$r_K$','$.5$'};
textpairs=text_pos(th,tcol,[1/(K+1),0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);
ldx=0.47;
ldy=0.75;
text(axdis,ldx,ldy,'7','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.8;
ldy=0.75;
text(axdis,ldx,ldy,'8','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.18;
ldy=0.75;
text(axdis,ldx,ldy,'11','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.01;
ldy=0.85;
text(axdis,ldx,ldy,'2','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.01;
ldy=0.5;
text(axdis,ldx,ldy,'1','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.16;
ldy=0.39;
text(axdis,ldx,ldy,'10','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.44;
ldy=0.39;
text(axdis,ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.81;
ldy=0.39;
text(axdis,ldx,ldy,'6','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.08;
ldy=0.17;
text(axdis,ldx,ldy,'9','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.47;
ldy=0.12;
text(axdis,ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.87;
ldy=0.17;
text(axdis,ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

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
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[0,1],[1/2,1/2],'-k',[0,1],[1/(K+1),1/(K+1)],'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$r_K$','$.5$'};
textpairs=text_pos(th,tcol,[1/(K+1),0.5],'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);
ldx=0.47;
ldy=0.75;
text(axdis,ldx,ldy,'7','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.85;
ldy=0.75;
text(axdis,ldx,ldy,'8','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.1;
ldy=0.75;
text(axdis,ldx,ldy,'11','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.1;
ldy=0.35;
text(axdis,ldx,ldy,'10','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.44;
ldy=0.35;
text(axdis,ldx,ldy,'5','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.85;
ldy=0.35;
text(axdis,ldx,ldy,'6','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.05;
ldy=0.1;
text(axdis,ldx,ldy,'9','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.47;
ldy=0.1;
text(axdis,ldx,ldy,'3','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)
ldx=0.9;
ldy=0.1;
text(axdis,ldx,ldy,'4','Interpreter','latex','FontName','Times New Roman','FontSize',FZ)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

A=0.25;
epsilon=[0.1 0.05 0.01];
TC=cell(3,length(epsilon));
wC=cell(3,length(epsilon));
options = odeset('RelTol',1e-6,'AbsTol',1e-6,'MaxStep',1e-3);
for i=1:length(epsilon)
    dw=@(t,w) -2/epsilon(i)*(w-A)*(w-(1-A));
    [T_11,w_11]=ode45(dw,[0.5 1],0.5,options);
    [T_12,w_12]=ode45(dw,[0.5 0],0.5,options);
    T_1=[flipud(T_12);T_11];
    w_1=[flipud(w_12);w_11];
    TC{1,i}=T_1;
    wC{1,i}=w_1;
    [T_2,w_2]=ode45(dw,[0 1],1,options);
    TC{2,i}=T_2;
    wC{2,i}=w_2;
    [T_3,w_3]=ode45(dw,[1 0],0,options);
    TC{3,i}=flipud(T_3);
    wC{3,i}=flipud(w_3);
end

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,TC{1,1},wC{1,1},'-k',TC{1,2},wC{1,2},'-k',TC{1,3},wC{1,3},'-k',TC{2,1},wC{2,1},'-k',TC{2,2},wC{2,2},'-k',TC{2,3},wC{2,3},'-k',TC{3,1},wC{3,1},'-k',TC{3,2},wC{3,2},'-k',TC{3,3},wC{3,3},'-k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'0','.5','1'};
textpairs=text_pos(th,tcol,[0,0.5,1],'left');
for ii=1:length(labs)
    text(axdis,textpairs(1,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'0','.5','1'};
textpairs=text_pos(th,tcol,[0,0.5,1],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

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

delta_u=(0.5-y_a)/10;
Omega_Du=Omega_D+0.01;
alpha_u=alpha+delta_u;
alphaCu=neglect_quad_int_x_plus_c(K,Omega_Du,alpha_u);
x_vec_u=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du,rhoL(i))-alphaCu;
end
[~,index]=min(abs(x_vec_u-1));
y_au=rhoL(index);
delta_u1=(0.5-y_a)/5;
beta_u=beta-delta_u1;

delta_l=delta_u;
alpha_l=alpha-delta_l;
alphaCl=neglect_quad_int_x_plus_c(K,Omega_D,alpha_l);
x_vec_l=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaCl;
end
[~,index]=min(abs(x_vec_l-1));
y_al=rhoL(index);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoL,'-k',x_vec_u,rhoL,'--k',x_vec_l,rhoL,'--k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([alpha_l,alpha,alpha_u,K/(K+1),y_a,y_au,beta_u,0.5,1-beta,1-beta_u]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha_l$','$\alpha$','$\alpha_u$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[alpha_l,alpha,alpha_u,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$y_a$','$y_a^u$','$\beta_u$','$.5$','$\overline{\beta}$','$\overline{\beta}_u$'};
textpairs=text_pos(th,tcol,[y_a,y_au,beta_u,0.5,1-beta,1-beta_u],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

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

delta_u=(0.5-y_a)/5;
Omega_Du=Omega_D+0.01;
alpha_u=alpha+delta_u;
alphaCu=neglect_quad_int_x_plus_c(K,Omega_Du,alpha_u);
x_vec_u=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du,rhoL(i))-alphaCu;
end
[~,index]=min(abs(x_vec_u-1));
y_au=rhoL(index);

delta_l=delta_u;
alpha_l=alpha-delta_l;
alphaCl=neglect_quad_int_x_plus_c(K,Omega_D,alpha_l);
x_vec_l=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-alphaCl;
end
[~,index]=min(abs(x_vec_l-1));
y_al=rhoL(index);
delta_l1=(y_a-y_al)*3/4;
beta_l=beta+delta_l1;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoL,'-k',x_vec_u,rhoL,'--k',x_vec_l,rhoL,'--k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([alpha_l,alpha,alpha_u,K/(K+1),1-beta_l,1-beta,y_al,y_a,0.5]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha_l$','$\alpha$','$\alpha_u$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[alpha_l,alpha,alpha_u,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}_l$','$\overline{\beta}$','$y_a^l$','$y_a$','$.5$'};
textpairs=text_pos(th,tcol,[1-beta_l,1-beta,y_al,y_a,0.5],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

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

delta_u=(0.5-y_b)/7;
Omega_Du=Omega_D-0.01;
beta_u=beta-delta_u;
betaCu=neglect_quad_int_x_plus_c(K,Omega_Du,1-beta_u)-1;
x_vec_u=zeros(size(rhoH));
for i=1:length(rhoH)
    x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du,rhoH(i))-betaCu;
end
[~,index]=min(abs(x_vec_u));
y_bu=1-rhoH(index);

delta_l=delta_u;
beta_l=beta+delta_l;
betaCl=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_l)-1;
x_vec_l=zeros(size(rhoH));
for i=1:length(rhoH)
    x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-betaCl;
end
[~,index]=min(abs(x_vec_l));
y_bl=1-rhoH(index);
delta_l1=(alpha-y_bl)/5;
alpha_l=alpha-delta_l1;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoH,'-k',x_vec_u,rhoH,'--k',x_vec_l,rhoH,'--k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([y_b,y_bl,alpha_l,alpha,K/(K+1),1-y_bl,1-y_b,0.5,1-beta_l,1-beta,1-beta_u]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$y_b$','$y_b^l$','$\alpha_l$','$\alpha$','$\overline{r}_K$','$\overline{y}_b^l$','$\overline{y}_b$'};
textpairs=text_pos(th,tcol,[y_b,y_bl,alpha_l,alpha,K/(K+1),1-y_bl,1-y_b],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$.5$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$'};
textpairs=text_pos(th,tcol,[0.5,1-beta_l,1-beta,1-beta_u],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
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

delta_u=y_b/6;
Omega_Du=Omega_D-0.01;
beta_u=beta-delta_u;
betaCu=neglect_quad_int_x_plus_c(K,Omega_Du,1-beta_u)-1;
x_vec_u=zeros(size(rhoH));
for i=1:length(rhoH)
    x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du,rhoH(i))-betaCu;
end
[~,index]=min(abs(x_vec_u));
y_bu=1-rhoH(index);
delta_u1=y_b-y_bu;
alpha_u=alpha+delta_u1;

delta_l=delta_u;
beta_l=beta+delta_l;
betaCl=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_l)-1;
x_vec_l=zeros(size(rhoH));
for i=1:length(rhoH)
    x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-betaCl;
end
[~,index]=min(abs(x_vec_l));
y_bl=1-rhoH(index);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoH,'-k',x_vec_u,rhoH,'--k',x_vec_l,rhoH,'--k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([K/(K+1),1-y_b,1-y_bu,alpha,alpha_u,0.5,1-beta_l,1-beta,1-beta_u]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\overline{r}_K$','$\overline{y}_b$','$\overline{y}_b^u$','$\alpha$','$\alpha_u$'};
textpairs=text_pos(th,tcol,[K/(K+1),1-y_b,1-y_bu,alpha,alpha_u],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$.5$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$'};
textpairs=text_pos(th,tcol,[0.5,1-beta_l,1-beta,1-beta_u],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax-0.06,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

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

delta_u=(0.5-y_b)/4;
beta_u=beta-delta_u;
betaCu=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_u)-1;
x_vec_u=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaCu;
end
[~,index]=min(abs(x_vec_u));
y_bu=1-rhoM(index);

delta_l=delta_u;
Omega_Dl=Omega_D-0.005;
beta_l=beta+delta_l;
betaCl=neglect_quad_int_x_plus_c(K,Omega_Dl,1-beta_l)-1;
x_vec_l=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl,rhoM(i))-betaCl;
end
[~,index]=min(abs(x_vec_l));
y_bl=1-rhoM(index);
delta_l1=(alpha-y_bl)/5;
alpha_l=alpha-delta_l1;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoM,'-k',x_vec_u,rhoM,'--k',x_vec_l,rhoM,'--k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([y_b,y_bl,alpha_l,alpha,1-y_bl,1-y_b,K/(K+1),0.5,1-beta_l,1-beta,1-beta_u]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$y_b$','$y_b^l$','$\alpha_l$','$\alpha$','$\overline{y}_b^l$','$\overline{y}_b$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[y_b,y_bl,alpha_l,alpha,1-y_bl,1-y_b,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$.5$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$'};
textpairs=text_pos(th,tcol,[0.5,1-beta_l,1-beta,1-beta_u],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax-0.06,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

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

delta_u=y_b/3;
beta_u=beta-delta_u;
betaCu=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_u)-1;
x_vec_u=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaCu;
end
[~,index]=min(abs(x_vec_u));
y_bu=1-rhoM(index);

delta_l=delta_u;
Omega_Dl=Omega_D-0.001;
beta_l=beta+delta_l;
betaCl=neglect_quad_int_x_plus_c(K,Omega_Dl,1-beta_l)-1;
x_vec_l=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl,rhoM(i))-betaCl;
end
[~,index]=min(abs(x_vec_l));
y_bl=1-rhoM(index);

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoM,'-k',x_vec_u,rhoM,'--k',x_vec_l,rhoM,'--k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([1-y_b,1-y_bu,K/(K+1),alpha,0.5,1-beta_l,1-beta,1-beta_u]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\overline{y}_b$','$\overline{y}_b^u$','$\overline{r}_K$','$\alpha$'};
textpairs=text_pos(th,tcol,[1-y_b,1-y_bu,K/(K+1),alpha],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$.5$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$'};
textpairs=text_pos(th,tcol,[0.5,1-beta_l,1-beta,1-beta_u],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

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

delta_u=(0.5-y_b)/3;
beta_u=0.5-delta_u;
betaCu=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_u)-1;
x_vec_u=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaCu;
end
[~,index]=min(abs(x_vec_u));
y_bu=1-rhoM(index);

Omega_Dl=Omega_D-0.007;
betaCl=neglect_quad_int_x_plus_c(K,Omega_Dl,0.5)-1;
x_vec_l=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl,rhoM(i))-betaCl;
end
[~,index]=min(abs(x_vec_l));
y_bl=1-rhoM(index);
delta_l1=(alpha-y_bl)/3;
beta_l=beta+delta_l1;
delta_l2=delta_l1;
alpha_l=alpha-delta_l2;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoM,'-k',x_vec_l,rhoM,':k',x_vec_u,rhoM,'--k',x_vec_l,rhoM-delta_l1,'--k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([y_b,y_bl,alpha_l,alpha,1-y_bl,1-y_b,K/(K+1),1-beta_l,1-beta,0.5,1-beta_u]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$y_M$','$y_M^l$','$\alpha_l$','$\alpha$','$\overline{y}_M^l$','$\overline{y}_M$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[y_b,y_bl,alpha_l,alpha,1-y_bl,1-y_b,K/(K+1)],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}_l$','$\overline{\beta}$','$.5$','$\overline{\beta}_u$'};
textpairs=text_pos(th,tcol,[1-beta_l,1-beta,0.5,1-beta_u],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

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

delta_u=y_b;
beta_u=0.5-delta_u;
betaCu=neglect_quad_int_x_plus_c(K,Omega_D,1-beta_u)-1;
x_vec_u=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-betaCu;
end
[~,index]=min(abs(x_vec_u));
y_bu=1-rhoM(index);

Omega_Dl=Omega_D-0.005;
betaCl=neglect_quad_int_x_plus_c(K,Omega_Dl,0.5)-1;
x_vec_l=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl,rhoM(i))-betaCl;
end
[~,index]=min(abs(x_vec_l));
y_bl=1-rhoM(index);
delta_l1=(0.5-y_bl)/3;
beta_l=beta+delta_l1;

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec,rhoM,'-k',x_vec_l,rhoM,':k',x_vec_u,rhoM,'--k',x_vec_l,rhoM-delta_l1,'--k','LineWidth',LW)
set(axdis,'xtick',sort([]),'ytick',sort([1-y_bl,1-y_b,1-y_bu,K/(K+1),alpha,1-beta_l,1-beta,0.5,1-beta_u]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\overline{y}_M^l$','$\overline{y}_M$','$\overline{y}_b^u$','$\overline{r}_K$','$\alpha$'};
textpairs=text_pos(th,tcol,[1-y_bl,1-y_b,1-y_bu,K/(K+1),alpha],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\overline{\beta}_l$','$\overline{\beta}$','$.5$','$\overline{\beta}_u$'};
textpairs=text_pos(th,tcol,[1-beta_l,1-beta,0.5,1-beta_u],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={};
textpairs=text_pos(th,tcol,[],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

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

delta_u=0.15;
x_du=x_d-delta_u;
[~,index_left_u]=min(abs(x_vec_left-x_du));
y_du1_tape=rhoL(index_left_u);
[~,index_right_u]=min(abs(x_vec_right-x_du));
y_du2_tape=1-rhoH(index_right_u);
delta_u1=(y_du2_tape-y_du1_tape)*5/11;
y_du1=y_du1_tape+delta_u1;
y_du2=y_du2_tape-delta_u1;
Omega_Du1=Omega_D+0.03;
leftCu0=neglect_quad_int_x_plus_c(K,Omega_D,y_du1)-x_du;
leftCu=neglect_quad_int_x_plus_c(K,Omega_Du1,y_du1)-x_du;
x_vec_left_u0=zeros(size(rhoL));
x_vec_left_u=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_left_u0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftCu0;
    x_vec_left_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du1,rhoL(i))-leftCu;
end
[~,index]=min(abs(x_vec_left_u));
alpha_u=rhoL(index);
[~,index_left_u0]=min(abs(x_vec_left_u0-x_du));
[~,index_left_u]=min(abs(x_vec_left_u-x_du));
Omega_Du2=Omega_D-0.05;
rightCu0=neglect_quad_int_x_plus_c(K,Omega_D,1-y_du2)-x_du;
rightCu=neglect_quad_int_x_plus_c(K,Omega_Du2,1-y_du2)-x_du;
x_vec_right_u0=zeros(size(rhoH));
x_vec_right_u=zeros(size(rhoH));
for i=1:length(rhoH)
    x_vec_right_u0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-rightCu0;
    x_vec_right_u(i)=neglect_quad_int_x_plus_c(K,Omega_Du2,rhoH(i))-rightCu;
end
[~,index]=min(abs(x_vec_right_u-1));
beta_u=1-rhoH(index);
[~,index_right_u0]=min(abs(x_vec_right_u0-x_du));
[~,index_right_u]=min(abs(x_vec_right_u-x_du));

delta_l=0.15;
x_dl=x_d+delta_l;
[~,index_left_l]=min(abs(x_vec_left-x_dl));
y_dl1_tape=rhoL(index_left_l);
[~,index_right_l]=min(abs(x_vec_right-x_dl));
y_dl2_tape=1-rhoH(index_right_l);
delta_l1=(y_dl1_tape-y_dl2_tape)*5/11;
y_dl1=y_dl1_tape-delta_l1;
y_dl2=y_dl2_tape+delta_l1;
Omega_Dl1=Omega_D-0.02;
leftCl0=neglect_quad_int_x_plus_c(K,Omega_D,y_dl1)-x_dl;
leftCl=neglect_quad_int_x_plus_c(K,Omega_Dl1,y_dl1)-x_dl;
x_vec_left_l0=zeros(size(rhoL));
x_vec_left_l=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_left_l0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftCl0;
    x_vec_left_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl1,rhoL(i))-leftCl;
end
[~,index]=min(abs(x_vec_left_l));
alpha_l=rhoL(index);
[~,index_left_l0]=min(abs(x_vec_left_l0-x_dl));
[~,index_left_l]=min(abs(x_vec_left_l-x_dl));
rightCl=neglect_quad_int_x_plus_c(K,Omega_D,1-y_dl2)-x_dl;
x_vec_right_l=zeros(size(rhoH));
for i=1:length(rhoH)
    x_vec_right_l(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoH(i))-rightCl;
end
[~,index]=min(abs(x_vec_right_l-1));
beta_l=1-rhoH(index);
[~,index_right_l]=min(abs(x_vec_right_l-x_dl));

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_left(1:index_left),rhoL(1:index_left),'-k',x_vec_right(index_right:end),rhoH(index_right:end),'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_du,x_du],[y_du1,1-y_du2],'--k',x_vec_left_u0(1:index_left_u0),rhoL(1:index_left_u0),':k',x_vec_right_u0(index_right_u0:end),rhoH(index_right_u0:end),':k',x_vec_left_l(1:index_left_l),rhoL(1:index_left_l),'--k',x_vec_left_l0(1:index_left_l0),rhoL(1:index_left_l0),':k',x_vec_right_l(index_right_l:end),rhoH(index_right_l:end),'--k',[x_dl,x_dl],[y_dl1,1-y_dl2],'--k',x_vec_left_u(1:index_left_u),rhoL(1:index_left_u),'--k',x_vec_right_u(index_right_u:end),rhoH(index_right_u:end),'--k','LineWidth',LW)
set(axdis,'xtick',sort([x_du,x_d,x_dl]),'ytick',sort([alpha_l,alpha,alpha_u,y_du1,y_dl1,0.5,K/(K+1),1-y_dl2,1-y_du2,y_d,1-y_d,1-beta_l,1-beta,1-beta_u]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha_l$','$\alpha$','$\alpha_u$','$y_d^{u,a}$','$y_d^{l,a}$','$.5$','$\overline{r}_K$','$\overline{y}_d^{l,b}$','$\overline{y}_d^{u,b}$'};
textpairs=text_pos(th,tcol,[alpha_l,alpha,alpha_u,y_du1,y_dl1,0.5,K/(K+1),1-y_dl2,1-y_du2],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$y_d$','$\overline{y}_d$','$\overline{\beta}_l$','$\overline{\beta}$','$\overline{\beta}_u$'};
textpairs=text_pos(th,tcol,[y_d,1-y_d,1-beta_l,1-beta,1-beta_u],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d^u$','$x_d$','$x_d^l$'};
textpairs=text_pos(th,tcol,[x_du,x_d,x_dl],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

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

delta_u=0.15;
x_du=x_d-delta_u;
[~,index_left_u]=min(abs(x_vec_left-x_du));
y_du1_tape=rhoL(index_left_u);
[~,index_right_u]=min(abs(x_vec_right-x_du));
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
[~,index]=min(abs(x_vec_left_u));
alpha_u=rhoL(index);
[~,index_left_u0]=min(abs(x_vec_left_u0-x_du));
[~,index_left_u]=min(abs(x_vec_left_u-x_du));
rightCu=neglect_quad_int_x_plus_c(K,Omega_D,1-y_du2)-x_du;
x_vec_right_u=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_right_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-rightCu;
end
[~,index]=min(abs(x_vec_right_u-1));
beta_u=1-rhoM(index);
[~,index_right_u]=min(abs(x_vec_right_u-x_du));

delta_l=0.15;
x_dl=x_d+delta_l;
[~,index_left_l]=min(abs(x_vec_left-x_dl));
y_dl1_tape=rhoL(index_left_l);
[~,index_right_l]=min(abs(x_vec_right-x_dl));
y_dl2_tape=1-rhoM(index_right_l);
delta_l1=(y_dl1_tape-y_dl2_tape)*5/11;
y_dl1=y_dl1_tape-delta_l1;
y_dl2=y_dl2_tape+delta_l1;
Omega_Dl1=Omega_D-0.004;
leftCl0=neglect_quad_int_x_plus_c(K,Omega_D,y_dl1)-x_dl;
leftCl=neglect_quad_int_x_plus_c(K,Omega_Dl1,y_dl1)-x_dl;
x_vec_left_l0=zeros(size(rhoL));
x_vec_left_l=zeros(size(rhoL));
for i=1:length(rhoL)
    x_vec_left_l0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoL(i))-leftCl0;
    x_vec_left_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl1,rhoL(i))-leftCl;
end
[~,index]=min(abs(x_vec_left_l));
alpha_l=rhoL(index);
[~,index_left_l0]=min(abs(x_vec_left_l0-x_dl));
[~,index_left_l]=min(abs(x_vec_left_l-x_dl));
Omega_Dl2=Omega_D-0.02;
rightCl0=neglect_quad_int_x_plus_c(K,Omega_D,1-y_dl2)-x_dl;
rightCl=neglect_quad_int_x_plus_c(K,Omega_Dl2,1-y_dl2)-x_dl;
x_vec_right_l0=zeros(size(rhoM));
x_vec_right_l=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_right_l0(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-rightCl0;
    x_vec_right_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl2,rhoM(i))-rightCl;
end
[~,index]=min(abs(x_vec_right_l-1));
beta_l=1-rhoM(index);
[~,index_right_l0]=min(abs(x_vec_right_l0-x_dl));
[~,index_right_l]=min(abs(x_vec_right_l-x_dl));

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_left(1:index_left),rhoL(1:index_left),'-k',x_vec_right(1:index_right),rhoM(1:index_right),'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_du,x_du],[y_du1,1-y_du2],'--k',x_vec_left_u0(1:index_left_u0),rhoL(1:index_left_u0),':k',x_vec_left_l(1:index_left_l),rhoL(1:index_left_l),'--k',x_vec_left_l0(1:index_left_l0),rhoL(1:index_left_l0),':k',x_vec_right_l(1:index_right_l),rhoM(1:index_right_l),'--k',x_vec_right_l0(1:index_right_l0),rhoM(1:index_right_l0),':k',[x_dl,x_dl],[y_dl1,1-y_dl2],'--k',x_vec_left_u(1:index_left_u),rhoL(1:index_left_u),'--k',x_vec_right_u(1:index_right_u),rhoM(1:index_right_u),'--k','LineWidth',LW)
set(axdis,'xtick',sort([x_du,x_d,x_dl]),'ytick',sort([alpha_l,alpha_u,y_du1,y_d,y_dl1,0.5,1-beta,1-y_d,1-y_du2,alpha,1-beta_l,1-y_dl2,1-beta_u,K/(K+1)]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha_l$','$\alpha_u$','$y_d^{u,a}$','$y_d$','$y_d^{l,a}$','$.5$','$\overline{\beta}$','$\overline{y}_d$','$\overline{y}_d^{u,b}$'};
textpairs=text_pos(th,tcol,[alpha_l,alpha_u,y_du1,y_d,y_dl1,0.5,1-beta,1-y_d,1-y_du2],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\alpha$','$\overline{\beta}_l$','$\overline{y}_d^{l,b}$','$\overline{\beta}_u$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[alpha,1-beta_l,1-y_dl2,1-beta_u,K/(K+1)],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d^u$','$x_d$','$x_d^l$'};
textpairs=text_pos(th,tcol,[x_du,x_d,x_dl],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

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

delta_u=0.15;
x_du=x_d-delta_u;
[~,index_left_u]=min(abs(x_vec_left-x_du));
y_du1_tape=rhoL(index_left_u);
[~,index_right_u]=min(abs(x_vec_right-x_du));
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
[~,index]=min(abs(x_vec_left_u));
alpha_u=rhoL(index);
[~,index_left_u0]=min(abs(x_vec_left_u0-x_du));
[~,index_left_u]=min(abs(x_vec_left_u-x_du));
rightCu=neglect_quad_int_x_plus_c(K,Omega_D,1-y_du2)-x_du;
x_vec_right_u=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_right_u(i)=neglect_quad_int_x_plus_c(K,Omega_D,rhoM(i))-rightCu;
end
[~,index]=min(abs(x_vec_right_u-1));
beta_u=1-rhoM(index);
[~,index_right_u]=min(abs(x_vec_right_u-x_du));

delta_l=0.15;
x_dl=x_d+delta_l;
[~,index_left_l]=min(abs(x_vec_left-x_dl));
y_dl1_tape=rhoL(index_left_l);
[~,index_right_l]=min(abs(x_vec_right-x_dl));
y_dl2_tape=1-rhoM(index_right_l);
Omega_Dl2=Omega_D-0.05;
rightCl=neglect_quad_int_x_plus_c(K,Omega_Dl2,0.5)-1;
x_vec_right_l=zeros(size(rhoM));
for i=1:length(rhoM)
    x_vec_right_l(i)=neglect_quad_int_x_plus_c(K,Omega_Dl2,rhoM(i))-rightCl;
end
[~,index_right_l]=min(abs(x_vec_right_l-x_dl));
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
[~,index]=min(abs(x_vec_left_l));
alpha_l=rhoL(index);
[~,index_left_l0]=min(abs(x_vec_left_l0-x_dl));
[val,index_left_l]=min(abs(x_vec_left_l-x_dl));

num=num+1;
axdis=axes(h_fig,'Position',get_pos(num,th,trow,tcol),'NextPlot','add');
plot(axdis,x_vec_left(1:index_left),rhoL(1:index_left),'-k',x_vec_right(1:index_right),rhoM(1:index_right),'-k',[x_d,x_d],[y_d,1-y_d],'-k',[x_du,x_du],[y_du1,1-y_du2],'--k',x_vec_left_u0(1:index_left_u0),rhoL(1:index_left_u0),':k',x_vec_left_l(1:index_left_l),rhoL(1:index_left_l),'--k',x_vec_left_l0(1:index_left_l0),rhoL(1:index_left_l0),':k',x_vec_right_l(1:index_right_l),rhoM(1:index_right_l)-delta_l2,'--k',[x_dl,x_dl],[y_dl1,1-y_dl2-delta_l2],'--k',x_vec_right_l(1:index_right_l),rhoM(1:index_right_l),':k',[x_dl,x_dl],[1-y_dl2-delta_l2,1-y_dl2],':k',x_vec_left_u(1:index_left_u),rhoL(1:index_left_u),'--k',x_vec_right_u(1:index_right_u),rhoM(1:index_right_u),'--k','LineWidth',LW)
set(axdis,'xtick',sort([x_du,x_d,x_dl]),'ytick',sort([alpha_l,alpha_u,1-beta_l,y_du1,y_d,y_dl1,0.5,1-y_d,1-y_du2,alpha,1-beta,1-y_dl2,1-beta_u,K/(K+1)]),'xticklabel',{},'yticklabel',{},'XLim',[0,1],'YLim',[0,1],'FontName','Times New Roman','FontSize',FZ,'LineWidth',LW,'Box','on','TickLength',[0;0],'xgrid','on','ygrid','on');
labs={'$\alpha_l$','$\alpha_u$','$\overline{\beta}_l$','$y_d^{u,a}$','$y_d$','$y_d^{l,a}$','$.5$','$\overline{y}_d$','$\overline{y}_d^{u,b}$'};
textpairs=text_pos(th,tcol,[alpha_l,alpha_u,1-beta_l,y_du1,y_d,y_dl1,0.5,1-y_d,1-y_du2],'left');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$\alpha$','$\overline{\beta}$','$\overline{y}_d^{l,b}$','$\overline{\beta}_u$','$\overline{r}_K$'};
textpairs=text_pos(th,tcol,[alpha,1-beta,1-y_dl2,1-beta_u,K/(K+1)],'right');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
labs={'$x_d^u$','$x_d$','$x_d^l$'};
textpairs=text_pos(th,tcol,[x_du,x_d,x_dl],'down');
for ii=1:length(labs)
    text(axdis,textpairs(ii,1),textpairs(ii,2),labs{ii},'HorizontalAlignment','center','Fontname', 'Times New Roman','Fontsize',FZ,'Interpreter','latex');
end
text(axdis,lambdax,lambday,flabs{num},'HorizontalAlignment','center','Fontname','Times New Roman','Fontsize',FZ);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

print(h_fig,'~/new_fold/old_desktop/coexistence/MathTASEP(LMS)20190330/gene_dw_together_2','-depsc');
