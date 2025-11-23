#Paweł Stanik 272338

function read_from_file(path::String)
    f = open(path, "r")
    sizes = split(readline(f), " ")
    n = parse(Int64, sizes[1])
    l = parse(Int64, sizes[2])

    A = Custom_matrix(n, l)

    for line in eachline(f)
        data = split(line, " ")
        i = parse(Int64, data[1])
        j = parse(Int64, data[2])
        value = parse(Float64, data[3])

        A[i, j] = value
    end

    close(f)

    return A
end

function read_from_file2(path::String)
    f = open(path, "r")
    sizes = split(readline(f), " ")
    n = parse(Int64, sizes[1])
    l = parse(Int64, sizes[2])

    A = Custom_matrix2(n, l)

    for line in eachline(f)
        data = split(line, " ")
        i = parse(Int64, data[1])
        j = parse(Int64, data[2])
        value = parse(Float64, data[3])

        A[i, j] = value
    end

    close(f)

    return A
end

function read_right_sides(path::String)
    f = open(path, "r")
    n = parse(Int64, readline(f))

    b = [0.0 for _ in 1:n]
    i = 1

    for line in eachline(f)
        b[i] = parse(Float64, line)
        i += 1
    end

    close(f)

    return b
end

using LinearAlgebra
function write_results(x::Vector{Float64}, path::String)
    f = open(path, "w")

    for x in x
        write(f, "$x\n")
    end

    close(f)
end

using LinearAlgebra
function write_results_error(x::Vector{Float64}, og::Vector{Float64}, path::String)
    f = open(path, "w")

    error = norm(og - x) / norm(x)

    write(f, "$error\n")
    for x in x
        write(f, "$x\n")
    end

    close(f)
end

function read_from_file3(path::String)
    f = open(path, "r")
    sizes = split(readline(f), " ")
    n = parse(Int64, sizes[1])
    l = parse(Int64, sizes[2])

    A = new_custom(n, l)

    for line in eachline(f)
        data = split(line, " ")
        i = parse(Int64, data[1])
        j = parse(Int64, data[2])
        value = parse(Float64, data[3])

        A[i, j] = value
    end

    close(f)

    return A
end