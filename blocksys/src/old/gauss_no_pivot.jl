#Paweł Stanik 272338

function zero_column(matrix::Custom_matrix, right_sides::Vector{Float64}, num::Int)

    l = matrix.block_size
    (block, pos) = get_coords(num, l)

    A = matrix.rows[block].A
    C = matrix.rows[block].C
    main = A[pos, pos]

    #We handle current row
    for row in (pos+1):l
        scalar = A[row, pos] / main

        #We handle zeroing elements in A submatrix
        A[row, pos] = 0
        for column in (pos+1):l
            A[row, column] -= A[pos, column] * scalar
        end

        #We handle the C submatrix
        for column in 1:pos
            C[row, column] -= C[pos, column] * scalar
        end

        #We handle right sides Vector
        right_sides[((block-1)*4)+row] -= right_sides[num] * scalar
    end

    #If necessary we handle B matrix that is underneath
    if block != matrix.block_count && (pos == l - 1 || pos == l)
        B = matrix.rows[block+1].B
        b_col = pos - (l - 2)

        for row in 1:l
            scalar = B[row, b_col] / main

            #We handle B submatrix in row below
            B[row, b_col] = 0
            for column in (b_col+1):2
                B[row, column] -= A[pos, (l-2)+column] * scalar
            end

            #We handle A submatrix in row below
            A2 = matrix.rows[block+1].A
            for column in 1:pos
                A2[row, column] -= C[pos, column] * scalar
            end

            #We handle right sides Vector
            right_sides[((block)*4)+row] -= right_sides[num] * scalar
        end
    end
end


function gaussian_no_pivot(matrix::Custom_matrix, right_sides::Vector{Float64})
    for column in 1:matrix.size
        zero_column(matrix, right_sides, column)
    end

    x = zeros(Float64, matrix.size)

    for i in reverse(eachindex(x))

        for j in (i+1):min(matrix.size, i + matrix.block_size)
            right_sides[i] -= x[j] * matrix[i, j]
        end

        x[i] = right_sides[i] / matrix[i, i]
    end

    return x
end