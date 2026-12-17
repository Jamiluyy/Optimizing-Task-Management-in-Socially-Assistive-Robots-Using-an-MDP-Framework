clc; close all;
load('PSAR3.mat');
N = NextStateSAR3();
Td1 = TransProbSAR3mu_d1();
Td2 = TransProbSAR3mu_d2();
Td3 = TransProbSAR3mu_d3();
Tg1 = TransProbSAR3mu_g1();
Tg2 = TransProbSAR3mu_g2();
Tg3 = TransProbSAR3mu_g3();
Tnoop = TransProbSAR3mu_noop();
S = [0 0 0 0 0 0]; %initial state 1 (d1,d2,d3,g1,g2,g3)
% S = [1 0 1 0 1 0];
k = 20; % no of dcision epochs
p = 1;
pt = 1;
nextstate = zeros(k,6);
nextstate(1,:) = S;
V = zeros(k,1);
for q = 1:k
    i = S2indexSAR3(S);
    pt = pt*p;
    if q == 1
        V(q) = J(i);
    else
        V(q) = J(i) + V(q-1)*pt;
    end
    a = P(i);
    if a==1
        f = findmax3(Td1(i,:));
        S = index2SSAR3(N(i,f));
        p = Td1(i,f);
    elseif a==2
        f = findmax3(Td2(i,:));
        S = index2SSAR3(N(i,f));
        p = Td2(i,f);
    elseif a==3
        f = findmax3(Td3(i,:));
        S = index2SSAR3(N(i,f));
        p = Td3(i,f);
    elseif a==4
        f = findmax3(Tg1(i,:));
        S = index2SSAR3(N(i,f));
        p = Tg1(i,f);
    elseif a==5
        f = findmax3(Tg2(i,:));
        S = index2SSAR3(N(i,f));
        p = Tg2(i,f);
    elseif a==6
        f = findmax3(Tg3(i,:));
        S = index2SSAR3(N(i,f));
        p = Tg3(i,f);
    else
        f = findmax3(Tnoop(i,:));
        S = index2SSAR3(N(i,f));
        p = Tnoop(i,f);
    end
    nextstate(q+1,:) = S;
end
figure(1)
subplot(211)
plot(nextstate(:,1),'.-g','linewidth',2);
hold on;
plot(nextstate(:,2),':or','linewidth',2);
plot(nextstate(:,3),'*c--','linewidth',2);
grid on;
legend('d_1','d_2','d_3')
xlabel('Number of Decision Epochs')
ylabel('Drives')
subplot(212)
plot(nextstate(:,4),':om','linewidth',2);
hold on;
plot(nextstate(:,5),'bs-','linewidth',2);
plot(nextstate(:,6),'*k--','linewidth',2);
grid on;
legend('\Gamma_1','\Gamma_2','\Gamma3')
xlabel('Number of Decision Epochs')
ylabel('Interesting Levels')

% figure(1)
% subplot(321)
% plot(nextstate(:,1),'*b--','linewidth',2);
% grid on;
% xlabel('Number of Decision Epochs')
% ylabel('d_1')
% subplot(323)
% plot(nextstate(:,2),'*b--','linewidth',2);
% grid on;
% xlabel('Number of Decision Epochs')
% ylabel('d_2')
% subplot(325)
% plot(nextstate(:,3),'*b--','linewidth',2);
% grid on;
% xlabel('Number of Decision Epochs')
% ylabel('d_3')
% subplot(322)
% plot(nextstate(:,4),'*b--','linewidth',2);
% grid on;
% xlabel('Number of Decision Epochs')
% ylabel('g_1')
% subplot(324)
% plot(nextstate(:,5),'*b--','linewidth',2);
% grid on;
% xlabel('Number of Decision Epochs')
% ylabel('g_2')
% subplot(326)
% plot(nextstate(:,6),'*b--','linewidth',2);
% grid on;
% xlabel('Number of Decision Epochs')
% ylabel('g_3')
% plot(nextstate(:,4),'*c','linewidth',2);