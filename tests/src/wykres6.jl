#Paweł Stanik 272338

using Plots
using blocksys
using LinearAlgebra

function gauss_time(folder::String, pivot::Bool)
    A = read_from_file3("$folder/A.txt")
    b = read_right_sides("$folder/b.txt")

    time = @elapsed custom_lu(A, pivot)

    return time
end

function regular_gauss(folder::String)
    A = read_from_file3("$folder/A.txt")

    A = regular_matrix(A)

    time = @elapsed lu(A)

    println("Done: $folder")

    return time

end

folders = ["16", "10000", "50000", "100000", "300000", "500000"]

plot(folders, i -> gauss_time("Dane$(i)_1_1", false), title="Czas wyznaczania rozkładu LU", label="Bez wyboru", legend=:topleft)
plot!(folders, i -> gauss_time("Dane$(i)_1_1", true), label="Z wyborem")
plot!(folders, i -> regular_gauss("Dane$(i)_1_1"), label="Domyślne LU")