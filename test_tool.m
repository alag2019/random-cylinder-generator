for per = [false true]
    [x,y,ok] = random_cylinders(1200,100,2.2,per,7); assert(ok && numel(x) == 1200);
    dx = abs(x-x'); dy = abs(y-y'); if per, dx = min(dx,100-dx); dy = min(dy,100-dy); end
    D = hypot(dx,dy)+1e9*eye(1200); assert(min(D(:)) >= 2.2,'minimum distance');
    assert(all(x >= 0 & x <= 100 & y >= 0 & y <= 100),'box');
end
a = random_cylinders(50,100,4,false,3); b = random_cylinders(50,100,4,false,3); assert(isequal(a,b),'repeatable');
[x,~,ok] = random_cylinders(1000,10,2,false,1,2e4); assert(~ok && numel(x) < 34,'reports failure when full');
x = random_cylinders(2000,100,0.5); assert(abs(mean(x)-50) < 3 && abs(std(x)-28.9) < 1.5,'uniform');
disp('PASS random-cylinder-generator');
