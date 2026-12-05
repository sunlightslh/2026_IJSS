function f=plot_FigB1
folder=fileparts(mfilename('fullpath'));
load(fullfile(folder,'FE_points.mat'),'FE');
delta=linspace(0,3,121);[force,sol]=nh_path(12,.01,.05,delta);
x=linspace(0,1,801);z=deval(sol,x);s=linspace(0,.5,401);s=s(2:end);
curvature=(z(4,end)+.05*z(6,end))/.01;
W=[z(2,:),z(2,end)+s*z(3,end)+s.^2*curvature/2+s.^3*z(5,end)/(.06)];X=[x,1+s];
lambda=1+z(2,:);q=z(1,:).*lambda.^(-2/3);
p=lambda.^(1/3)-(2+z(1,:).^2+lambda.^2)./(3*lambda.^(5/3))+13/6*(lambda-1);
centers=.01:.002:.99;qbar=window_average(x,q,centers,.02);pbar=window_average(x,p,centers,.02);
f=figure('Theme','light','Color','w','Units','centimeters','Position',[2.01083333 2.01083333 16.0072917 12.8058333],'NumberTitle','off','Name','epsilon_validation');
positions=[0.12 0.58 0.36 0.35;0.62 0.58 0.36 0.35;0.12 0.14 0.36 0.35;0.62 0.14 0.36 0.35];
xlimits={[0 3],[0 1.5],[0 1],[0 1]};ylimits={[0 2.4],[-0.06 0.78],[1.5 2.6],[-1.5 1]};
xticks={[0 1 2 3],[0 0.5 1 1.5],[0 0.25 0.5 0.75 1],[0 0.25 0.5 0.75 1]};yticks={[0 0.5 1 1.5 2],[0 0.2 0.4 0.6],[1.6 1.8 2 2.2 2.4 2.6],[-1.5 -1 -0.5 0 0.5 1]};
for j=1:4
 ax(j)=axes(f,'Position',positions(j,:),'FontName','Times New Roman','FontSize',9,...
  'LineWidth',.8,'TickDir','out','Box','on','TickLabelInterpreter','latex','Color','w','XColor','k','YColor','k');
 hold(ax(j),'on');set(ax(j),'XLim',xlimits{j},'YLim',ylimits{j},'XTick',xticks{j},'YTick',yticks{j});
end
colors=[.274 .228 .8612;.1252 .7552 .695;.9946 .7407 .2394];
xx={delta,X,centers,centers};yy={force,W,qbar,pbar};
for a=1:4
 h(1,a)=plot(ax(a),xx{a},yy{a},'k-','LineWidth',1.5);
 for j=1:3
  h(j+1,a)=plot(ax(a),FE{a}{j}.x,FE{a}{j}.y,'o','MarkerFaceColor',colors(j,:),'MarkerEdgeColor','k','MarkerSize',4.4);
 end
end
xlabels={'$\bar\delta=\delta/h$','$X=x/\ell$','$X=x/\ell$','$X=x/\ell$'};ylabels={'$f=F_x/(G\ell)$','$W=w/h$','$\bar q=q/G$','$\bar p=p/G$'};
xpos=[1.50000143 -0.296617626 -1;0.750000715 -0.163816168 -1;0.500000477 1.36359097 -1;0.500000477 -1.81002053 -1];ypos=[-0.154308218 0.500000477 0;-0.172680916 0.500000477 0;-0.154308218 0.500000477 0;-0.172680916 0.500000477 0];
for j=1:4
 xlabel(ax(j),xlabels{j},'Interpreter','latex','Units','data','Position',xpos(j,:));
 ylabel(ax(j),ylabels{j},'Interpreter','latex','Units','normalized','Position',ypos(j,:));
 text(ax(j),ypos(j,1),1,sprintf('(%c)',96+j),'Units','normalized','HorizontalAlignment','center',...
  'VerticalAlignment','top','Clipping','off','Interpreter','latex','FontName','Times New Roman','FontSize',9,'Tag','PanelLetter');
end
lg=legend(ax(1),h(:,1),{'Leading model','$\varepsilon=0.1$','$\varepsilon=0.01$','$\varepsilon=0.001$'},'Interpreter','latex','FontSize',8.5,'Box','off');
lg.ItemTokenSize=[16 8];lg.Position=[0.133819171 0.788618088 0.17103681 0.12470485];
drawnow;savefig(f,fullfile(folder,'FigB1.fig'));
exportgraphics(f,fullfile(folder,'FigB1.pdf'),'ContentType','vector','BackgroundColor','white','Units','points','Width',435,'Height',319);
exportgraphics(f,fullfile(folder,'FigB1.png'),'Resolution',250,'BackgroundColor','white');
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

function values=window_average(x,y,centers,width)
F=cumtrapz(x,y);slope=diff(y)./diff(x);
hi=primitive(centers+width/2,x,y,F,slope);lo=primitive(centers-width/2,x,y,F,slope);
values=(hi-lo)/width;
end

function Fq=primitive(q,x,y,F,slope)
j=discretize(q,x);j(q>=x(end))=numel(x)-1;t=q-x(j);
Fq=F(j)+y(j).*t+.5*slope(j).*t.^2;
end
