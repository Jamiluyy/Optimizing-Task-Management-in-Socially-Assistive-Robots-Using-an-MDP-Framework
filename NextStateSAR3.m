function N = NextStateSAR3()
N = -ones(64,64);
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
                                                     N(k,j) = S2indexSAR3([d1n d2n d3n g1n g2n g3n]);
                                                     j = j+1;
                                                 end
                                             end
                                         end
                                     end
                                 end
                             end
                         k = k + 1;
                    end
                end
            end
        end
    end
end
