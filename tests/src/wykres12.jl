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

    error = @elapsed custom_lu(A, pivot)

    println("Solved: $n")
    

    return error
end

function experiment_def(A::Custom_matrix3)
    n = A.size

    A = Matrix(regular_matrix(A))
    error = @elapsed lu(A)

    println("Solved: $n")

    return error
end

range = 1000:100:5000

set = gen_matrix_set(range)

no = [experiment_n(matrix, false) for matrix in deepcopy(set)]
yes = [experiment_n(matrix, true) for matrix in deepcopy(set)]
def = [experiment_def(matrix) for matrix in set]

plot(range, no, title="Czas rozkładu LU w stosunku do n", label="Bez wyboru", yaxis=:log)
plot!(range, yes, label="Z wyborem")
plot!(range, def, label="Domyślna")

# display(length(set))
# display(set[1].size)
# display(set[2].size)