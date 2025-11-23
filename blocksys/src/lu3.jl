#Paweł Stanik 272338

function prepare_main_row(matrix::Custom_matrix3, L::Custom_matrix3, start_row::Int, end_row::Int, s::Vector{Float64})
    maks = 0.0
    maks_index = 0
    for row in start_row:end_row
        matx = abs(matrix[row, start_row])
        es = s[matrix.permutation[row]]
        val = matx / es

        if val > maks
            maks = val
            maks_index = row
        end
    end

    l = matrix.block_size
    if get_coords(start_row, l)[1] != get_coords(maks_index, l)[1]
        println("uwaga uwaga")

    end

    shift_accordingly(matrix, start_row, maks_index)
    swap_rows(matrix, start_row, maks_index)
    swap_rows(L, start_row, maks_index)
end

function zero_column(matrix::Custom_matrix3, L::Custom_matrix3, start::Int, s::Vector{Float64}, pivot::Bool)

    l = matrix.block_size
    (block, pos) = get_coords(start, l)
    row_end = 0
    column_end = 0

    #If necessary we handle B matrix that is underneath
    if block != matrix.block_count && (pos == l - 1 || pos == l)
        row_end = (block + 1) * l
        # column_end = (block + 1) * l

    else
        row_end = block * l
        # column_end = (block + 1) * l
    end


    if pivot == true
        prepare_main_row(matrix, L, start, row_end, s)
    end
    start_row = matrix.permutation[start]

    column_end = matrix[start_row].offset + length(matrix[start_row].elements)

    main = matrix[start, start]
    L[start, start] = 1.0
    for row in (start+1):row_end
        mat = matrix[row, start]
        scalar = mat / main

        matrix[row, start] = 0.0
        L[row, start] = scalar

        for col in (start+1):column_end
            matrix[row, col] -= matrix[start, col] * scalar
        end
    end


end

function truncate_L(matrix::Custom_matrix3)
    for row in matrix.rows
        while last(row.elements) == 0.0
            pop!(row.elements)
        end
    end
end

function truncate_U(matrix::Custom_matrix3)
    for row in matrix.rows
        while first(row.elements) == 0.0
            popfirst!(row.elements)
            row.offset += 1
        end
    end
end

function custom_lu(matrix::Custom_matrix3, pivot::Bool)
    n = matrix.size
    x = zeros(Float64, matrix.size)
    l = matrix.block_size
    s = get_s(matrix)
    L = new_custom(n, l)

    for column in 1:matrix.size
        zero_column(matrix, L, column, s, pivot)
    end

    truncate_L(L)
    truncate_U(matrix)

    return (L, matrix)
end