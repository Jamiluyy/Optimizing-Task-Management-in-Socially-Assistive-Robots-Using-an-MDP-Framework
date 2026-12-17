function T = TransProbSAR3mu_noop()
T = -ones (64,64);
k = 1;
for d1 = 0:1
    for d2 = 0:1
        for d3 = 0:1
            for g1 = 0:1
                for g2 = 0:1
                    for g3 = 0:1
                         j =1;
                            for d1n = 0:1
                                for d2n = 0:1
                                    for d3n = 0:1
                                        for g1n = 0:1
                                            for g2n = 0:1
                                                for g3n = 0:1
                                                       T(k,j) = probcalcSAR3mu_noop(d1, d2, d3, g1, g2, g3, d1n, d2n, d3n, g1n, g2n, g3n);
                                                       j = j + 1;
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                       if sum(T(k,:))==0
                       disp('error');
                       end
                       T(k,:) = T(k,:)./sum(T(k,:));
                       k = k + 1;
                    end
                end
            end
        end
    end
end

