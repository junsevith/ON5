#Paweł Stanik 272338
using blocksys
using SparseArrays
using LinearAlgebra

folder = "Dane16_1_1"
A = read_from_file3("$folder/A.txt")
b = read_right_sides("$folder/b.txt")

Acopy = deepcopy(A)

(L,U) = custom_lu(A, false)

n = A.size

Uprim = sparse([U[i,j] for i in 1:n, j in 1:n])
Lprim = sparse([L[i,j] for i in 1:n, j in 1:n])

per = U.permutation
P = zeros(L.size,L.size)
for i in eachindex(per)
    P[i,per[i]] = 1.0
end

display(Uprim)
display(Lprim)
Ac = [Acopy[i,j] for i in 1:n, j in 1:n]
# display(Ac)
re = sparse(Matrix(inv(P)*Lprim*Uprim))
# display(re)
display(norm(Ac-re))

# display(P)