#ifndef FILE_H
#define FILE_H

#include <stdio.h>
#include <strlib.h>

#define file FILE*

file new_file(str path);

int has_next_line(file f);

str get_next_line(file f);

#endif
