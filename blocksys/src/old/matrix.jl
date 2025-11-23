#Paweł Stanik 272338

mutable struct Custom_row
    B::Matrix{Float64}
    A::Matrix{Float64}
    C::Matrix{Float64}
    Custom_row(l::Int) = begin
        return new(zeros(Float64, l, 2), zeros(Float64, l, l), zeros(Float64, l, l))
    end
end

mutable struct Custom_matrix
    size::Int64 #n
    block_size::Int64 #l
    block_count::Int64
    rows::Vector{Custom_row}
    Custom_matrix(n::Int, l::Int) = begin
        count = div(n, l)
        rows = [Custom_row(l) for _ in 1:count]
        return new(n, l, count, rows)
    end
end

function get_coords(num::Int, size::Int)
    (block, position) = divrem(num - 1, size)
    return (block + 1, position + 1)
end

function Base.setindex!(matrix::Custom_matrix, val::Float64, i::Int64, j::Int64)

    (block_row, index_row) = get_coords(i, matrix.block_size)
    (block_col, index_col) = get_coords(j, matrix.block_size)

    if block_row == block_col + 1
        #Block B
        column = index_col - (matrix.block_size - 2)
        matrix.rows[block_row].B[index_row, column] = val
    elseif block_row == block_col
        #Block A
        matrix.rows[block_row].A[index_row, index_col] = val
    elseif block_row == block_col - 1
        #Block C
        matrix.rows[block_row].C[index_row, index_col] = val
    else
        throw(ErrorException("Indices do not seem to match matrix type"))
    end
end

function Base.getindex(matrix::Custom_matrix, i::Int, j::Int)

    (block_row, index_row) = get_coords(i, matrix.block_size)
    (block_col, index_col) = get_coords(j, matrix.block_size)

    if block_row == block_col + 1
        #Block B
        column = index_col - (matrix.block_size - 2)
        return matrix.rows[block_row].B[index_row, column]
    elseif block_row == block_col
        #Block A
        return matrix.rows[block_row].A[index_row, index_col]
    elseif block_row == block_col - 1
        #Block C
        return matrix.rows[block_row].C[index_row, index_col]
    else
        throw(ErrorException("Indices do not seem to match matrix type"))
    end
end

function Base.show(io::IO, matrix::Custom_matrix)
    for row in matrix.rows
        println("B:")
        display(row.B)
        println("A:")
        display(row.A)
        # more = matrix.block_size * 2
        # C2 = zeros(Float64,matrix.block_size,more)
        # C2[1:matrix.block_size,1:matrix.block_size] = row.C
        println("C:")
        display(row.C)
    end
end



# x = Custom_matrix(16, 4)
# setindex!(x, 1.0, 4, 4)
# setindex!(x, 1.0, 5, 3)
# x[1, 1] = 5.0
# display(x)