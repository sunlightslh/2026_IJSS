function f=plot_Fig05
folder=fileparts(mfilename('fullpath'));
D=load(fullfile(folder,'data.mat'));
f=figure('Theme','light','Visible','on','Color','w','Units','centimeters','Position',[1.984375 1.984375 16.0072917 12.8058333],'Name','Fig05','NumberTitle','off');
C=[0.2422 0.1504 0.6603;0.154 0.5902 0.9218];
markers={'o','s'};
pos=[0.12 0.58 0.36 0.35;0.62 0.58 0.36 0.35;0.12 0.14 0.36 0.35;0.62 0.14 0.36 0.35];
xl=[0 3;0 1;0 1;0 1]; yl=[0 3.1;1.6 3.05;2.65 3;-0.2 0.8];
xt={[0 0.5 1 1.5 2 2.5 3],[0 0.5 1],[0 0.5 1],[0 0.5 1]};
yt={[0 1 2 3],[1.75 2 2.25 2.5 2.75 3],[2.7 2.8 2.9 3],[-0.2 0 0.2 0.4 0.6 0.8]};
xlabels={'$\bar\delta=\delta/h$','$X=x/\ell$','$X=x/\ell$','$X=x/\ell$'};
ylabels={'$f=F_x/(G\ell)$','$\bar q=q/G$','$U=u/h$','$W=w/h$'};
xpos=[1.50000143 -0.3831311 -1;0.500000477 1.42079354 -1;0.500000477 2.60659722 -1;0.500000477 -0.324008216 -1];
ypos=[-0.157800068 0.500000477 0;-0.190248447 0.500000477 0;-0.157800068 0.500000477 0;-0.190248447 0.500000477 0];
axeslist=gobjects(1,4);
Y=12; B=0.01; e=0.05; c=3.5; L=1.5;
kappa=1/sqrt(Y);den=cosh(kappa)+(L-1)*kappa*sinh(kappa);
A=zeros(6); A(1,4)=e/B; A(1,6)=1/Y+e^2/B;
A(2,3)=1;A(3,4)=1/B;A(3,6)=e/B;A(4,5)=1;A(5,2)=-c;A(6,1)=1;
Afree=A;Afree(5,2)=0;Afree(6,1)=0;T=expm(Afree*(L-1))*expm(A);
z0=[T(1:3,1:3)\[1;0;0];zeros(3,1)];z1=expm(A)*z0;
labels={'Fixed thickness','Linear','Neo-Hookean','Mooney-Rivlin'};
colors=[0 0 0;0.45 0.45 0.45;C(1:2,:)];styles={'--',':','-','-'};width=[1.3 1.8 1.8 1.8];
for j=1:4
 ax=axes(f,'Position',pos(j,:)); axeslist(j)=ax;hold(ax,'on');
 a=D.theory{j};x=a(:,1);
 if j==1
  fixed=x*sqrt(Y)*sinh(kappa)/den;linear=x*z1(6);
 else
  fixed=3*cosh(kappa*x)/den;z=zeros(6,numel(x));
  for n=1:numel(x),z(:,n)=3*expm(A*x(n))*z0;end
  if j==4,fixed=zeros(size(x));linear=z(2,:)';else,linear=z(1,:)';end
 end
 curves=[fixed linear a(:,2:3)];h=gobjects(1,4);
 for n=1:4
  h(n)=plot(ax,x,curves(:,n),'Color',colors(n,:),'LineStyle',styles{n},'LineWidth',width(n),'DisplayName',labels{n});
 end
 for n=1:2
  a=D.finite_element{j,n};plot(ax,a(:,1),a(:,2),'LineStyle','none','Marker',markers{n},'Color',C(n,:),...
   'MarkerFaceColor',C(n,:),'MarkerEdgeColor','k','MarkerSize',5.3,'LineWidth',0.65,'HandleVisibility','off','Tag','ContinuumData');
 end
 if j==1,legendhandles=h([3 4 1 2]);end
set(ax,'Position',pos(j,:),'PositionConstraint','innerposition','XLim',xl(j,:),'YLim',yl(j,:),...
 'XTick',xt{j},'YTick',yt{j},'FontName','Times New Roman','FontSize',9,'LineWidth',0.8,'TickDir','out','TickLength',[0.01 0.025],'Box','on','TickLabelInterpreter','latex','XColor',[0 0 0],'YColor',[0 0 0],'Color',[1 1 1],'Layer','bottom','XGrid','off','YGrid','off','XMinorTick','off','YMinorTick','off');
xlabel(ax,xlabels{j},'FontName','Times New Roman','FontSize',9.9,'Interpreter','latex','HorizontalAlignment','center','VerticalAlignment','top','Color',[0 0 0]);
ax.XLabel.Units='data';ax.XLabel.Position=xpos(j,:);
ylabel(ax,ylabels{j},'FontName','Times New Roman','FontSize',9.9,'Interpreter','latex','HorizontalAlignment','center','VerticalAlignment','bottom','Color',[0 0 0]);
ax.YLabel.Units='normalized';ax.YLabel.Position=ypos(j,:);
text(ax,ypos(j,1),1,sprintf('(%c)',96+j),'Units','normalized','FontName','Times New Roman','FontSize',9,'Interpreter','latex','HorizontalAlignment','center','VerticalAlignment','top','Color',[0 0 0],'Clipping','off','Tag','PanelLetter');
end
lg=legend(axeslist(1),legendhandles,{'Neo-Hookean','Mooney-Rivlin','Fixed thickness','Linear'},'FontName','Times New Roman','FontSize',8.5,'Interpreter','latex','NumColumns',1,'Box','off','TextColor',[0 0 0],'Color',[1 1 1],'Orientation','vertical');
lg.ItemTokenSize=[15 8];lg.Units='normalized';lg.Position=[0.133819171 0.788618063 0.172231228 0.12470485];
drawnow;
savefig(f,fullfile(folder,'Fig05.fig'));
exportgraphics(f,fullfile(folder,'Fig05.pdf'),'ContentType','vector','BackgroundColor','white','Units','points','Width',433,'Height',316.99);
exportgraphics(f,fullfile(folder,'Fig05.png'),'Resolution',300,'BackgroundColor','white');
end
