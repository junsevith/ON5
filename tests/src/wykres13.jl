#Paweł Stanik
using blocksys
using LinearAlgebra
using Plots

function gen_matrix_set(range)
    set = []

    for n in range
        matrixgen.blockmat(n, 4, 10.0, "gen.txt")
        A = read_from_file3("gen.txt")
        push!(set, A)
        println("Generated: $n")
    end

    return set

end


function experiment_n(A, pivot::Bool)
    n = A.size
    og = [1.0 for _ in 1:n]
    b = mult_vec(A, og)

    (L, U) = custom_lu(A, pivot)

    x = @elapsed lu_solve(L, U, b)

    return x
end

function experiment_def(A::Custom_matrix3)
    n = A.size
    og = [1.0 for _ in 1:n]
    b = mult_vec(A, og)

    A = Matrix(regular_matrix(A))
    F = lu(A)
    
    x = @elapsed F \ b

    return x
end

function experiment_gauss(A, pivot::Bool)
    n = A.size
    og = [1.0 for _ in 1:n]
    b = mult_vec(A, og)

    x = @elapsed gaussian_pivot(A, b, pivot)

    println("Solved: $n")

    return x
end

range = 1000:100:5000

set = gen_matrix_set(range)

no = [experiment_n(matrix, false) for matrix in deepcopy(set)]
yes = [experiment_n(matrix, true) for matrix in deepcopy(set)]
def = [experiment_def(matrix) for matrix in deepcopy(set)]
gauss = [experiment_gauss(matrix, true) for matrix in deepcopy(set)]

plot(range, no, title="Czas rozwiązania z LU w stosunku do n", label="Bez wyboru", yaxis=:log)
plot!(range, yes, label="Z wyborem")
plot!(range, def, label="Domyślna")
plot!(range, gauss, label="Gauss")

# display(length(set))
# display(set[1].size)
# display(set[2].size)