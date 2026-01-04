fun R_O_InC(A:matrix, i:nat, j:nat， rows:nat, cols:nat) -> M:matrix
! require: A is a matrix with more than 2 rows , i != j, i and j in[0:rows(A))

	for k in [0:cols) do
	{
		swap(A[i][k], A[j][k]);
	}

! ensure: M is a matrix produced by A after interchanging the i-th row with j-th row


fun R_O_MBS(A:matrix, i:nat, s:num, cols:nat) -> M:matrix
! require: A is matrix.

	for k in [0:cols) do
	{
		A[i][k] := s*A[i][k]
	}

! ensure: M is produced by multiplying each element in the i-th row in A by scalar s.


fun R_O_Add(A:matrix, i:nat, j:nat, cols:nat) -> M:matrix
! require: A is a matrix with more than 2 rows.

	for k in [0:cols) do
	{
		A[i][k] := A[i][k] + A[j][k]
	}	

! ensure: M is produced by adding the elements in the i-th and j-th rows in A correspondingly.


fun buildA(s:str, n:nat) -> a:arr(float)
! require: s is a string made up of "number" and ' ' with '\0' in the end.
	   s describes n numbers.

	k := 0
	i := 0
	j := search(s,i,' ')
	
	while k < n-1 do
	{
		a[k] := str2flo(s,i,j)
		i    := j+1
		j    := search(s,i,' ')
		k    := k+1
	}
	
	i    := j+1
	j    := len(s)
	a[k] := str2flo(s,i,j)
	
! ensure: a[i] : i in [0:count_char(s, ' ')+1) is the i-th number in s.


fun buildM_and_reduce(f:file) -> M:arr(arr(float))
! require: f is a text with the correct form in PA2

	
	line    := get_next_line(f)
	rows    := atoi(line)
	a       := get_next_line(f)
	cols    := count_char(a, ' ') + 1
	M[0]    := buildA(a, m)
	k       := 1	

	while has_next_line = 1 do
	{
		line := get_next_line(f)
		M[k] := buildA(line, m)
		k    := k+1
	}

	for z in [0:cols-1) do
	{
		
	}		
	

! ensure: M is the matrix with numbers in f in the reduced echelon form


fun check(A:matrix) -> res:nat
! require: A is a matrix in reduced echolon form.

		

! ensure: res is 1 <=> the linear equation system has a unique solution.
	  res is 0 <=> the system dosen not has a unique solution.


fun print_solution(A:matrix) -> void
! require: The system has a unique solution.

! ensure: print the unique solution of A.
