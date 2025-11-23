#Paweł Stanik 272338

function permutate_vector(vector::Vector{Float64}, perm::Vector{Int})
    mod = zeros(size(vector))

    for i in eachindex(vector)
        mod[i] = vector[perm[i]]
    end

    return mod
end

function lu_solve(L::Custom_matrix3, U::Custom_matrix3, b::Vector{Float64})
    n = L.size
    l = L.block_size

    # display(b)

    bp = permutate_vector(b, U.permutation)
    # bp = b

    # display(bp)

    z = zeros(n)
    for row in 1:n
        (block, pos) = get_coords(row, l)
        col_start = L[row].offset + 1
        sum = 0.0
        for col in col_start:(row-1)
            sum += L[row, col] * z[col]
        end
        z[row] = (bp[row] - sum)
    end

    # display(z)

    x = zeros(n)
    for row in n:-1:1
        col_end = last_el(U, row)
        suma = 0.0
        for col in (row+1):col_end
            suma += U[row, col] * x[col]
        end
        prawa = z[row]
        macierz = U[row, row]
        x[row] = (prawa - suma) / macierz
    end

    return x
end