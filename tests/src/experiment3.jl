#Paweł Stanik 272338

function experiment_LU_solve_no_pivot(folder::String)
    A = read_from_file3("$folder/A.txt")
    b = read_right_sides("$folder/b.txt")
    og = [1.0 for _ in eachindex(b)]

    (L, U) = custom_lu(A, false)

    x = lu_solve(L, U, b)

    error = norm(x - og) / norm(og)
    println("Błąd względny bez wyboru: $error")

    return error
end

function experiment_LU_solve_with_pivot(folder::String)
    A = read_from_file3("$folder/A.txt")
    b = read_right_sides("$folder/b.txt")
    og = [1.0 for _ in eachindex(b)]

    (L, U) = custom_lu(A, true)

    x = lu_solve(L, U, b)

    error = norm(x - og) / norm(og)
    println("Błąd względny z wyborem: $error")

    return error
end