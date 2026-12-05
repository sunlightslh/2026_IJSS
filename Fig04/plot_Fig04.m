function f=plot_Fig04
folder=fileparts(mfilename('fullpath'));
D=load(fullfile(folder,'data.mat'));
f=figure('Theme','light','Visible','on','Color','w','Units','centimeters','Position',[2.01083333 2.01083333 16.0072917 12.8058333],'Name','Fig04','NumberTitle','off');
C=[0.2422 0.1504 0.6603;0.154 0.5902 0.9218;0.5044 0.7993 0.348;0.9606 0.7285 0.2312];
markers={'o','s','^','d'}; names={'NH','MR','AB','Yeoh'};
pos=[0.12 0.58 0.36 0.35;0.62 0.58 0.36 0.35;0.12 0.14 0.36 0.35;0.62 0.14 0.36 0.35];
xl=[0 1.5;0 1.5;0 1;0 1]; yl=[2.7 3.025;-0.025 0.85;1.5 4;-1.95 1.05];
xt={[0 0.5 1 1.5],[0 0.5 1 1.5],[0 0.5 1],[0 0.5 1]};
yt={[2.7 2.8 2.9 3],[0 0.2 0.4 0.6 0.8],[1.5 2 2.5 3 3.5 4],[-1.5 -0.75 0 0.75]};
xlabels={'$X=x/\ell$','$X=x/\ell$','$X=x/\ell$','$X=x/\ell$'};
ylabels={'$U=u/h$','$W=w/h$','$\bar q=q/G$','$\bar p=p/G$'};
xpos=[0.750000715 2.65983308 -1;0.750000715 -0.133141843 -1;0.500000477 1.18997947 -1;0.500000477 -2.32202469 -1];
ypos=[-0.157800068 0.500000477 0;-0.211871925 0.500000477 0;-0.157800068 0.500000477 0;-0.211871925 0.500000477 0];
axeslist=gobjects(1,4);
for j=1:4
 ax=axes(f,'Position',pos(j,:)); axeslist(j)=ax;hold(ax,'on');
 for n=1:4
  a=D.theory{j};plot(ax,a(:,1),a(:,n+1),'Color',C(n,:),'LineWidth',1.8,'HandleVisibility','off');
  a=D.finite_element{j,n};fc=[0.2422 0.1504 0.6603;0.154 0.5902 0.9218;0.5044 0.7993 0.348;0.9606 0.7285 0.2312];
  plot(ax,a(:,1),a(:,2),'LineStyle','none','Marker',markers{n},...
   'Color',fc(n,:),'MarkerFaceColor',C(n,:),'MarkerEdgeColor','k','MarkerSize',5.3,'LineWidth',0.65,'HandleVisibility','off','Tag','ContinuumData');
  if j==1
  plot(ax,nan,nan,markers{n},'Color','k','MarkerFaceColor',C(n,:),'MarkerSize',5.3,'DisplayName',names{n});
  end
 end
 if j<=2,xline(ax,1,':','Color',[0.55 0.55 0.55],'HandleVisibility','off');end
set(ax,'Position',pos(j,:),'PositionConstraint','innerposition','XLim',xl(j,:),'YLim',yl(j,:),...
 'XTick',xt{j},'YTick',yt{j},'FontName','Times New Roman','FontSize',9,'LineWidth',0.8,'TickDir','out','TickLength',[0.01 0.025],'Box','on','TickLabelInterpreter','latex','XColor',[0 0 0],'YColor',[0 0 0],'Color',[1 1 1],'Layer','bottom','XGrid','off','YGrid','off','XMinorTick','off','YMinorTick','off');
xlabel(ax,xlabels{j},'FontName','Times New Roman','FontSize',9.9,'Interpreter','latex','HorizontalAlignment','center','VerticalAlignment','top','Color',[0 0 0]);
ax.XLabel.Units='data';ax.XLabel.Position=xpos(j,:);
ylabel(ax,ylabels{j},'FontName','Times New Roman','FontSize',9.9,'Interpreter','latex','HorizontalAlignment','center','VerticalAlignment','bottom','Color',[0 0 0]);
ax.YLabel.Units='normalized';ax.YLabel.Position=ypos(j,:);
text(ax,ypos(j,1),1,sprintf('(%c)',96+j),'Units','normalized','FontName','Times New Roman','FontSize',9,'Interpreter','latex','HorizontalAlignment','center','VerticalAlignment','top','Color',[0 0 0],'Clipping','off','Tag','PanelLetter');
end
lg=legend(axeslist(1),{'NH','MR','AB','Yeoh'},'FontName','Times New Roman','FontSize',9,'Interpreter','latex','NumColumns',2,'Box','off','TextColor',[0 0 0],'Color',[1 1 1],'Orientation','vertical');
lg.Units='normalized';lg.Position=[0.133819171 0.8445298 0.152477075 0.0687932259];
drawnow;
savefig(f,fullfile(folder,'Fig04.fig'));
exportgraphics(f,fullfile(folder,'Fig04.pdf'),'ContentType','vector','BackgroundColor','white','Units','points','Width',411,'Height',331.99);
exportgraphics(f,fullfile(folder,'Fig04.png'),'Resolution',300,'BackgroundColor','white');
end
