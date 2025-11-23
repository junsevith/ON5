#Paweł Stanik 272338

function multiply_A(dest::Custom_matrix2, first::Custom_matrix2, second::Custom_matrix2, block::Int)
    l = dest.block_size
    diag = (block - 1) * l + 1

    #A*A
    for row in diag:(diag+l-1)
        for col in diag:(diag+l-1)
            for i in diag:(diag+l-1)
                dest[row, col] += first[row, i] * second[i, col]
            end
        end
    end

    if block > 1
        #B*C
        for row in diag:(diag+l-1)
            for col in diag:(diag+l-1)
                for i in (diag+l-2):(diag+l-1)
                    dest[row, col] += first[row, i-l] * second[i-l, col]
                end
            end
        end
    elseif block < dest.block_count
        #C*B
        for row in diag:(diag+l-1)
            for col in (diag+l-2):(diag+l-1)
                for i in diag:(diag+l-1)
                    dest[row, col] += first[row, i+l] * second[i+l, col]
                end
            end
        end
    end
end

function multiply_B(dest::Custom_matrix2, first::Custom_matrix2, second::Custom_matrix2, block::Int)
    if block > 1
        l = dest.block_size
        start_row = (block - 1) * l + 1
        start_col = (block - 1) * l + -1

        #B*A
        for row in start_row:(start_row+l-1)
            for col in start_col:(start_col+1)
                for i in start_col:(start_col+1)
                    dest[row, col] += first[row, i] * second[i, col]
                end
            end
        end

        #A*B
        for row in start_row:(start_row+l-1)
            for col in start_col:(start_col+1)
                for i in start_row:(start_row+l-1)
                    dest[row, col] += first[row, i] * second[i, col]
                end
            end
        end

    end
end

function multiply_C(dest::Custom_matrix2, first::Custom_matrix2, second::Custom_matrix2, block::Int)
    if block < dest.block_count
        l = dest.block_size
        start_row = (block - 1) * l + 1
        start_col = (block) * l + 1

        #A*C
        for row in start_row:(start_row+l-1)
            for col in start_col:(start_col+l-1)
                for i in start_row:(start_row+l-1)
                    dest[row, col] += first[row, i] * second[i, col]
                end
            end
        end

        #C*A
        for row in start_row:(start_row+l-1)
            for col in start_col:(start_col+l-1)
                for i in start_col:(start_col+l-1)
                    dest[row, col] += first[row, i] * second[i, col]
                end
            end
        end
    end
end

function Base.:*(first::Custom_matrix2, second::Custom_matrix2)
    n = first.size
    l = first.block_size
    R = Custom_matrix2(n, l)

    for row_index in eachindex(R.rows)
        multiply_A(R, first, second, row_index)
        multiply_B(R, first, second, row_index)
        multiply_C(R, first, second, row_index)
    end
    # R.permutation = first.permutation
    return R
end

function permutation_matrix(matrix::Custom_matrix2)
    per = matrix.permutation
    P = Custom_matrix2(matrix.size, matrix.block_size)
    for i in eachindex(per)
        P[i, per[i]] = 1.0
    end
    return P
end

function regular_matrix(matrix::Custom_matrix2)
    n = matrix.size
    l = matrix.block_size
    R = zeros(n, n)

    for row in 1:n
        (block, pos) = get_coords(row, l)
        col_start = max(1, (block - 1) * l - 1)
        col_end = min(n, (block + 1) * l)
        for col in col_start:col_end
            R[row, col] = matrix[row, col]
        end
    end
    return R
end

function Base.:-(first::Custom_matrix2, second::Custom_matrix2)
    n = first.size
    l = first.block_size
    R = Custom_matrix2(n, l)

    for row in 1:n
        (block, pos) = get_coords(row, l)
        col_start = max(1, (block - 1) * l - 1)
        col_end = min(n, (block + 1) * l)
        for col in col_start:col_end
            R[row, col] = first[row, col] - second[row, col]
        end
    end
    return R
end

function Base.:+(first::Custom_matrix2, second::Custom_matrix2)
    n = first.size
    l = first.block_size
    R = Custom_matrix2(n, l)

    for row in 1:n
        (block, pos) = get_coords(row, l)
        col_start = max(1, (block - 1) * l - 1)
        col_end = min(n, (block + 1) * l)
        for col in col_start:col_end
            R[row, col] = first[row, col] + second[row, col]
        end
    end
    return R
end

function eucl_norm(matrix::Custom_matrix2)
    n = matrix.size
    l = matrix.block_size
    sum = 0.0

    for row in 1:n
        (block, pos) = get_coords(row, l)
        col_start = max(1, (block - 1) * l - 1)
        col_end = min(n, (block + 1) * l)
        for col in col_start:col_end
            sum += matrix[row, col]^2
        end
    end
    return sqrt(sum)
end

function inverse_perm(perm::Vector{Int})
    inv = zeros(size(perm))

    for i in eachindex(perm)
        inv[perm[i]] = i
    end

    return inv
end

function mult_vec(matrix::Custom_matrix2, vector::Vector{Float64})
    n = matrix.size
    l = matrix.block_size
    r = zeros(n)

    for row in 1:n
        (block, pos) = get_coords(row, l)
        col_start = max(1, (block - 1) * l - 1)
        col_end = min(n, (block + 1) * l)
        for col in col_start:col_end
            r[row] += matrix[row, col] * vector[col]
        end
    end
    
    return r
end