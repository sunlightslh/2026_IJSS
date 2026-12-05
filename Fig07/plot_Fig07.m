function f=plot_Fig07
folder=fileparts(mfilename('fullpath'));
load(fullfile(folder,'FE_points.mat'),'FE');
delta=linspace(0,3,121);Y=[12 1.2 .12];x=linspace(0,1,2001);ratio=zeros(3,121);traction=zeros(3,2001);
for j=1:3
 [force,sol]=nh_path(Y(j),.01,0,delta);k=1/sqrt(Y(j));k1=sqrt(Y(j))*tanh(k)/(1+.5*k*tanh(k));
 ratio(j,:)=[1 force(2:end)./(k1*delta(2:end))];z=deval(sol,x);traction(j,:)=z(1,:).*(1+z(2,:)).^(-2/3)/force(end);
end
f=figure('Theme','light','Color','w','Units','centimeters','Position',[2.01083333 2.01083333 21.0079167 8.59895833],'NumberTitle','off','Name','axial_transfer');
positions=[0.105 0.22 0.36 0.7;0.605 0.22 0.36 0.7];
xlimits={[0 3],[0 1]};ylimits={[0.78 1.012],[0 3.1]};
xticks={[0 1 2 3],[0 0.25 0.5 0.75 1]};yticks={[0.8 0.85 0.9 0.95 1],[0 1 2 3]};
for j=1:2
 ax(j)=axes(f,'Position',positions(j,:),'FontName','Times New Roman','FontSize',10,...
  'LineWidth',.8,'TickDir','in','Box','on','TickLabelInterpreter','latex','Color','w','XColor','k','YColor','k');
 hold(ax(j),'on');set(ax(j),'XLim',xlimits{j},'YLim',ylimits{j},'XTick',xticks{j},'YTick',yticks{j});
end
colors=[.274 .228 .8612;.1252 .7552 .695;.9946 .7407 .2394];markers={'o','s','^'};
for j=1:3
 h(j)=plot(ax(1),delta,ratio(j,:),'Color',colors(j,:),'LineWidth',1.8);
 plot(ax(2),x,traction(j,:),'Color',colors(j,:),'LineWidth',1.8);
 for a=1:2
  plot(ax(a),FE{a}{j}.x,FE{a}{j}.y,markers{j},'MarkerFaceColor',colors(j,:),'MarkerEdgeColor','k','MarkerSize',5,'LineWidth',.6);
 end
end
kind(1)=plot(ax(2),NaN,NaN,'Color',[.35 .35 .35],'LineWidth',1.8);
kind(2)=plot(ax(2),NaN,NaN,'o','MarkerFaceColor',[.6 .6 .6],'MarkerEdgeColor','k','MarkerSize',5);
yline(ax(1),1,'k:','LineWidth',1,'HandleVisibility','off');
xlabels={'$\bar\delta=\delta/h$','$X=x/\ell$'};ylabels={'$f/f_{\mathrm{fixed}}$','$\bar q/f$'};
xpos=[1.50000143 0.757117104 -1;0.500000477 -0.305762457 -1];ypos=[-0.159992859 0.500000477 0;-0.159992859 0.500000477 0];
for j=1:2
 xlabel(ax(j),xlabels{j},'Interpreter','latex','Units','data','Position',xpos(j,:));
 ylabel(ax(j),ylabels{j},'Interpreter','latex','Units','normalized','Position',ypos(j,:));
 text(ax(j),ypos(j,1),1,sprintf('(%c)',96+j),'Units','normalized','HorizontalAlignment','center',...
  'VerticalAlignment','top','Clipping','off','Interpreter','latex','FontName','Times New Roman','FontSize',11,'Tag','PanelLetter');
end
lg=legend(ax(1),h,{'$\mathcal Y=12$','$\mathcal Y=1.2$','$\mathcal Y=0.12$'},'Interpreter','latex','FontSize',10,'Box','off');
lg.ItemTokenSize=[18 8];lg.Position=[0.117978689 0.251177418 0.112172405 0.160839828];
lg=legend(ax(2),kind,{'Reduced model','Beam--layer FE'},'Interpreter','latex','FontSize',9.5,'Box','off');
lg.ItemTokenSize=[18 8];lg.Position=[0.617978689 0.781053201 0.145914703 0.106609343];
drawnow;savefig(f,fullfile(folder,'Fig07.fig'));
exportgraphics(f,fullfile(folder,'Fig07.pdf'),'ContentType','vector','BackgroundColor','white','Units','points','Width',565,'Height',206);
exportgraphics(f,fullfile(folder,'Fig07.png'),'Resolution',250,'BackgroundColor','white');
end

function [force,sol]=nh_path(Y,B,e,delta)
options=bvpset('RelTol',1e-8,'AbsTol',1e-10,'NMax',20000);
sol=bvpinit(linspace(0,1,101),zeros(6,1));force=zeros(size(delta));
for j=2:numel(delta)
 sol=bvp4c(@(x,z)nh_equilibrium(z,Y,B,e),@(a,b)beam_ends(a,b,Y,B,e,delta(j)),sol,options);
 force(j)=sol.y(6,end);
end
end

function dz=nh_equilibrium(z,Y,B,e)
lambda=max(1+z(2),.01);gamma=z(1);
q=gamma*lambda^(-2/3);
p=lambda^(1/3)-(2+gamma^2+lambda^2)/(3*lambda^(5/3))+13/6*(lambda-1);
curvature=(z(4)+e*z(6))/B;
dz=[z(6)/Y+e*curvature;z(3);curvature;z(5);-p;q];
end

function r=beam_ends(a,b,Y,B,e,delta)
D=.5;curvature=(b(4)+e*b(6))/B;
r=[a(4:6);b(1)+D*b(6)/Y-e*b(3)-delta;
 b(3)+D*curvature+D^2*b(5)/(2*B);
 b(2)+D*b(3)+D^2*curvature/2+D^3*b(5)/(6*B)];
end
