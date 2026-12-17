clc; close all;
% tic
J = RewardSAR3();
N = NextStateSAR3();
Td1 = TransProbSAR3mu_d1();
Td2 = TransProbSAR3mu_d2();
Td3 = TransProbSAR3mu_d3();
Tg1 = TransProbSAR3mu_g1();
Tg2 = TransProbSAR3mu_g2();
Tg3 = TransProbSAR3mu_g3();
Tnoop = TransProbSAR3mu_noop();
gamma = 0.95;
V = J;
P = V;
itr = 0;
err = 1e2;
v = zeros(1,64);
while (abs(err)>1e-6)
    Vp = V;
    for i = 1:length(J)
        for k = 1:64
            v(k) = V(N(i,k));
        end
        V(i) = vcalcSAR3(gamma,v,Td1(i,:),Td2(i,:),Td3(i,:),Tg1(i,:),Tg2(i,:),Tg3(i,:),Tnoop(i,:),J(i));
    end
    itr = itr+1;
    err = norm(V-Vp);
end
for j = 1:length(J)
    for k = 1:64
        v(k) = V(N(j,k));
    end
    P(j) = pcalcSAR3(gamma,v,Td1(j,:),Td2(j,:),Td3(j,:),Tg1(j,:),Tg2(j,:),Tg3(j,:),Tnoop(j,:),J(j));
end
save('PSAR3','P');
save('VSAR3','V');
% tD = toc