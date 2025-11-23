#Paweł Stanik 272338

function Base.:*(first::Custom_matrix3, second::Custom_matrix3)
    n = first.size
    l = first.block_size

    R = new_custom(n, l)

    for row in 1:n
        col_start = R[row].offset + 1
        col_end = last_el(R, row)

        for col in col_start:col_end
            for i in col_start:col_end
                R[row, col] += first[row, i] * second[i, col]
            end
        end
    end

    return R
end

using SparseArrays

function regular_matrix(matrix::Custom_matrix3)
    n = matrix.size

    R = spzeros(n, n)

    for row in 1:n
        col_start = matrix[row].offset + 1
        col_end = last_el(matrix, row)

        for col in col_start:col_end
            R[row, col] = matrix[row, col]
        end
    end

    return R
end

function Base.:-(first::Custom_matrix3, second::Custom_matrix3)
    n = first.size
    l = first.block_size

    R = new_custom(n, l)

    for row in 1:n
        col_start = R[row].offset + 1
        col_end = last_el(R, row)

        for col in col_start:col_end
            R[row, col] = first[row, col] - second[row, col]
        end
    end

    return R
end

function eucl_norm(matrix::Custom_matrix3)
    n = matrix.size

    sum = 0.0

    for row in 1:n
        col_start = matrix[row].offset + 1
        col_end = last_el(matrix, row)

        for col in col_start:col_end
            sum += matrix[row, col]^2
        end
    end

    return sqrt(sum)
end

function mult_vec(matrix::Custom_matrix3, vector::Vector{Float64})
    n = matrix.size

    R = zeros(n)

    for row in 1:n
        col_start = matrix[row].offset + 1
        col_end = last_el(matrix, row)

        for col in col_start:col_end
            R[row] += matrix[row, col] * vector[col]
        end
    end

    return R
end

function inverse_perm(perm::Vector{Int})
    inv = zeros(size(perm))

    for i in eachindex(perm)
        inv[perm[i]] = i
    end

    return inv
end