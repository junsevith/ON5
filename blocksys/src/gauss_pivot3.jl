#Paweł Stanik 272338

function get_s(matrix::Custom_matrix3)
    return [maximum(abs.(row.elements)) for row in matrix.rows]
end

function prepare_main_row(matrix::Custom_matrix3, start_row::Int, end_row::Int, s::Vector{Float64})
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
    if get_coords(start_row,l)[1] != get_coords(maks_index,l)[1]
        println("uwaga uwaga")

    end

    shift_accordingly(matrix, start_row, maks_index)
    swap_rows(matrix, start_row, maks_index)
end

function zero_column(matrix::Custom_matrix3, right_sides::Vector{Float64}, start::Int, s::Vector{Float64}, pivot::Bool)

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
        prepare_main_row(matrix, start, row_end, s)
    end
    start_row = matrix.permutation[start]

    column_end = matrix[start_row].offset + length(matrix[start_row].elements)

    main = matrix[start, start]
    for row in (start+1):row_end
        scalar = matrix[row, start] / main

        matrix[row, start] = 0.0

        for col in (start+1):column_end
            matrix[row, col] -= matrix[start, col] * scalar
        end

        row = matrix.permutation[row]
        right_sides[row] -= right_sides[start_row] * scalar
    end


end


function gaussian_pivot(matrix::Custom_matrix3, right_sides::Vector{Float64}, pivot::Bool)
    n = matrix.size
    x = zeros(Float64, matrix.size)
    b = right_sides
    l = matrix.block_size
    s = get_s(matrix)

    for column in 1:matrix.size
        zero_column(matrix, right_sides, column, s, pivot)
    end

    for row in n:-1:1
        col_end = last_el(matrix, row)
        suma = 0.0
        for col in (row+1):col_end
            suma += matrix[row, col] * x[col]
        end
        prawa = b[matrix.permutation[row]]
        macierz = matrix[row, row]
        x[row] = (prawa - suma) / macierz
    end

    return x
end