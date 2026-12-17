function p = probcalcSAR3(d1, d2, d3, g1, g2, g3, d1n, d2n, d3n, g1n, g2n, g3n)
% p(d1/g1,mud1)
% p(g1/mug1)
% prob values for the action mu_d1
pd1n1 = d1 + (d1==0)*(0.8*(g1==1) + 0.5*(g1==0));
pd1n0 = 1 - pd1n1;
pd2n1 = d2 + (d2==0)*(0.4*(g2==1) + 0.05*(g2==0));
pd2n0 = 1 - pd2n1;
pd3n1 = d3 + (d3==0)*(0.4*(g3==1) + 0.05*(g3==0));
pd3n0 = 1 - pd3n1;

pg1n1 = 0.9*(g1==1) + 0.1*(g1==0);
pg1n0 = 1 - pg1n1;
pg2n1 = 0.9*(g2==1) + 0.1*(g2==0);
pg2n0 = 1 - pg2n1;
pg3n1 = 0.9*(g3==1) + 0.1*(g3==0);
pg3n0 = 1 - pg3n1;

pd1n = pd1n1*(d1n==1) + pd1n0*(d1n==0);
pd2n = pd2n1*(d2n==1) + pd2n0*(d2n==0);
pd3n = pd3n1*(d3n==1) + pd3n0*(d3n==0);
pg1n = pg1n1*(g1n==1) + pg1n0*(g1n==0);
pg2n = pg2n1*(g2n==1) + pg2n0*(g2n==0);
pg3n = pg3n1*(g3n==1) + pg3n0*(g3n==0);
p = pd1n*pd2n*pd3n*pg1n*pg2n*pg3n;





% pg1n1 = (0.7*(g1==1)+0.1*(g1==0))*(g1==0) + ((g1==1)+Y*(g1==0))*(g1==1);
% pg1n2 = 1 - pg1n1;
% pg1n = pg1n1*(g1==1) + pg1n2*(g1==0);
% 
% pg2n1 = (0.7*(g2==1)+X*(g2==0))*(g2==0) + ((g2==1)+Y*(g2==0))*(g2==1);
% pg2n2 = 1 - pg2n1;
% pg2n = pg2n1*(g2==1) + pg2n2*(g1==0);
% 
% pg3n1 = (0.7*(g3==1)+X*(g3==0))*(g3==0) + ((g3==1)+Y*(g3==0))*(g3==1);
% pg3n2 = 1 - pg3n1;
% pg3n = pg3n1*(g3==1) + pg3n2*(g3==0);
% 
% if g1==1
%     if a==g1n
%         p(g1==1)=1;
%     else
%         p(g1==1)=0.9;
%     end
% else
%      if a==g1n
%          p(g1==1)=0.7;
%      else
%          p(g1==1)=0.1;
%      end
% end
% 
% if d1==1
%     p(d==1)=1;
% else
%     if (g1==1) && (a==d1n)
%         p(d==1)=0.8;
%     elseif (g1==1) && (a~=d1n)
%         p(d==1)=0.4;
%     elseif (g1==0) && (a==d1n)
%         p(d1==1)=0.5;
%     else
%         p(d1==1)=0.05;
%     end
% end
