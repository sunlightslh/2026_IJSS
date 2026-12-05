function f=plot_Fig01
folder=fileparts(mfilename('fullpath'));
f=figure('Theme','light','Visible','on','Units','centimeters','Position',[2 2 16 8.0],'Color','w');
ax=axes(f,'Position',[.015 .04 .975 .92]);set(ax,'FontName','Times New Roman','FontSize',10,'DefaultTextInterpreter','latex','DefaultTextFontName','Helvetica','DefaultTextColor','k');hold(ax,'on');axis(ax,'equal');axis(ax,'off');
xlim(ax,[-.8 11.6]);ylim(ax,[-3.8 2.1]);
layer=[.993 .82 .13];
fill(ax,[0 7 7 0],[.2 .2 .65 .65],layer,'EdgeColor','k','LineWidth',1);
fill(ax,[0 10 10 0],[.65 .65 1.3 1.3],'w','EdgeColor','k','LineWidth',1);
plot(ax,[0 10],[.975 .975],'k--','LineWidth',.7);
for xx=0:.25:7,plot(ax,[xx xx-.14],[.2 .04],'k-','LineWidth',.55);end
dim(ax,[-.4 .2],[-.4 .65],'$h$',[-.65 .425]);
dim(ax,[7.45 .65],[7.45 1.3],'$t$',[7.72 .975]);
dim(ax,[5.9 .65],[5.9 .975],'$e$',[6.17 .81]);
for xx=[0 7 10],plot(ax,[xx xx],[.15 -.65],':','Color',[.55 .55 .55],'LineWidth',.6);end
dim(ax,[0 -.18],[7 -.18],'$\ell$',[3.5 -.14]);
dim(ax,[0 -.6],[10 -.6],'$L$',[5 -.56]);
plot(ax,[10 10],[.53 1.42],'k-','LineWidth',1.7);
text(ax,-.55,1.42,'(a)','FontSize',11.5,'VerticalAlignment','top','HorizontalAlignment','center');
shift=-3.1;
xx=linspace(.4,7.3,150);s=(xx-.4)/(7.3-.4);
yy=.65+.85*(1-s).^3;
fill(ax,[0 xx 7],[.2 yy .2]+shift,layer,'EdgeColor','k','LineWidth',1);
xb=[xx 10.4];yb=[yy .65];
fill(ax,[xb fliplr(xb)],[yb fliplr(yb+.65)]+shift,'w','EdgeColor','k','LineWidth',1);
plot(ax,xb,yb+.325+shift,'k--','LineWidth',.7);
plot(ax,[0 10.4],[.65 .65]+shift,':','Color',[.5 .5 .5],'LineWidth',.7);
plot(ax,[0 7],[.2 .2]+shift,'k-','LineWidth',1);
for xx0=0:.25:7,plot(ax,[xx0 xx0-.14],[.2 .04]+shift,'k-','LineWidth',.55);end
plot(ax,[10.4 10.4],[.53 1.42]+shift,'k-','LineWidth',1.7);
arrow(ax,[10.65 .975+shift],[11.5 .975+shift]);
text(ax,11.05,1.24+shift,'$\delta$','HorizontalAlignment','center',...
 'VerticalAlignment','middle','FontSize',12,'BackgroundColor','none','Tag','PrescribedTranslation');
arrow(ax,[-.55 .2+shift],[-.55 1.05+shift]);text(ax,-.55,1.27+shift,'$z$','HorizontalAlignment','center','FontSize',11);
arrow(ax,[-.55 .2+shift],[.25 .2+shift]);text(ax,.35,.02+shift,'$x$','FontSize',11);
plot(ax,[0 .4],[1.5 1.5]+shift,':','Color',[.5 .5 .5],'LineWidth',.6);
plot(ax,[0 0],[.65 1.5]+shift,':','Color',[.5 .5 .5],'LineWidth',.6);
dim(ax,[0 .65+shift],[.4 .65+shift],'$u$',[.2 .43+shift]);
dim(ax,[.4 .65+shift],[.4 1.5+shift],'$w$',[.68 1.08+shift]);
text(ax,-.55,2.15+shift,'(b)','FontSize',11.5,'VerticalAlignment','top','HorizontalAlignment','center');
set(ax,'Color','w','XColor','k','YColor','k');
set(findall(f,'Type','text'),'Color','k');
drawnow;
savefig(f,fullfile(folder,'Fig01.fig'));
exportgraphics(f,fullfile(folder,'Fig01.pdf'),'ContentType','vector','BackgroundColor','white','Units','points','Width',438,'Height',166.99);
exportgraphics(f,fullfile(folder,'Fig01.png'),'Resolution',300,'BackgroundColor','white');
end
function arrow(ax,a,b,twoheads)
if nargin<4,twoheads=false;end
v=b-a;len=norm(v);v=v/len;n=[-v(2) v(1)];
hl=min(.11,.24*len);hw=.045*(hl/.11);sw=.011;
if twoheads
 xy=[a;a+hl*v+hw*n;a+hl*v+sw*n;b-hl*v+sw*n; ...
     b-hl*v+hw*n;b;b-hl*v-hw*n;b-hl*v-sw*n; ...
     a+hl*v-sw*n;a+hl*v-hw*n];
else
 xy=[a+sw*n;b-hl*v+sw*n;b-hl*v+hw*n;b; ...
     b-hl*v-hw*n;b-hl*v-sw*n;a-sw*n];
end
patch(ax,xy(:,1),xy(:,2),'k','EdgeColor','none','Tag','ArrowGeometry');
end
function dim(ax,a,b,label,pos)
arrow(ax,a,b,true);
face='white';
if ismember(string(label),["$u$","$w$","$e$"]), face='none'; end
text(ax,pos(1),pos(2),label,'HorizontalAlignment','center','VerticalAlignment','middle','FontSize',12,'BackgroundColor',face,'Margin',.1);
end
