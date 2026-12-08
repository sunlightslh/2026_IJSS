folder=fileparts(mfilename('fullpath'));
load(fullfile(folder,'plot_data.mat'),'B','k3','boundsX','zeroY','highY','lowY','selected','sampleK','Delta','normalized_secant','referenceDelta','referenceOne','k1');
tags={'(a)','(b)'};
width=8.5; height=10.4;
f=figure('Color','white','Units','centimeters','Position',[2 2 width height],...
    'Visible','on','NumberTitle','off','Name','Fig08');
colors=[.2422 .1504 .6603;.04 .48 .66;.77 .38 .06];
styles={'-','--','-.'};
pos=[.195 .617 .760 .333;.195 .110 .760 .347];
for j=1:2
    ax(j)=axes('Parent',f,'Position',pos(j,:),'FontName','Times New Roman',...
        'FontSize',9,'LineWidth',.75,'TickDir','out','Box','on','Color','w',...
        'XColor',[.12 .12 .12],'YColor',[.12 .12 .12],'XGrid','off','YGrid','off');
    if isprop(ax(j),'TickLabelInterpreter'), set(ax(j),'TickLabelInterpreter','latex'); end
    hold(ax(j),'on');
end
p=ax(1); set(p,'XScale','log','XMinorTick','off','XLim',[.001 100], ...
    'XTick',[.001 .01 .1 1 10 100],'YLim',[-.043 .033],'YTick',[-.03 -.015 0 .015 .03]);
line('Parent',p,'XData',boundsX,'YData',zeroY,'LineStyle',':','Color',[.72 .72 .72],'LineWidth',.65);
line('Parent',p,'XData',boundsX,'YData',highY,'LineStyle','--','Color',[.25 .25 .25],'LineWidth',.8);
line('Parent',p,'XData',boundsX,'YData',lowY,'LineStyle','-.','Color',[.25 .25 .25],'LineWidth',.8);
plot(p,B,k3,'k-','LineWidth',1.4);
for j=1:3
    plot(p,selected(j),sampleK(j),'o','MarkerFaceColor',colors(j,:),'MarkerEdgeColor','k','MarkerSize',5,'LineWidth',.6);
end
text(.002,.025,'$b\mathcal{I}_4$','Parent',p,'Interpreter','latex','FontSize',9,'Color',[.16 .16 .16]);
text(.05,-.0355,'$(b-2a^2/c)\mathcal{I}_4$','Parent',p,'Interpreter','latex','FontSize',9,'Color',[.16 .16 .16]);
xlabel(p,'$\mathcal{B}$','Interpreter','latex','FontSize',10);
ylabel(p,'$k_{(3)}$','Interpreter','latex','FontSize',10,'Units','normalized','Position',[-.18 .5 0]);
p=ax(2); set(p,'XLim',[0 3],'XTick',0:1:3,'YLim',[.90 1.20],'YTick',.9:.1:1.2);
line('Parent',p,'XData',referenceDelta,'YData',referenceOne,'LineStyle',':',...
    'Color',[.72 .72 .72],'LineWidth',.7);
for j=1:3
    h(j)=plot(p,Delta,normalized_secant(:,j),'LineStyle',styles{j},'Color',colors(j,:),'LineWidth',1.55);
end
xlabel(p,'$\bar{\delta}$','Interpreter','latex','FontSize',10);
ylabel(p,'$f/(k_{(1)}\bar{\delta})$','Interpreter','latex','FontSize',10,'Units','normalized','Position',[-.18 .5 0]);
lg=legend(p,h,{'$\mathcal{B}=0.01$','$\mathcal{B}=\mathcal{B}_{c}$','$\mathcal{B}=10$'},...
    'Location','northwest','Interpreter','latex','FontSize',9,'Box','off');
if isprop(lg,'TextColor'), set(lg,'TextColor',[.12 .12 .12]); end
if isprop(lg,'ItemTokenSize'), set(lg,'ItemTokenSize',[16 8]); end
for j=1:2
    text('Parent',ax(j),'Units','normalized','Position',[-.207 1.026 0],...
        'HorizontalAlignment','center','VerticalAlignment','top','String',tags{j},...
        'FontName','Times New Roman','FontSize',10,'Color',[.1 .1 .1],'Clipping','off');
end
set(f,'PaperUnits','centimeters','PaperSize',[width height],...
    'PaperPosition',[0 0 width height],'PaperPositionMode','manual','InvertHardcopy','off');
drawnow;
if exist('savefig','file'), savefig(f,fullfile(folder,'Fig08.fig')); else, hgsave(f,fullfile(folder,'Fig08.fig')); end
print(f,fullfile(folder,'Fig08.pdf'),'-dpdf','-painters');
print(f,fullfile(folder,'Fig08.png'),'-dpng','-r300');
