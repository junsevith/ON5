#Paweł Stanik 272338
using blocksys

folder = "Dane16_1_1"
A = read_from_file3("$folder/A.txt")
b = read_right_sides("$folder/b.txt")

x = gaussian_pivot(A, b, true)

write_results(x, "x.txt")