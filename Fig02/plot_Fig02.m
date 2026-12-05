function f=plot_Fig02
folder=fileparts(mfilename('fullpath'));
D=load(fullfile(folder,'data.mat'));
f=figure('Theme','light','Visible','on','Color','w','Units','centimeters','Position',[1.984375 1.984375 16.0072917 7.01145833],'Name','Fig02','NumberTitle','off');
C=[0.2422 0.1504 0.6603;0.154 0.5902 0.9218;0.5044 0.7993 0.348;0.9606 0.7285 0.2312];
markers={'o','s','^','d'}; names={'NH','MR','AB','Yeoh'};
pos=[0.1 0.21 0.38 0.7;0.6 0.21 0.38 0.7];
xl=[0 3;0 3]; yl=[0 7.2;-7.2 0.2];
xt={[0 1 2 3],[0 1 2 3]};
yt={[0 2 4 6],[-6 -4 -2 0]};
xlabels={'$\gamma=u/h$','$\gamma=u/h$'};
ylabels={'$q/G$','$p/G$'};
xpos=[1.50000143 -0.888284858 -1;1.50000143 -8.11318694 -1];
ypos=[-0.115514845 0.500000477 0;-0.137402606 0.500000477 0];
axeslist=gobjects(1,2);
gamma=linspace(0,3,601)';I=3+gamma.^2;
a=[1/2 1/(20*3^2) 11/(1050*3^4) 19/(7000*3^6) 519/(673750*3^8)];
mu=1/(2*sum((1:5).*a.*3.^(0:4)));
slope=mu*polyval(fliplr((1:5).*a),I);
y=0.5-0.04*gamma.^2+0.012*gamma.^4;
q=[gamma gamma 2*slope.*gamma 2*y.*gamma];
p=[-gamma.^2/3 -gamma.^2/2 -2*slope.*gamma.^2/3 -2*y.*gamma.^2/3];
response={q,p};
for j=1:2
 ax=axes(f,'Position',pos(j,:)); axeslist(j)=ax;hold(ax,'on');
 for n=1:4
  style='-';if j==1 && n==2,style='--';end
  plot(ax,gamma,response{j}(:,n),'Color',C(n,:),'LineStyle',style,'LineWidth',1.8,'HandleVisibility','off','Tag',['Constitutive_' names{n}]);
  a=D.finite_element{j,n};fc=[0.866 0.329 0;0.231 0.666 0.196;0.066 0.443 0.745;0.521 0.086 0.819];
  plot(ax,a(:,1),a(:,2),'LineStyle','none','Marker',markers{n},...
   'Color',fc(n,:),'MarkerFaceColor',C(n,:),'MarkerEdgeColor','k','MarkerSize',5.3,'LineWidth',0.65,'HandleVisibility','off','Tag','ContinuumData');
  plot(ax,nan,nan,markers{n},'Color','k','MarkerFaceColor',C(n,:),'MarkerSize',5.3,'DisplayName',names{n});
 end
set(ax,'Position',pos(j,:),'PositionConstraint','innerposition','XLim',xl(j,:),'YLim',yl(j,:),...
 'XTick',xt{j},'YTick',yt{j},'FontName','Times New Roman','FontSize',9.5,'LineWidth',0.8,'TickDir','out','TickLength',[0.01 0.025],'Box','on','TickLabelInterpreter','latex','XColor',[0.129411765 0.129411765 0.129411765],'YColor',[0.129411765 0.129411765 0.129411765],'Color',[1 1 1],'Layer','bottom','XGrid','off','YGrid','off','XMinorTick','off','YMinorTick','off');
xlabel(ax,xlabels{j},'FontName','Times New Roman','FontSize',10.45,'Interpreter','latex','HorizontalAlignment','center','VerticalAlignment','top','Color',[0.129411765 0.129411765 0.129411765]);
ax.XLabel.Units='data';ax.XLabel.Position=xpos(j,:);
ylabel(ax,ylabels{j},'FontName','Times New Roman','FontSize',10.45,'Interpreter','latex','HorizontalAlignment','center','VerticalAlignment','bottom','Color',[0.129411765 0.129411765 0.129411765]);
ax.YLabel.Units='normalized';ax.YLabel.Position=ypos(j,:);
text(ax,ypos(j,1),1,sprintf('(%c)',96+j),'Units','normalized','FontName','Times New Roman','FontSize',9.5,'Interpreter','latex','HorizontalAlignment','center','VerticalAlignment','top','Color',[0 0 0],'Clipping','off','Tag','PanelLetter');
end
lg=legend(axeslist(1),{'NH','MR','AB','Yeoh'},'FontName','Times New Roman','FontSize',9,'Interpreter','latex','NumColumns',2,'Box','off','TextColor',[0.129411765 0.129411765 0.129411765],'Color',[1 1 1],'Orientation','vertical');
lg.Units='normalized';lg.Position=[0.11453897 0.750735261 0.152477075 0.125577289];
drawnow;
savefig(f,fullfile(folder,'Fig02.fig'));
exportgraphics(f,fullfile(folder,'Fig02.pdf'),'ContentType','vector','BackgroundColor','white','Units','points','Width',423,'Height',190.99);
exportgraphics(f,fullfile(folder,'Fig02.png'),'Resolution',300,'BackgroundColor','white');
end
