#Paweł Stanik 272338
using blocksys
using Plots

include("experiment2.jl")

folders = ["16","10000","50000","100000","300000","500000"]

plot(folders, i->experiment_LU_no_pivot("Dane$(i)_1_1"), title="Błąd rozkładu LU", label="Bez wyboru", yaxis=:log, ylim=(10^(-17),10^(-12)))
plot!(folders, i->experiment_LU_with_pivot("Dane$(i)_1_1"), label="Z wyborem")