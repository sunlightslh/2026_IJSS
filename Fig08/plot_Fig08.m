function f=plot_Fig08
folder=fileparts(mfilename('fullpath'));
Y=12;c=3.5;a=1/3;D=.5;k=1/sqrt(Y);
A=1/(cosh(k)+D*k*sinh(k));u1=@(x)A*cosh(k*x);
j=1:5;coeff=[.5 1/180 11/(1050*3^4) 19/(7000*3^6) 519/(673750*3^8)];
mu=1/(2*sum(j.*coeff.*3.^(j-1)));b=2*mu*sum(j.*(j-1).*coeff.*3.^(j-2));
I4=integral(@(x)u1(x).^4,0,1,'AbsTol',1e-12,'RelTol',1e-12);
B=unique([logspace(-5,3,241),linspace(.5,4,141),.3 .5 1 1.25 1.5 2 3 5 10]);
relaxation=zeros(size(B));options=bvpset('RelTol',1e-9,'AbsTol',1e-11,'NMax',20000);
for j=1:numel(B)
 sol=bvp4c(@(x,z)[z(2);z(3)/B(j);z(4);u1(x)^2-c*z(1)],...
  @(za,zb)[za(3:4);zb(2)+D*zb(3)/B(j)+D^2*zb(4)/(2*B(j));...
  zb(1)+D*zb(2)+D^2*zb(3)/(2*B(j))+D^3*zb(4)/(6*B(j))],...
  bvpinit(linspace(0,1,101),zeros(4,1)),options);
 S=integral(@(x)u1(x).^2.*deval(sol,x,1),0,1,'AbsTol',1e-11,'RelTol',1e-10);
 relaxation(j)=2*a^2*S;
end
shear=b*I4*ones(size(B));k3=shear-relaxation;
f=figure('Theme','light','Color','w','Units','centimeters','Position',[2.01083333 2.01083333 11.0066667 8.493125],'NumberTitle','off','Name','weak_nonlinear');
positions=[0.17 0.17 0.8 0.775];
xlimits={[0.001 100]};ylimits={[-0.035 0.055]};
xticks={[0.001 0.01 0.1 1 10 100]};yticks={[-0.02 0 0.02 0.04]};
for j=1:1
 ax(j)=axes(f,'Position',positions(j,:),'FontName','Times New Roman','FontSize',11,...
  'LineWidth',.8,'TickDir','in','Box','on','TickLabelInterpreter','latex','Color','w','XColor','k','YColor','k');
 hold(ax(j),'on');set(ax(j),'XLim',xlimits{j},'YLim',ylimits{j},'XTick',xticks{j},'YTick',yticks{j});
end
ax(1).XScale='log';
colors=[.9606 .7285 .2312;.154 .5902 .9218;.5044 .7993 .348];
curves=[shear;relaxation;k3];styles={'--','-.','-'};widths=[1.5 1.5 1.8];
for j=1:3,h(j)=plot(ax(1),B,curves(j,:),styles{j},'Color',colors(j,:),'LineWidth',widths(j));end
yline(ax(1),0,':','Color',[.6 .6 .6],'HandleVisibility','off');
xlabels={'$\mathcal B$'};ylabels={'Cubic coefficient'};
xpos=[0.5 -0.105 0];ypos=[-0.149240896 0.500000477 0];
for j=1:1
 xlabel(ax(j),xlabels{j},'Interpreter','latex','Units','normalized','Position',xpos(j,:));
 ylabel(ax(j),ylabels{j},'Interpreter','latex','Units','normalized','Position',ypos(j,:));
end
lg=legend(ax(1),h,{'$b\mathcal I_4$','$2a^2\mathcal S$','$k_{(3)}$'},'Interpreter','latex','FontSize',10.5,'Box','off');
lg.ItemTokenSize=[16 8];lg.Position=[0.67 0.195 0.28 0.255];
drawnow;savefig(f,fullfile(folder,'Fig08.fig'));
exportgraphics(f,fullfile(folder,'Fig08.pdf'),'ContentType','vector','BackgroundColor','white','Units','points','Width',309,'Height',222.99);
exportgraphics(f,fullfile(folder,'Fig08.png'),'Resolution',250,'BackgroundColor','white');
end
