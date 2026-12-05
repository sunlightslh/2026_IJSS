function f=plot_Fig06
folder=fileparts(mfilename('fullpath'));
load(fullfile(folder,'FE_points.mat'),'FE');
delta=linspace(0,3,121);B=10.^(-4:3);force=zeros(8,numel(delta));
for j=1:8,force(j,:)=nh_path(12,B(j),0,delta);end
k=1/sqrt(12);fixed=sqrt(12)*tanh(k)/(1+.5*k*tanh(k))*delta;
relaxed=relaxed_path(12,delta);
f=figure('Theme','light','Color','w','Units','centimeters','Position',[1.984375 1.984375 11.509375 8.70479167],'NumberTitle','off','Name','bending_force');
positions=[0.16 0.17 0.585 0.76;0.825 0.17 0.025 0.76];
xlimits={[0 3],[0 1]};ylimits={[0 3.1],[-4.5 3.5]};
xticks={[0 0.5 1 1.5 2 2.5 3],[]};yticks={[0 1 2 3],[-4 -3 -2 -1 0 1 2 3]};
for j=1:2
 ax(j)=axes(f,'Position',positions(j,:),'FontName','Times New Roman','FontSize',12.998,...
  'LineWidth',.8,'TickDir','out','Box','on','TickLabelInterpreter','latex','Color','w','XColor','k','YColor','k');
 hold(ax(j),'on');set(ax(j),'XLim',xlimits{j},'YLim',ylimits{j},'XTick',xticks{j},'YTick',yticks{j});
end
cm=parula(256);colors=cm(round(linspace(1,210,8)),:);
for j=1:8
 plot(ax(1),delta,force(j,:),'Color',colors(j,:),'LineWidth',1.8);
 patch(ax(2),[0 1 1 0],[-.5 -.5 .5 .5]+j-5,colors(j,:),'EdgeColor','none');
end
for j=1:5
 plot(ax(1),FE{1}{j}.x,FE{1}{j}.y,'o','MarkerFaceColor',colors(j,:),'MarkerEdgeColor','k','MarkerSize',5,'LineWidth',.6);
end
h(1)=plot(ax(1),NaN,NaN,'Color',[.35 .35 .35],'LineWidth',1.8);
h(2)=plot(ax(1),NaN,NaN,'o','MarkerFaceColor',[.6 .6 .6],'MarkerEdgeColor','k','MarkerSize',5,'LineWidth',.6);
h(3)=plot(ax(1),delta,fixed,'k--','LineWidth',1.4);
h(4)=plot(ax(1),delta,relaxed,'k:','LineWidth',1.8);
plot(ax(1),FE{1}{6}.x,FE{1}{6}.y,'o','MarkerFaceColor',colors(6,:),'MarkerEdgeColor','k','MarkerSize',5,'LineWidth',.6);
ax(2).YAxisLocation='right';ax(2).YTickLabel=arrayfun(@(v)sprintf('$10^{%d}$',v),-4:3,'UniformOutput',false);ax(2).TickLength=[0 0];
xlabels={'$\bar\delta=\delta/h$',''};ylabels={'$f=F_x/(G\ell)$','$\mathcal B$'};
xpos=[1.50000143 -0.378835103 -1;0.500000477 -4.77602557 1];ypos=[-0.290531839 1.55000143 -1;5.36869802 -0.499996185 1];
for j=1:2
 xlabel(ax(j),xlabels{j},'Interpreter','latex','Units','data','Position',xpos(j,:));
 ylabel(ax(j),ylabels{j},'Interpreter','latex','Units','data','Position',ypos(j,:));
end
lg=legend(ax(1),h,{'Reduced model','Beam--layer FE','Fixed thickness','Normal relaxation'},'Interpreter','latex','FontSize',11.737,'Box','off');
lg.ItemTokenSize=[15 8];lg.Position=[0.181743468 0.65648764 0.336871981 0.241660485];
drawnow;savefig(f,fullfile(folder,'Fig06.fig'));
exportgraphics(f,fullfile(folder,'Fig06.pdf'),'ContentType','vector','BackgroundColor','white','Units','points','Width',295,'Height',221.99);
exportgraphics(f,fullfile(folder,'Fig06.png'),'Resolution',250,'BackgroundColor','white');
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

function force=relaxed_path(Y,delta)
gamma=linspace(0,3,3001);lambda=ones(size(gamma));
for j=2:numel(gamma)
 g=gamma(j);
 lambda(j)=fzero(@(l)l^(1/3)-(2+g^2+l^2)/(3*l^(5/3))+13/6*(l-1),[1,4]);
end
q=griddedInterpolant(gamma,gamma.*lambda.^(-2/3),'pchip');
options=bvpset('RelTol',1e-9,'AbsTol',1e-11);
sol=bvpinit(linspace(0,1,101),[0;0]);force=zeros(size(delta));
for j=2:numel(delta)
 sol=bvp4c(@(x,z)[z(2)/Y;q(z(1))],@(a,b)[a(2);b(1)+.5*b(2)/Y-delta(j)],sol,options);
 force(j)=sol.y(2,end);
end
end
