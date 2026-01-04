#ifndef ARRAY_H
#define ARRAY_H

#include <stdlib.h>
#include <strlib.h>
#include <file.h>

#define arr(content_type__) \
	content_type__*

#define new(content_type__, size) \
	(arr(content_type__))malloc((size)*sizeof(content_type__))


#endif
