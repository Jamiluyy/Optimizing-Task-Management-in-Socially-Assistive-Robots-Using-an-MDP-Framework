function p = probcalcSAR3mu_g2(d1, d2, d3, g1, g2, g3, d1n, d2n, d3n, g1n, g2n, g3n)
% prob values for the action mu_g2
c1 = 1; c2 = 0.8; c3 = 0.2; c4 = 0.5; c5 = 0.05;
x1 = 1; x2 = 0.9; x3 = 0.7; x4 = 0.1;

pd1n1 = c1*d1 + (d1==0)*(c3*(g1==1) + c5*(g1==0));
pd1n0 = 1 - pd1n1;
pd2n1 = c1*d2 + (d2==0)*(c3*(g2==1) +  c5*(g2==0));
pd2n0 = 1 - pd2n1;
pd3n1 = c1*d3 + (d3==0)*(c3*(g3==1) + c5*(g3==0));
pd3n0 = 1 - pd3n1;

pg1n1 = x2*(g1==1) + x4*(g1==0);    % pg1n1 = (g1==1) + 0.7*(g1==0);
pg1n0 = 1 - pg1n1;
pg2n1 = x1*g2 + x3*(g2==0);         % pg1n1 = (g1==1) + 0.7*(g1==0);
pg2n0 = 1 - pg2n1;
pg3n1 = x2*(g3==1) + x4*(g3==0);    % pg1n1 = (g1==1) + 0.7*(g1==0);
pg3n0 = 1 - pg3n1;

pd1n = pd1n1*(d1n==1) + pd1n0*(d1n==0);
pd2n = pd2n1*(d2n==1) + pd2n0*(d2n==0);
pd3n = pd3n1*(d3n==1) + pd3n0*(d3n==0);
pg1n = pg1n1*(g1n==1) + pg1n0*(g1n==0);
pg2n = pg2n1*(g2n==1) + pg2n0*(g2n==0);
pg3n = pg3n1*(g3n==1) + pg3n0*(g3n==0);
p = pd1n*pd2n*pd3n*pg1n*pg2n*pg3n;
