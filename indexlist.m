function L = indexlist(V,i,tol)
if nargin<3
    tol = 0;
end
L = 0;
k = 1;
for j = 1:length(V)
    if V(j)==i || (V(j)<=i+tol && V(j)>=i-tol),
        L(k) = j;
        k = k+1;
    end
end