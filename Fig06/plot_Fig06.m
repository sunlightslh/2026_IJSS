folder=fileparts(mfilename('fullpath'));
load(fullfile(folder,'plot_data.mat'),'D');
f=figure('Visible','on');
fields=get(f);
for n=1:2:numel(D.figure)
    if isfield(fields,D.figure{n}),set(f,D.figure{n},D.figure{n+1});end
end
for j=1:numel(D.axes)
    A=D.axes{j};
    ax=axes('Parent',f);
    fields=get(ax);
    for n=1:2:numel(A.props)
        if isfield(fields,A.props{n}),set(ax,A.props{n},A.props{n+1});end
    end
    hold(ax,'on');
    for k=1:numel(A.objects)
        P=A.objects{k};
        switch P.type
            case 'line'
                obj=line('Parent',ax,'XData',P.x,'YData',P.y);
            case 'patch'
                obj=patch('Parent',ax,'XData',P.x,'YData',P.y);
            case 'text'
                obj=text('Parent',ax);
        end
        fields=get(obj);
        for n=1:2:numel(P.props)
            if isfield(fields,P.props{n}),set(obj,P.props{n},P.props{n+1});end
        end
    end
    label_names={'XLabel','YLabel','Title'};
    for k=1:3
        obj=get(ax,label_names{k});
        P=A.labels{k};
        fields=get(obj);
        for n=1:2:numel(P)
            if isfield(fields,P{n}),set(obj,P{n},P{n+1});end
        end
    end
end
set(f,'PaperUnits','points','PaperSize',[295 222], ...
    'PaperPosition',[-17.5 -4 316 238],'PaperPositionMode','manual');
drawnow;
if exist('savefig','file')
    savefig(f,fullfile(folder,'Fig06.fig'));
else
    hgsave(f,fullfile(folder,'Fig06.fig'));
end
print(f,fullfile(folder,'Fig06.pdf'),'-dpdf','-painters');
print(f,fullfile(folder,'Fig06.png'),'-dpng','-r200');
