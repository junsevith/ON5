#Paweł Stanik 272338
using blocksys

folder = "Dane16_1_1"
A = read_from_file3("$folder/A.txt")
b = read_right_sides("$folder/b.txt")

x = gaussian_pivot(A, b, false)

# write_results(x, "x.txt")

og = [1.0 for _ in eachindex(b)]
error = norm(x - og) / norm(og)
println("Błąd względny dla bez wyboru: $error")