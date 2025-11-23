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

    x = gaussian_pivot(A, b, pivot)

    # display(x)

    error = norm(x - og) / norm(og)

    println("Solved: $n")
    # println(error)

    return error
end

function experiment_def(A)
    n = A.size
    og = [1.0 for _ in 1:n]
    b = mult_vec(A, og)

    Ap = regular_matrix(A)
    x = Ap \ b

    # display(x)

    error = norm(x - og) / norm(og)

    println("Solved: $n")
    # println(error)

    return error
end

range = 10000:1000:50000

set = gen_matrix_set(range)

no = [experiment_n(matrix, false) for matrix in deepcopy(set)]
yes = [experiment_n(matrix, true) for matrix in deepcopy(set)]
def = [experiment_def(matrix) for matrix in set]

plot(range, no, title="Błąd eliminacji Gaussa w stosunku do n", label="Bez wyboru", yaxis=:log, ylim=(10^(-16), 10^(-11)))
plot!(range, yes, label="Z wyborem")
plot!(range, def, label="Domyślna")

# display(length(set))
# display(set[1].size)
# display(set[2].size)