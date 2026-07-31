function tangent_space_explorer
% TANGENT_SPACE_EXPLORER
% Interactive tangent-space visualization for z = f(x,y).
% Move p=(x0,y0,f(x0,y0)) and observe the normal, tangent plane,
% and one possible tangent-space basis.

fig = uifigure('Name','Tangent Space Explorer', ...
    'Position',[100 100 1100 700]);
ax = uiaxes(fig,'Position',[40 120 760 540]);
view(ax,3); grid(ax,'on'); axis(ax,'equal'); hold(ax,'on');
xlabel(ax,'x'); ylabel(ax,'y'); zlabel(ax,'z');

sx = uislider(fig,'Position',[850 500 200 3], ...
    'Limits',[-1.8 1.8],'Value',0.7);
sy = uislider(fig,'Position',[850 390 200 3], ...
    'Limits',[-1.8 1.8],'Value',-0.35);
uilabel(fig,'Position',[850 525 200 25],'Text','Point coordinate x');
uilabel(fig,'Position',[850 415 200 25],'Text','Point coordinate y');

sx.ValueChangingFcn = @(~,e) redraw(e.Value,sy.Value);
sy.ValueChangingFcn = @(~,e) redraw(sx.Value,e.Value);
sx.ValueChangedFcn  = @(~,e) redraw(e.Value,sy.Value);
sy.ValueChangedFcn  = @(~,e) redraw(sx.Value,e.Value);

redraw(sx.Value,sy.Value);

    function z = f(x,y)
        z = 0.45*(x.^2 - 0.7*y.^2) + 0.25*sin(1.5*x).*cos(y);
    end

    function [fx,fy] = gradf(x,y)
        fx = 0.9*x + 0.375*cos(1.5*x).*cos(y);
        fy = -0.63*y - 0.25*sin(1.5*x).*sin(y);
    end

    function redraw(x0,y0)
        cla(ax); hold(ax,'on');
        [X,Y] = meshgrid(linspace(-2,2,80));
        Z = f(X,Y);
        surf(ax,X,Y,Z,'EdgeColor','none','FaceAlpha',0.72);
        colormap(ax,parula);

        z0 = f(x0,y0);
        [fx,fy] = gradf(x0,y0);

        % F(x,y,z)=z-f(x,y), so grad F=(-fx,-fy,1).
        n = [-fx,-fy,1];
        n = n/norm(n);

        % One possible tangent basis. Many other bases span the same plane.
        t1 = [1,0,fx];
        t1 = t1/norm(t1);
        t2 = cross(n,t1);
        t2 = t2/norm(t2);

        [A,B] = meshgrid(linspace(-0.75,0.75,11));
        TPx = x0 + A*t1(1) + B*t2(1);
        TPy = y0 + A*t1(2) + B*t2(2);
        TPz = z0 + A*t1(3) + B*t2(3);
        surf(ax,TPx,TPy,TPz,'FaceAlpha',0.24,'EdgeColor','none');

        scatter3(ax,x0,y0,z0,90,'filled');
        quiver3(ax,x0,y0,z0,n(1),n(2),n(3),0.9, ...
            'LineWidth',2.5,'Color',[0.85 0.2 0.2]);
        quiver3(ax,x0,y0,z0,t1(1),t1(2),t1(3),0.9, ...
            'LineWidth',2.5,'Color',[0.05 0.55 0.45]);
        quiver3(ax,x0,y0,z0,t2(1),t2(2),t2(3),0.9, ...
            'LineWidth',2.5,'Color',[0.05 0.55 0.45]);

        title(ax,sprintf('p=(%.2f, %.2f, %.2f)',x0,y0,z0));
        xlim(ax,[-2.1 2.1]); ylim(ax,[-2.1 2.1]);
        zlim(ax,[-2.0 2.4]); view(ax,38,27); drawnow;
    end
end
