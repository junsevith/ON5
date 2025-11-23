#Paweł Stanik 272338

using Revise

using blocksys

using SparseArrays
using LinearAlgebra

module tests


end # module tests

# for i in 1:10000
#     matrixgen.blockmat(10000, 4, 100000000.0, "gen.txt")
#     A = read_from_file2("gen.txt")
#     b = [1.0 for _ in 1:A.size]
#     x = gaussian_pivot(A, b, true)
#     println(i)
# end

# #test 6

# folder = "Dane10000_1_1"
# A = read_from_file2("$folder/A.txt")
# b = read_right_sides("$folder/b.txt")

# # (L, U) = custom_lu(A, true)

# og = [1.0 for _ in eachindex(b)]
# # x = lu_solve(L, U, b)
# # write_results_error(x, og, "x.txt")

# # display(permutate_vector(bcopy, Acopy.permutation))
# b2 = mult_vec(A, og)
# display(b2)
# display(b)

# folder = "Dane16_1_1"
# A = read_from_file3("$folder/A.txt")
# b = read_right_sides("$folder/b.txt")
# # shift_row(A, 1, 4)
# # swap_rows(A,4,5)
# # s = get_s(A)
# # zero_column(A, b, 1, s, true)
# # zero_column(A, b, 2, s, true)
# # zero_column(A, b, 3, s, true)
# Ap = deepcopy(A)
# bp = deepcopy(b)
# x = gaussian_pivot(Ap, bp, true)

# # display(A)
# # display(x)
# # println(get_s(A))

# # new_L(16,4)

# (L, U) = custom_lu(A, true)

# x = lu_solve(L, U, b)

# # display(U.permutation)

# println("end")

# # display(b)

# display(x)

folder = "Dane16_1_1"
A = read_from_file3("$folder/A.txt")
b = read_right_sides("$folder/b.txt")

# Acopy = deepcopy(A)

# (L,U) = custom_lu(A, true)
# R = L*U
# R.permutation = inverse_perm(U.permutation)
# R = regular_matrix(R)
# display(R)

# Ap = regular_matrix(A)
# x = @time Ap \ b
# og = [1.0 for _ in eachindex(b)]

# error = norm(og - x) / norm(og)
# display(error)

x = gaussian_pivot(A, b, false)
Z = Matrix(regular_matrix(A))
show(stdout, "text/plain", Z)

# display(U)
