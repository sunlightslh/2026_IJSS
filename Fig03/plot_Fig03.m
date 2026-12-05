function f=plot_Fig03
folder=fileparts(mfilename('fullpath'));
D=load(fullfile(folder,'data.mat'));
f=figure('Theme','light','Visible','on','Color','w','Units','centimeters','Position',[1.984375 1.984375 11.509375 8.70479167],'Name','Fig03','NumberTitle','off');
C=[0.2422 0.1504 0.6603;0.154 0.5902 0.9218;0.5044 0.7993 0.348;0.9606 0.7285 0.2312];
markers={'o','s','^','d'}; names={'NH','MR','AB','Yeoh'};
pos=[0.16 0.17 0.8 0.76];
xl=[0 3]; yl=[0 3.1];
xt={[0 0.5 1 1.5 2 2.5 3]};
yt={[0 1 2 3]};
xlabels={'$\bar\delta=\delta/h$'};
ylabels={'$f=F_x/(G\ell)$'};
xpos=[1.50000143 -0.321012461 -1];
ypos=[-0.189455509 1.55000143 -1];
axeslist=gobjects(1,1);
j=1;
 ax=axes(f,'Position',pos(j,:)); axeslist(j)=ax;hold(ax,'on');
 for n=1:4
  a=D.theory{j};plot(ax,a(:,1),a(:,n+1),'Color',C(n,:),'LineWidth',1.8,'HandleVisibility','off');
  a=D.finite_element{j,n};fc=[0.2422 0.1504 0.6603;0.154 0.5902 0.9218;0.5044 0.7993 0.348;0.9606 0.7285 0.2312];
  plot(ax,a(:,1),a(:,2),'LineStyle','none','Marker',markers{n},...
   'Color',fc(n,:),'MarkerFaceColor',C(n,:),'MarkerEdgeColor','k','MarkerSize',5.5,'LineWidth',0.65,'HandleVisibility','off','Tag','ContinuumData');
  plot(ax,nan,nan,markers{n},'Color','k','MarkerFaceColor',C(n,:),'MarkerSize',5.5,'DisplayName',names{n});
 end
set(ax,'Position',pos(j,:),'PositionConstraint','innerposition','XLim',xl(j,:),'YLim',yl(j,:),...
 'XTick',xt{j},'YTick',yt{j},'FontName','Times New Roman','FontSize',10,'LineWidth',0.8,'TickDir','out','TickLength',[0.01 0.025],'Box','on','TickLabelInterpreter','latex','XColor',[0.129411765 0.129411765 0.129411765],'YColor',[0.129411765 0.129411765 0.129411765],'Color',[1 1 1],'Layer','bottom','XGrid','off','YGrid','off','XMinorTick','off','YMinorTick','off');
xlabel(ax,xlabels{j},'FontName','Times New Roman','FontSize',11,'Interpreter','latex','HorizontalAlignment','center','VerticalAlignment','top','Color',[0.129411765 0.129411765 0.129411765]);
ax.XLabel.Units='data';ax.XLabel.Position=xpos(j,:);
ylabel(ax,ylabels{j},'FontName','Times New Roman','FontSize',11,'Interpreter','latex','HorizontalAlignment','center','VerticalAlignment','bottom','Color',[0.129411765 0.129411765 0.129411765]);
ax.YLabel.Units='data';ax.YLabel.Position=ypos(j,:);
lg=legend(axeslist(1),{'NH','MR','AB','Yeoh'},'FontName','Times New Roman','FontSize',9.5,'Interpreter','latex','NumColumns',1,'Box','off','TextColor',[0.129411765 0.129411765 0.129411765],'Color',[1 1 1],'Orientation','vertical');
lg.Units='normalized';lg.Position=[0.184601925 0.698154318 0.117641549 0.199993807];
drawnow;
savefig(f,fullfile(folder,'Fig03.fig'));
exportgraphics(f,fullfile(folder,'Fig03.pdf'),'ContentType','vector','BackgroundColor','white','Units','points','Width',299,'Height',227.99);
exportgraphics(f,fullfile(folder,'Fig03.png'),'Resolution',300,'BackgroundColor','white');
end
