function [x,y,ok] = random_cylinders(N,L,dmin,periodic,seed,maxtry)
%RANDOM_CYLINDERS  N random centres in an L x L box with minimum distance dmin.
%   Random sequential addition with a neighbour grid, so the cost per trial is constant.
%   periodic  true to apply the minimum distance across the box edges (default false)
%   seed      random seed for repeatable structures (default 1)
%   maxtry    trials before giving up (default 2e6); ok = false if N was not reached
if nargin < 4, periodic = false; end
if nargin < 5, seed = 1; end
if nargin < 6, maxtry = 2e6; end
s = RandStream('twister','Seed',seed); m = max(1,floor(L/(dmin/sqrt(2)))+1); h = L/m;
cellid = zeros(m); x = zeros(N,1); y = x; n = 0; r = 3; tries = 0; pool = zeros(0,2); ip = 1;
while n < N && tries < maxtry
    if ip > size(pool,1), pool = L*rand(s,1e4,2); ip = 1; end
    p = pool(ip,:); ip = ip+1; tries = tries+1;
    ci = min(m,floor(p(1)/h)+1); cj = min(m,floor(p(2)/h)+1);
    if periodic, I = unique(mod(ci-r-1:ci+r-1,m)+1); J = unique(mod(cj-r-1:cj+r-1,m)+1);
    else, I = max(1,ci-r):min(m,ci+r); J = max(1,cj-r):min(m,cj+r); end
    q = cellid(I,J); q = q(q > 0);
    dx = abs(x(q)-p(1)); dy = abs(y(q)-p(2));
    if periodic, dx = min(dx,L-dx); dy = min(dy,L-dy); end
    if all(dx.^2+dy.^2 >= dmin^2), n = n+1; x(n) = p(1); y(n) = p(2); cellid(ci,cj) = n; end
end
ok = n == N; x = x(1:n); y = y(1:n);
end
