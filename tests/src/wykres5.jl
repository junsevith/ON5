#Paweł Stanik 272338

using Plots
using blocksys

function gauss_time(cond::Float64, pivot::Bool)
    n = 10000
    matrixgen.blockmat(n, 4, cond, "gen.txt")
    og = [1.0 for _ in 1:n]
    A = read_from_file3("gen.txt")
    b = mult_vec(A, og)

    time = @elapsed gaussian_pivot(A, b, pivot)

    return time
end

function gauss_time(folder::String, pivot::Bool)
    A = read_from_file3("$folder/A.txt")
    b = read_right_sides("$folder/b.txt")

    time = @elapsed gaussian_pivot(A, b, pivot)

    return time
end

function regular_gauss(folder::String)
    A = read_from_file3("$folder/A.txt")
    b = read_right_sides("$folder/b.txt")

    A = regular_matrix(A)

    time = @elapsed A \ b

    println("Done: $folder")

    return time

end

folders = ["16", "10000", "50000", "100000", "300000", "500000"]
# pop!(folders)
# pop!(folders)

plot(folders, i -> gauss_time("Dane$(i)_1_1", false), title="Czas rozwiązania metodą Gaussa", label="Bez wyboru", legend=:topleft)
plot!(folders, i -> gauss_time("Dane$(i)_1_1", true), label="Z wyborem")
plot!(folders, i -> regular_gauss("Dane$(i)_1_1"), label="Domyślny Gauss")