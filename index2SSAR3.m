function S = index2SSAR3(i)
S(1) = rem(floor3(i,32),2);
S(2) = rem(floor3(i,16),2);
S(3) = rem(floor3(i,8),2);
S(4) = rem(floor3(i,4),2);
S(5) = rem(floor3(i,2),2);
S(6) = rem(floor3(i,1),2);