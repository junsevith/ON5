#Paweł Stanik 272338

using Plots
using blocksys
using LinearAlgebra

function gauss_time(folder::String, pivot::Bool)
    A = read_from_file3("$folder/A.txt")
    b = read_right_sides("$folder/b.txt")

    time = @elapsed gaussian_pivot(A, b, pivot)

    println("Done: $folder")

    return time
end

function lu_time(folder::String, pivot::Bool)
    A = read_from_file3("$folder/A.txt")
    b = read_right_sides("$folder/b.txt")

    (L, U) = custom_lu(A, pivot)

    time = @elapsed lu_solve(L, U, b)

    println("Done: $folder")

    return time

end

folders = ["16", "10000", "50000", "100000", "300000", "500000"]

plot(folders, i -> gauss_time("Dane$(i)_1_1", false), title="Czas rozwiązywania układu", label="Gauss Bez wyboru", legend=:topleft)
plot!(folders, i -> gauss_time("Dane$(i)_1_1", true), label="Gauss Z wyborem")
plot!(folders, i -> lu_time("Dane$(i)_1_1", false), label="Z użyciem LU bez wyboru")
plot!(folders, i -> lu_time("Dane$(i)_1_1", true), label="Z użyciem LU z wyborem")