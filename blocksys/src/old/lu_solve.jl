#Paweł Stanik 272338

function permutate_vector(vector::Vector{Float64}, perm::Vector{Int})
    mod = zeros(size(vector))

    for i in eachindex(vector)
        mod[i] = vector[perm[i]]
    end

    return mod
end

function lu_solve(L::Custom_matrix2, U::Custom_matrix2, b::Vector{Float64})
    n = L.size
    l = L.block_size

    bp = permutate_vector(b,L.permutation)

    z = zeros(n)
    for row in 1:n
        (block, pos) = get_coords(row, l)
        col_start = max(1, (block - 1) * l - 1)
        sum = 0.0
        for col in col_start:(row-1)
            sum += L[row, col] * z[col]
        end
        mat = bp[row]
        z[row] = (mat - sum)
    end

    # display(z)

    x = zeros(n)
    for row in n:-1:1
        (block, pos) = get_coords(row, l)
        col_end = min(n, (block + 1) * l)
        sum = 0.0
        for col in (row+1):col_end
            sum += U[row, col] * x[col]
        end
        x[row] = (z[row] - sum) / U[row, row]
    end

    return x
end

# vec = [1.1, 2.2, 3.3]
# perm = [3, 2, 1]

# permutate_vector(vec, perm)