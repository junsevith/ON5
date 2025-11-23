#Paweł Stanik 272338
using blocksys

#czytanie danej macierzy AAA i wektora prawych stron bbb z plików tekstowych

folder = "Dane10000_1_1"
A = read_from_file3("$folder/A.txt")
b = read_right_sides("$folder/b.txt")

#obliczanie wektora prawych stron bbb na podstawie wektora x (jak na liście nr 2), tj. b = Ax, gdzie x = (1, . . . , 1)T. Mnożenie macierzy przez wektor

og = [1.0 for _ in eachindex(b)]
b2 = mult_vec(A, og)

#drukowanie obliczonego rozwiązania x do pliku tekstowego, jeśli macierz A i wektor prawych stron b były czytane z plików

begin
    A = deepcopy(A)
    b = deepcopy(b)

    x = gaussian_pivot(A, b, false)

    write_results(x, "x1.txt")
end

#drukowanie obliczonego rozwiązania x do pliku tekstowego, jeśli macierz A była czytana z pliku a wektor prawych stron b był obliczany

begin
    A = deepcopy(A)
    b = deepcopy(b)

    x = gaussian_pivot(A, b2, false)

    write_results_error(x, og, "x2.txt")
end

#testowanie rozwiązywania Ax = b

include("experiment1.jl")

println("Eliminacja Gaussa")

experiment_gauss_no_pivot(folder)

experiment_gauss_with_pivot(folder)

#testowanie rozwiązywania A=LU

include("experiment2.jl")

println("Rozkład LU")

experiment_LU_no_pivot(folder)

experiment_LU_with_pivot(folder)

#testowanie rozwiązywania przy użyciu LU: LUx=A

include("experiment3.jl")

println("Rozwiązywanie z użyciem LU")

experiment_LU_solve_no_pivot(folder)

experiment_LU_solve_with_pivot(folder)