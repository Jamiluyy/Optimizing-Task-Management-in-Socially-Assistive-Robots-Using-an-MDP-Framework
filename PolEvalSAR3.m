clc;%close all;
load('PSAR3.mat');
y = zeros(1,7);
for i = 1:length(y)
    y(i) = length(indexlist(P,i));
end
figure(1)
bar(y)
xticks([1 2 3 4 5 6 7])
xticklabels({'\mu_d_1','\mu_d_2','\mu_d_3','\mu_\Gamma_1','\mu_\Gamma_2','\mu_\Gamma_3','\mu_n_o_o_p'})
xlabel('Optimal Actions in the MDP Policy');
ylabel('Number of States')
% title('Histogram of the optimal policy')
% end of the histogram

a1 = indexlist(P,4);      %action investigate in policy, whats the value of that action with optimal policy in P
S1 = zeros(length(a1),6);  % store all the possible states corresponding to policy a1 
for j = 1:length(a1)        % by changing from 1-7 it means you are selecting from d1 to noop in order
    S1(j,:) = index2SSAR3(a1(j));
end
figure(2)
subplot(321)
plot(S1(:,1),'LineWidth',2)
% sgtitle('Value of state variables in the states where \mu_g_3 is optimal action')
ylabel('d_1')
subplot(322)
plot(S1(:,2),'LineWidth',2)
ylabel('d_2')
subplot(323)
plot(S1(:,3),'LineWidth',2)
ylabel('d_3')
subplot(324)
plot(S1(:,4),'LineWidth',2)
ylabel('\Gamma_1')
subplot(325)
plot(S1(:,5),'LineWidth',2)
ylabel('\Gamma_2')
subplot(326)
plot(S1(:,6),'LineWidth',2)
ylabel('\Gamma_3')
han = axes(gcf,'visible','off'); 
han.XLabel.Visible='on';
xlabel(han,'Number of States'); 