include bigwig.mk
include jkweb/inc/common.mk

# Unix specific linker flags
L += -lz

# build our MAKEFLAGS
# R needs spaces to be escaped ...
#
MFLGS := "CFLAGS=-I./jkweb/inc ${CFLAGS} ${COPT}"
# define a space
empty:=
space:= $(empty) $(empty)
MFLGSESC := $(subst $(space),\$(space),$(MFLGS))

# On macOS the linker requires explicit permission for symbols resolved at runtime
# (e.g. Rf_error from errabort.c, resolved when bigwiglib.so is loaded with R)
ifeq ($(UNAME_S),Darwin)
BWLIB_EXTRA_LDFLAGS=-undefined dynamic_lookup
else
BWLIB_EXTRA_LDFLAGS=
endif

all: bigwig.so

# Optional standalone C libraries (not installed with R package):
# make bigwiglib.a bigwiglib.so

jkweb.a:
	[ -d jkweb/lib/${MACHTYPE} ] || mkdir jkweb/lib/${MACHTYPE}
	$(MAKE) -C jkweb/lib HG_WARN="-w -D_FORTIFY_SOURCE=0" COPT="-O -g -DNDEBUG"
	ln -s jkweb/lib/${MACHTYPE}/jkweb.a jkweb.a	

bigwig.so: prepare jkweb.a bigWig_R.c utils_R.c bwgExtra.h bwgExtra.c bw_query.h bw_query.c bw_base.h bw_base.c bigWig_R2.c init.c
	@MAKEFLAGS=${MFLGSESC} $(R_HOME)/bin/R CMD SHLIB -o $@ bigWig_R.c utils_R.c bwgExtra.c  bw_base.c bw_query.c bigWig_R2.c init.c jkweb.a ${L}

bigwiglib.a: jkweb.a bw_query.h bw_query.c bw_base.h bw_base.c bigwiglib.c
	$(CC) -I./jkweb/inc ${CFLAGS} ${COPT} -c -o bigwiglib_base.o bw_base.c
	$(CC) -I./jkweb/inc ${CFLAGS} ${COPT} -c -o bigwiglib_query.o bw_query.c
	$(CC) -I./jkweb/inc ${CFLAGS} ${COPT} -c -o bigwiglib.o bigwiglib.c
	ar rcs $@ bigwiglib.o bigwiglib_base.o bigwiglib_query.o `find jkweb/ -name "*.o"`

bigwiglib.so: jkweb.a bw_query.h bw_query.c bw_base.h bw_base.c bigwiglib.c
	$(CC) -shared -I./jkweb/inc ${CFLAGS} ${COPT} -o $@ bw_base.c bw_query.c bigwiglib.c jkweb.a ${L} ${LDFLAGS} ${BWLIB_EXTRA_LDFLAGS}

clean:
	rm -f bigwig.so bigwiglib.a bigwiglib.so *.o jkweb.a
	$(MAKE) -C jkweb/lib clean
	rm -Rf bigwiglib.so.dSYM

tgtclean:
	rm -f bigwig.so bigwiglib.a bigwiglib.so *.o

.PHONY: prepare
