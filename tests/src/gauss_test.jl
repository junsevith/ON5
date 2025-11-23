#Paweł Stanik 272338
using blocksys

folder = "Dane500000_1_1"
A = read_from_file("$folder/A.txt")
b = read_right_sides("$folder/b.txt")
x = gaussian_no_pivot(A,b)
# display(A)
# println(b)
write_results(x, "x.txt")