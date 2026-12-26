clear; close all; a = 1; L = 100*a; N = 1200; tic;
[x,y,ok] = random_cylinders(N,L,2.2*a,true); r = a;
fprintf('%d cylinders in %.2f s (complete: %d), filling fraction %.3f\n',numel(x),toc,ok,numel(x)*pi*r^2/L^2);
writematrix([x y r*ones(size(x))],'cylinders.csv');
t = linspace(0,2*pi,30); figure('Color','w'); patch((x+r*cos(t))',(y+r*sin(t))',[0.2 0.4 0.8],'EdgeColor','none');
axis equal; axis([0 L 0 L]); box on; xlabel('x'); ylabel('y'); saveas(gcf,'example.png');
