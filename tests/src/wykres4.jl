#Paweł Stanik 272338
using blocksys
using LinearAlgebra
using Plots

function experiment_cond(cond::Float64, pivot::Bool)
    n = 10000
    matrixgen.blockmat(n, 4, cond, "gen.txt")
    og = [1.0 for _ in 1:n]
    A = read_from_file3("gen.txt")
    b = mult_vec(A,og)

    x = gaussian_pivot(A, b, pivot)
    error = norm(x - og) / norm(og)

    println(cond)

    return error
end

range = 10.0:10.0:1000.0

# for i in range
#     error = experiment_cond(i, true)
#     println("Dla cond: $i błąd: $error")
# end

plot(range, i->experiment_cond(i, false), title="Błąd w stosunku do uwarunkowania macierzy", label="Bez wyboru", yaxis=:log)
plot!(range, i->experiment_cond(i, true), label="Z wyborem")