#Paweł Stanik 272338

function setup_main_row(matrix::Custom_matrix2, start_row::Int, end_row::Int, s::Vector{Float64})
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

    swap_rows(matrix, start_row, maks_index)
end



function zero_column(matrix::Custom_matrix2, right_sides::Vector{Float64}, start::Int, s::Vector{Float64}, pivot::Bool)

    l = matrix.block_size
    (block, pos) = get_coords(start, l)
    row_end = 0
    column_end = 0

    #If necessary we handle B matrix that is underneath
    if block != matrix.block_count && (pos == l - 1 || pos == l)
        row_end = (block + 1) * l
        column_end = (block + 1) * l

    else
        row_end = block * l
        column_end = (block + 1) * l
    end

    if pivot == true
        setup_main_row(matrix, start, row_end, s)
    end
    start_row = matrix.permutation[start]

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

function compute_s(matrix::Custom_matrix2)
    s = [0.0 for _ in 1:matrix.size]
    l = matrix.block_size

    for row in eachindex(s)
        (block, pos) = get_coords(row, l)
        start = max(1, (block - 1) * l - 1)
        fin = (block) * l
        #sprawdzić element z C !!!!!

        maks = 0.0
        for col in start:fin
            val = abs(matrix[row, col])
            if val > maks
                maks = val
            end
        end

        #We test the element from C too
        if block < matrix.block_count
            val = abs(matrix[row, row+l])
            if val > maks
                maks = val
            end
        end

        s[row] = maks
    end

    return s
end

function gaussian_pivot(matrix::Custom_matrix2, right_sides::Vector{Float64}, pivot::Bool)
    n = matrix.size
    x = zeros(Float64, matrix.size)
    b = right_sides
    l = matrix.block_size
    s = compute_s(matrix)

    for column in 1:matrix.size
        zero_column(matrix, right_sides, column, s, pivot)
    end

    # for k in 1:(n-1)
    #     for i in (k+1):n
    #         b[matrix.permutation[i]] -= matrix[i, k] * b[matrix.permutation[i]]
    #     end
    # end

    # display(matrix.permutation)
    # display(matrix.rest)

    for i in n:-1:1
        (block, pos) = get_coords(i, matrix.block_size)
        col_end = min(n, (block + 1) * l)
        suma = sum([matrix[i, j] * x[j] for j in (i+1):col_end])
        prawa = b[matrix.permutation[i]]
        macierz = matrix[i, i]
        x[i] = (prawa - suma) / macierz
    end

    return x
end