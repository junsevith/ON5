#Paweł Stanik 272338
using blocksys

folder = "Dane10000_1_1"
A = read_from_file3("$folder/A.txt")
b = read_right_sides("$folder/b.txt")

Acopy = deepcopy(A)

(L,U) = custom_lu(A, true)
R = L*U

R.permutation = inverse_perm(L.permutation)

eucl_norm(Acopy-R)/eucl_norm(Acopy)