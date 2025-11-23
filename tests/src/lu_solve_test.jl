#Paweł Stanik 272338
using blocksys

folder = "Dane10000_1_1"
A = read_from_file3("$folder/A.txt")
b = read_right_sides("$folder/b.txt")

(L, U) = custom_lu(A, true)

og = [1.0 for _ in eachindex(b)]
x = lu_solve(L, U, b)
display(x)
write_results_error(x, og, "x.txt")