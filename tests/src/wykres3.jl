#Paweł Stanik 272338
using blocksys
using Plots

include("experiment3.jl")

folders = ["16","10000","50000","100000","300000","500000"]

plot(folders, i->experiment_LU_solve_no_pivot("Dane$(i)_1_1"), title="Błąd rozwiązywania przy użyciu LU", label="Bez wyboru", yaxis=:log, ylim=(10^(-16),10^(-12)))
plot!(folders, i->experiment_LU_solve_with_pivot("Dane$(i)_1_1"), label="Z wyborem")