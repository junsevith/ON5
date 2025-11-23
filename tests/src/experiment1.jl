#Paweł Stanik 272338

function experiment_gauss_no_pivot(folder::String)
    A = read_from_file3("$folder/A.txt")
    b = read_right_sides("$folder/b.txt")

    x = gaussian_pivot(A, b, false)

    og = [1.0 for _ in eachindex(b)]
    error = norm(x - og) / norm(og)
    println("Błąd względny bez wyboru: $error")

    return error
end

function experiment_gauss_with_pivot(folder::String)
    A = read_from_file3("$folder/A.txt")
    b = read_right_sides("$folder/b.txt")

    x = gaussian_pivot(A, b, true)

    og = [1.0 for _ in eachindex(b)]
    error = norm(x - og) / norm(og)
    println("Błąd względny z wyborem: $error")

    return error
end