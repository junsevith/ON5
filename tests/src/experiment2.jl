#Paweł Stanik 272338

function experiment_LU_no_pivot(folder::String)
    A = read_from_file3("$folder/A.txt")
    ogA = deepcopy(A)
    (L, U) = custom_lu(A, false)
    A2 = L * U

    error = eucl_norm(ogA - A2) / eucl_norm(ogA)

    println("Błąd względny bez wyboru: $error")

    return error
end

function experiment_LU_with_pivot(folder::String)
    A = read_from_file3("$folder/A.txt")
    ogA = deepcopy(A)
    (L, U) = custom_lu(A, true)
    A2 = L * U

    ogA.permutation = L.permutation

    error = eucl_norm(ogA - A2) / eucl_norm(ogA)

    println("Błąd względny z wyborem: $error")

    return error
end