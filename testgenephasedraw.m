clc
clear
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
    [val,index]=min(abs(alphaCH(2,:)-betaCH(2,i)));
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
    [val,index]=min(abs(alphaCM(2,:)-betaCM(2,i)));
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
    [val,index]=min(abs(alphaCL(2,:)-betaCL(2,i)));
    if abs(alphaCL(2,index)-betaCL(2,i))<10/cutnum
        k=k+1;
        abL(1,k)=alphaCL(1,index);
        abL(2,k)=betaCL(1,i);
    end
end
abL=abL(:,1:k);

abtopMH=[[abM(1,1);1],abM,abH];
if ~isempty(abL)
    [val,index]=min(abs(abL(2,:)-K/(K+1)));
    subplot(2,2,1)
    plot(abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[abL(1,:),abL(1,k:-1:1)],[abL(2,:),1-abL(2,k:-1:1)],'-k',[abL(1,end),abL(1,end)],[1/2,1],'-k',[abL(1,end),1],[1/2,1/2],'-k',...
        [abL(1,index),1],[1/(K+1),1/(K+1)],'-k','LineWidth',2,'MarkerSize',8)
%     xlabel('$\alpha$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
%     ylabel('$\beta$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
    set(gca,'FontName','Times New Roman','FontSize',20,'LineWidth',2,'Position',[.13 .58 .28 .39],'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1/(K+1),0.5],'xticklabel',{},'yticklabel',{'$r_K$','$0.5$'},'TickLabelInterpreter','latex')
    axis([0,1,0,1])
    xlimx=get(gca,'xlim');
    ylimy=get(gca,'ylim');
    lambdax=0.47;
    lambday=0.75;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'7','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.8;
    lambday=0.75;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'8','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.25;
    lambday=0.75;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'11','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.05;
    lambday=0.85;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'2','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.05;
    lambday=0.5;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'1','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.22;
    lambday=0.42;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'10','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.44;
    lambday=0.42;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'5','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.77;
    lambday=0.42;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.1;
    lambday=0.2;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'9','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.47;
    lambday=0.15;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'3','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.85;
    lambday=0.2;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'4','Interpreter','latex','FontName','Times New Roman','FontSize',20)
%     lambdax=1;
%     lambday=1/(K+1);
%     text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'$\frac{1}{K+1}$','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.85;
    lambday=0.9;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'(a)','Interpreter','tex','FontName','Times New Roman','FontSize',20)
else
    plot(abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[0,1],[1/2,1/2],'-k',[0,1],[1/(K+1),1/(K+1)],'-k')
    axis([0,1,0,1])
end


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc
clear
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
    [val,index]=min(abs(alphaCH(2,:)-betaCH(2,i)));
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
    [val,index]=min(abs(alphaCM(2,:)-betaCM(2,i)));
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
    [val,index]=min(abs(alphaCL(2,:)-betaCL(2,i)));
    if abs(alphaCL(2,index)-betaCL(2,i))<10/cutnum
        k=k+1;
        abL(1,k)=alphaCL(1,index);
        abL(2,k)=betaCL(1,i);
    end
end
abL=abL(:,1:k);

abtopMH=[[abM(1,1);1],abM,abH];
if ~isempty(abL)
    [val,index]=min(abs(abL(2,:)-K/(K+1)));
    subplot(2,2,2)
    plot(abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[abL(1,:),abL(1,k:-1:1)],[abL(2,:),1-abL(2,k:-1:1)],'-k',[abL(1,end),abL(1,end)],[1/2,1],'-k',[abL(1,end),1],[1/2,1/2],'-k',...
        [abL(1,index),1],[1/(K+1),1/(K+1)],'-k','LineWidth',2,'MarkerSize',8)
%     xlabel('$\alpha$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
%     ylabel('$\beta$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
    set(gca,'FontName','Times New Roman','FontSize',20,'LineWidth',2,'Position',[.6 .58 .28 .39],'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1/(K+1),0.5],'xticklabel',{},'yticklabel',{'$r_K$','$0.5$'},'TickLabelInterpreter','latex')
    axis([0,1,0,1])
    xlimx=get(gca,'xlim');
    ylimy=get(gca,'ylim');
    lambdax=0.47;
    lambday=0.75;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'7','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.8;
    lambday=0.75;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'8','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.18;
    lambday=0.75;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'11','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.01;
    lambday=0.85;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'2','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.01;
    lambday=0.5;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'1','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.16;
    lambday=0.39;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'10','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.44;
    lambday=0.39;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'5','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.81;
    lambday=0.39;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.08;
    lambday=0.17;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'9','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.47;
    lambday=0.12;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'3','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.87;
    lambday=0.17;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'4','Interpreter','latex','FontName','Times New Roman','FontSize',20)
%     lambdax=1;
%     lambday=1/(K+1);
%     text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'$\frac{1}{K+1}$','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.85;
    lambday=0.9;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'(b)','Interpreter','tex','FontName','Times New Roman','FontSize',20)
else
    plot(abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[0,1],[1/2,1/2],'-k',[0,1],[1/(K+1),1/(K+1)],'-k')
    axis([0,1,0,1])
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc
clear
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
    [val,index]=min(abs(alphaCH(2,:)-betaCH(2,i)));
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
    [val,index]=min(abs(alphaCM(2,:)-betaCM(2,i)));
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
    [val,index]=min(abs(alphaCL(2,:)-betaCL(2,i)));
    if abs(alphaCL(2,index)-betaCL(2,i))<10/cutnum
        k=k+1;
        abL(1,k)=alphaCL(1,index);
        abL(2,k)=betaCL(1,i);
    end
end
abL=abL(:,1:k);

abtopMH=[[abM(1,1);1],abM,abH];
if ~isempty(abL)
    [val,index]=min(abs(abL(2,:)-K/(K+1)));
    plot(abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[abL(1,:),abL(1,k:-1:1)],[abL(2,:),1-abL(2,k:-1:1)],'-k',[abL(1,end),abL(1,end)],[1/2,1],'-k',[abL(1,end),1],[1/2,1/2],'-k',...
        [abL(1,index),1],[1/(K+1),1/(K+1)],'-k','LineWidth',2,'MarkerSize',8)
else
    subplot(2,2,3)
    plot(abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[0,1],[1/2,1/2],'-k',[0,1],[1/(K+1),1/(K+1)],'-k','LineWidth',2,'MarkerSize',8)
    axis([0,1,0,1])
%     xlabel('$\alpha$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
%     ylabel('$\beta$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
    set(gca,'FontName','Times New Roman','FontSize',20,'LineWidth',2,'Position',[.13 .09 .28 .39],'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1/(K+1),0.5],'xticklabel',{},'yticklabel',{'$r_K$','$0.5$'},'TickLabelInterpreter','latex')
    axis([0,1,0,1])
    xlimx=get(gca,'xlim');
    ylimy=get(gca,'ylim');
    lambdax=0.47;
    lambday=0.75;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'7','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.85;
    lambday=0.75;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'8','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.1;
    lambday=0.75;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'11','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.1;
    lambday=0.35;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'10','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.44;
    lambday=0.35;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'5','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.85;
    lambday=0.35;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.05;
    lambday=0.1;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'9','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.47;
    lambday=0.1;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'3','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.9;
    lambday=0.1;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'4','Interpreter','latex','FontName','Times New Roman','FontSize',20)
%     lambdax=1;
%     lambday=1/(K+1);
%     text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'$\frac{1}{K+1}$','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.85;
    lambday=0.9;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'(c)','Interpreter','tex','FontName','Times New Roman','FontSize',20)
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc
clear
Omega_D=0.2;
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
    [val,index]=min(abs(alphaCH(2,:)-betaCH(2,i)));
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
    [val,index]=min(abs(alphaCM(2,:)-betaCM(2,i)));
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
    [val,index]=min(abs(alphaCL(2,:)-betaCL(2,i)));
    if abs(alphaCL(2,index)-betaCL(2,i))<10/cutnum
        k=k+1;
        abL(1,k)=alphaCL(1,index);
        abL(2,k)=betaCL(1,i);
    end
end
abL=abL(:,1:k);

abtopMH=[[abM(1,1);1],abM,abH];
if ~isempty(abL)
    [val,index]=min(abs(abL(2,:)-K/(K+1)));
    subplot(2,2,4)
    plot(abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[abL(1,:),abL(1,k:-1:1)],[abL(2,:),1-abL(2,k:-1:1)],'-k',[abL(1,end),abL(1,end)],[1/2,1],'-k',[abL(1,end),1],[1/2,1/2],'-k',...
        [abL(1,index),1],[1/(K+1),1/(K+1)],'-k','LineWidth',2,'MarkerSize',8)
else
    subplot(2,2,4)
    plot(abtopMH(1,:),abtopMH(2,:),'-k',1-abtopMH(1,:),abtopMH(2,:),'-k',[0,1],[1/2,1/2],'-k',[0,1],[1/(K+1),1/(K+1)],'-k','LineWidth',2,'MarkerSize',8)
    axis([0,1,0,1])
%     xlabel('$\alpha$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
%     ylabel('$\beta$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
    set(gca,'FontName','Times New Roman','FontSize',20,'LineWidth',2,'Position',[.6 .09 .28 .39],'xminortick','off','yminortick','off','TickLength',[0.02;0.05],'xtick',[],'ytick',[1/(K+1),0.5],'xticklabel',{},'yticklabel',{'$r_K$','$0.5$'},'TickLabelInterpreter','latex')
    axis([0,1,0,1])
    xlimx=get(gca,'xlim');
    ylimy=get(gca,'ylim');
    lambdax=0.47;
    lambday=0.75;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'7','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.8;
    lambday=0.75;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'8','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.15;
    lambday=0.75;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'11','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.15;
    lambday=0.42;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'10','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.44;
    lambday=0.42;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'5','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.8;
    lambday=0.42;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'6','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.1;
    lambday=0.17;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'9','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.47;
    lambday=0.15;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'3','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.85;
    lambday=0.17;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'4','Interpreter','latex','FontName','Times New Roman','FontSize',20)
%     lambdax=1;
%     lambday=1/(K+1);
%     text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'$\frac{1}{K+1}$','Interpreter','latex','FontName','Times New Roman','FontSize',20)
    lambdax=0.85;
    lambday=0.9;
    text(xlimx(1)*(1-lambdax)+xlimx(2)*lambdax,ylimy(1)*(1-lambday)+ylimy(2)*lambday,'(d)','Interpreter','tex','FontName','Times New Roman','FontSize',20)
end