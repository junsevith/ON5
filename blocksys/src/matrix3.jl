#Paweł Stanik 272338

mutable struct Custom_row3
    offset::Int
    elements::Vector{Float64}
    Custom_row3(s::Int, o::Int) = new(o, zeros(s))
end

mutable struct Custom_matrix3
    size::Int64 #n
    block_size::Int64 #l
    block_count::Int64
    permutation::Vector{Int64}
    rows::Vector{Custom_row3}
end

function new_custom(n::Int, l::Int)
    count = div(n, l)
    # rows = [Custom_row2(l) for _ in 1:n]
    rows = []
    offset = 0
    for i in 1:n
        s = min(n, offset + l * 2 + 2) - offset
        push!(rows, Custom_row3(s, offset))
        if i % l == 0
            if offset == 0
                offset = l - 2
            else
                offset += l
            end
        end
    end
    perm = [i for i in 1:n]
    return Custom_matrix3(n, l, count, perm, rows)

end

function new_L(n::Int, l::Int)
    count = div(n, l)
    # rows = [Custom_row2(l) for _ in 1:n]
    rows = []
    offset = 0
    for i in 1:n
        push!(rows, Custom_row3(i - offset, offset))
        if i % l == 0
            if offset == 0
                offset = l - 2
            else
                offset += l
            end
        end
    end
    perm = [i for i in 1:n]
    return Custom_matrix3(n, l, count, perm, rows)

end

function Base.setindex!(matrix::Custom_matrix3, val::Float64, row::Int64, col::Int64)
    row = matrix.permutation[row]

    row_vec = matrix.rows[row]
    real_col = col - row_vec.offset

    row_vec.elements[real_col] = val
end

function Base.getindex(matrix::Custom_matrix3, row::Int64, col::Int64)
    row = matrix.permutation[row]

    row_vec = matrix.rows[row]
    real_col = col - row_vec.offset

    if real_col > length(row_vec.elements) || real_col < 1
        return 0.0
    else
        return row_vec.elements[real_col]
    end
    
end

function Base.getindex(matrix::Custom_matrix3, row::Int64)
    row = matrix.permutation[row]

    return matrix.rows[row]
end

function Base.show(io::IO, matrix::Custom_matrix3)
    for row in matrix.rows
        println(row)
    end
end

function swap_rows(matrix::Custom_matrix3, first::Int, second::Int)
    temp = matrix.permutation[first]
    matrix.permutation[first] = matrix.permutation[second]
    matrix.permutation[second] = temp
end

function shift_accordingly(matrix::Custom_matrix3, first::Int, second::Int)
    if matrix[first].offset != matrix[second].offset
        if matrix[first+1].offset == matrix[first].offset
            shift_row(matrix, first + 1)
        end
        shift_row(matrix, first)
    end
end

function shift_row(matrix::Custom_matrix3, num::Int)
    num = matrix.permutation[num]
    row = matrix.rows[num]
    amount = matrix.block_size
    if row.offset == 0
        amount -= 2
    end
    for i in 1:(length(row.elements)-amount)
        row.elements[i] = row.elements[i+amount]
        row.elements[i+amount] = 0.0
    end
    row.offset += amount
end

function last_el(matrix::Custom_matrix3, row::Int)
    row = matrix.permutation[row]
    row_vec = matrix[row]
    return row_vec.offset + length(row_vec.elements)
end

function get_coords(num::Int, size::Int)
    (block, position) = divrem(num - 1, size)
    return (block + 1, position + 1)
end