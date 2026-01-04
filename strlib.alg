fun len(s:str) -> length:nat
! require: s is a string with '\0' in the end.

	length := 0

	while s[length] != '\0' do
	{
		length := length+1
	}
	
! ensure: length is the number of the char of s.


void fun swap(a:float, b:float) 

	t := a
	a := b
	b := a

! ensure: a and b swap their values.


fun count_char(s:str, c:char) -> n:nat
! require: s is a no empty string with '\0' in the end.

	n := 0

	for i in [0:len(s)) do
	{
		if s[i] = c
		{	
			n := n+1		
		}
	}

! ensure: n is the number of c in sentence.


fun search(s:str, i:nat, c:char) -> j:nat
! require: s is a string with '\0' in the end.
	   i is in [0:len(s)).

	k := i

	found := 0
	
	while k < len(s) && found != 1 do
	{
		found := s[k] = c
		k     := k+1
	}

! ensure:  c is in s[i:len(s)] => j is the least j s.t. j>=i, s[j] = c.
	   c is not in s[1:len(s)] => j = len(s).


fun strcp(s:str, i:nat, j:nat) -> t:str
! require: i and j are in [0:len(s)) and i <= j.

	k := 0
	while i <= j do
	{
		t[k] := s[i]
		i    := i+1
		k    := k+1
	}
	
! ensure: t is the substring of s from i-th to j-th. 


fun str2flo(s:str, i:nat, j:nat) -> a:float
! require: i and j are in [0:len(s)) and i <= j.
	   s[i]~s[j] is describes a float number.

	t := strcp(s,i,j)
	a := atof(t)
	
! ensure: a is the float number that s[i]~s[j] describes.
