clc%w_1zhongjian,w_2shangmian,w_3xiamian
clear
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
for i=1:3
    for j=1:length(epsilon)
        plot(TC{i,j},wC{i,j},'-k','linewidth',2,'MarkerSize',8)
        xlabel('$x$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
        % ylabel('$x$','Interpreter','Latex','FontName','Times New Roman','FontSize',20)
        if (i==3)&&(j==3)
            set(gca,'FontName','Times New Roman','FontSize',20,'LineWidth',2,'xminortick','on','yminortick','on')
        end
        axis([0,1,0,1])
        hold on
    end
end