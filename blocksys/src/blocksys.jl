#Paweł Stanik 272338
module blocksys

include("files.jl")
export read_right_sides, write_results, write_results_error, read_from_file3

include("matrix3.jl")
export Custom_matrix3, new_custom, truncate_row, swap_rows, new_L, get_coords

include("gauss_pivot3.jl")
export get_s, zero_column, gaussian_pivot

include("lu3.jl")
export custom_lu

include("lu_solve3.jl")
export lu_solve, permutate_vector

include("operations3.jl")
export regular_matrix, eucl_norm, mult_vec, inverse_perm

include("matrixgen.jl")
export matcond, blockmat, matrixgen

# include("matrix.jl")
# export Custom_matrix

# include("gauss_no_pivot.jl")
# export gaussian_no_pivot

# include("matrix2.jl")
# export Custom_matrix2, swap_rows, compute_s

# include("gauss_pivot.jl")
# export gaussian_pivot

# include("lu.jl")
# export custom_lu

# include("operations.jl")
# export permutation_matrix, regular_matrix, inverse_perm, eucl_norm, mult_vec

# include("lu_solve.jl")
# export lu_solve, permutate_vector

end # module blocksys
