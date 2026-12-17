function J = RewardSAR3()
J = -ones(64,1);
k = 1;
for d1 = 0:1
    for d2 = 0:1
        for d3 = 0:1
            for g1 = 0:1
                for g2 = 0:1
                    for g3 = 0:1
                           % a1 = 100; a2 = 200; a3 = 50; b1 = 30; b2 = 60; b3 = 120;
                           a1 = 100; a2 = 200; a3 = 50; b1 = 60; b2 = 120; b3 = 30;
                           J(k) = (a1*d1 + a2*d2 + a3*d3) + (b1*g1 + b2*g2 + b3*g3);
                           k = k + 1;
                    end
                end
            end
        end
    end
end