#Paweł Stanik 272338
using SparseArrays

mutable struct Custom_row2
    B::Matrix{Float64}
    A::Matrix{Float64}
    C::Matrix{Float64}
    # D::SparseMatrixCSC{Float64,Int}
    Custom_row2(l::Int) = begin
        return new(zeros(Float64, l, 2), zeros(Float64, l, l), zeros(Float64, l, l))
    end
end

mutable struct Custom_matrix2
    size::Int64 #n
    block_size::Int64 #l
    block_count::Int64
    rows::Vector{Custom_row2}
    permutation::Vector{Int64}
    rest::SparseMatrixCSC{Float64,Int}
    Custom_matrix2(n::Int, l::Int) = begin
        count = div(n, l)
        rows = [Custom_row2(l) for _ in 1:count]
        perm = [i for i in 1:n]
        return new(n, l, count, rows, perm, spzeros(n, n + l))
    end
end

function Base.setindex!(matrix::Custom_matrix2, val::Float64, i::Int64, j::Int64)
    i = matrix.permutation[i]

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
        matrix.rest[i, j] = val
        # throw(ErrorException("Indices do not seem to match matrix type"))
    end
end

function Base.getindex(matrix::Custom_matrix2, i::Int, j::Int)
    i = matrix.permutation[i]

    (block_row, index_row) = get_coords(i, matrix.block_size)
    (block_col, index_col) = get_coords(j, matrix.block_size)

    if block_row == block_col + 1
        #Block B
        column = index_col - (matrix.block_size - 2)
        if column <= 0
            return 0.0
        end
        return matrix.rows[block_row].B[index_row, column]
    elseif block_row == block_col
        #Block A
        return matrix.rows[block_row].A[index_row, index_col]
    elseif block_row == block_col - 1
        #Block C
        return matrix.rows[block_row].C[index_row, index_col]
        # elseif block_row == block_col - 2
        #     #Block D
        #     return matrix.rows[block_row].D[index_row, index_col]
    else
        # throw(ErrorException("Indices do not seem to match matrix type"))
        return matrix.rest[i, j]
    end
end

function Base.show(io::IO, matrix::Custom_matrix2)
    for row in matrix.rows
        println("B:")
        display(row.B)
        println("A:")
        display(row.A)
        println("C:")
        display(row.C)
    end
end

function swap_rows(matrix::Custom_matrix2, first::Int, second::Int)
    temp = matrix.permutation[first]
    matrix.permutation[first] = matrix.permutation[second]
    matrix.permutation[second] = temp
end
