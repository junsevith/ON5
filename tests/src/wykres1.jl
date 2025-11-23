#Paweł Stanik 272338
using blocksys
using Plots

include("experiment1.jl")

folders = ["16", "10000", "50000", "100000", "300000", "500000"]

function regular_gauss(folder::String)
    A = read_from_file3("$folder/A.txt")
    b = read_right_sides("$folder/b.txt")

    Ap = regular_matrix(A)
    x = @time Ap \ b
    og = [1.0 for _ in eachindex(b)]

    println("Done: $folder")

    error = norm(og - x) / norm(og)
    display(error)
    return error
end

plot(folders, i -> experiment_gauss_no_pivot("Dane$(i)_1_1"), title="Błąd eliminacji gaussa", label="Bez wyboru", yaxis=:log, ylim=(10^(-16), 10^(-12)))
plot!(folders, i -> experiment_gauss_with_pivot("Dane$(i)_1_1"), label="Z wyborem")
plot!(folders, i -> regular_gauss("Dane$(i)_1_1"), label="Domyślny Gauss")