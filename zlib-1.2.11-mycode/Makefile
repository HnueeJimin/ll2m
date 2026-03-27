# Makefile for ll2m_zlb
# LL2M
# LL2M

# To compile and test, type:
#    ./configure; make test
# Normally configure builds both a static and a shared library.
# If you want to build just a static library, use: ./configure --static

# To use the asm code, type:
#    cp contrib/asm?86/match.S ./match.S
#    make LOC=-DASMV OBJA=match.o

# To install /usr/local/lib/libz.* and /usr/local/include/ll2m_zlb.h, type:
#    make install
# To install in $HOME instead of /usr/local, use:
#    make install prefix=$HOME

CC=gcc

CFLAGS=-O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN
#CFLAGS=-O -DMAX_WBITS=14 -DMAX_MEM_LEVEL=7
#CFLAGS=-g -DZLIB_DEBUG
#CFLAGS=-O3 -Wall -Wwrite-strings -Wpointer-arith -Wconversion \
#           -Wstrict-prototypes -Wmissing-prototypes

SFLAGS=-O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN
LDFLAGS=
TEST_LDFLAGS=-L. libz.a
LDSHARED=gcc
CPP=gcc -E

STATICLIB=libz.a
SHAREDLIB=
SHAREDLIBV=
SHAREDLIBM=
LIBS=$(STATICLIB) $(SHAREDLIBV)

AR=ar
ARFLAGS=rc
RANLIB=ranlib
LDCONFIG=ldconfig
LDSHAREDLIBC=-lc
TAR=tar
SHELL=/bin/sh
EXE=

prefix =/usr/local
exec_prefix =${prefix}
libdir =${exec_prefix}/lib
sharedlibdir =${libdir}
includedir =${prefix}/include
mandir =${prefix}/share/man
man3dir = ${mandir}/man3
pkgconfigdir = ${libdir}/pkgconfig
SRCDIR=
ZINC=
ZINCOUT=-I.

OBJZ = ll2m_a32.o ll2m_c32.o ll2m_dfl.o ll2m_ifb.o ll2m_iff.o ll2m_ifl.o ll2m_ift.o ll2m_tre.o ll2m_zut.o
OBJG = ll2m_cmp.o ll2m_unc.o ll2m_gzc.o ll2m_gzl.o ll2m_gzr.o ll2m_gzw.o
OBJC = $(OBJZ) $(OBJG)

PIC_OBJZ = ll2m_a32.lo ll2m_c32.lo ll2m_dfl.lo ll2m_ifb.lo ll2m_iff.lo ll2m_ifl.lo ll2m_ift.lo ll2m_tre.lo ll2m_zut.lo
PIC_OBJG = ll2m_cmp.lo ll2m_unc.lo ll2m_gzc.lo ll2m_gzl.lo ll2m_gzr.lo ll2m_gzw.lo
PIC_OBJC = $(PIC_OBJZ) $(PIC_OBJG)

# to use the asm code: make OBJA=match.o, PIC_OBJA=match.lo
OBJA =
PIC_OBJA =

OBJS = $(OBJC) $(OBJA)

PIC_OBJS = $(PIC_OBJC) $(PIC_OBJA)

all: static all64

static: example$(EXE) minigzip$(EXE)

shared: examplesh$(EXE) minigzipsh$(EXE)

all64: example64$(EXE) minigzip64$(EXE)

check: test

test: all teststatic test64

teststatic: static
	@TMPST=tmpst_$$; \
	if echo hello world | ./minigzip | ./minigzip -d && ./example $$TMPST ; then \
	  echo '		*** ll2m_zlb test OK ***'; \
	else \
	  echo '		*** ll2m_zlb test FAILED ***'; false; \
	fi; \
	rm -f $$TMPST

testshared: shared
	@LD_LIBRARY_PATH=`pwd`:$(LD_LIBRARY_PATH) ; export LD_LIBRARY_PATH; \
	LD_LIBRARYN32_PATH=`pwd`:$(LD_LIBRARYN32_PATH) ; export LD_LIBRARYN32_PATH; \
	DYLD_LIBRARY_PATH=`pwd`:$(DYLD_LIBRARY_PATH) ; export DYLD_LIBRARY_PATH; \
	SHLIB_PATH=`pwd`:$(SHLIB_PATH) ; export SHLIB_PATH; \
	TMPSH=tmpsh_$$; \
	if echo hello world | ./minigzipsh | ./minigzipsh -d && ./examplesh $$TMPSH; then \
	  echo '		*** ll2m_zlb shared test OK ***'; \
	else \
	  echo '		*** ll2m_zlb shared test FAILED ***'; false; \
	fi; \
	rm -f $$TMPSH

test64: all64
	@TMP64=tmp64_$$; \
	if echo hello world | ./minigzip64 | ./minigzip64 -d && ./example64 $$TMP64; then \
	  echo '		*** ll2m_zlb 64-bit test OK ***'; \
	else \
	  echo '		*** ll2m_zlb 64-bit test FAILED ***'; false; \
	fi; \
	rm -f $$TMP64

infcover.o: $(SRCDIR)test/infcover.c $(SRCDIR)ll2m_zlb.h ll2m_zcf.h
	$(CC) $(CFLAGS) $(ZINCOUT) -c -o $@ $(SRCDIR)test/infcover.c

infcover: infcover.o libz.a
	$(CC) $(CFLAGS) -o $@ infcover.o libz.a

cover: infcover
	rm -f *.gcda
	./infcover
	gcov inf*.c

libz.a: $(OBJS)
	$(AR) $(ARFLAGS) $@ $(OBJS)
	-@ ($(RANLIB) $@ || true) >/dev/null 2>&1

match.o: match.S
	$(CPP) match.S > _match.s
	$(CC) -c _match.s
	mv _match.o match.o
	rm -f _match.s

match.lo: match.S
	$(CPP) match.S > _match.s
	$(CC) -c -fPIC _match.s
	mv _match.o match.lo
	rm -f _match.s

example.o: $(SRCDIR)test/example.c $(SRCDIR)ll2m_zlb.h ll2m_zcf.h
	$(CC) $(CFLAGS) $(ZINCOUT) -c -o $@ $(SRCDIR)test/example.c

minigzip.o: $(SRCDIR)test/minigzip.c $(SRCDIR)ll2m_zlb.h ll2m_zcf.h
	$(CC) $(CFLAGS) $(ZINCOUT) -c -o $@ $(SRCDIR)test/minigzip.c

example64.o: $(SRCDIR)test/example.c $(SRCDIR)ll2m_zlb.h ll2m_zcf.h
	$(CC) $(CFLAGS) $(ZINCOUT) -D_FILE_OFFSET_BITS=64 -c -o $@ $(SRCDIR)test/example.c

minigzip64.o: $(SRCDIR)test/minigzip.c $(SRCDIR)ll2m_zlb.h ll2m_zcf.h
	$(CC) $(CFLAGS) $(ZINCOUT) -D_FILE_OFFSET_BITS=64 -c -o $@ $(SRCDIR)test/minigzip.c


ll2m_a32.o: $(SRCDIR)ll2m_a32.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_a32.c

ll2m_c32.o: $(SRCDIR)ll2m_c32.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_c32.c

ll2m_dfl.o: $(SRCDIR)ll2m_dfl.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_dfl.c

ll2m_ifb.o: $(SRCDIR)ll2m_ifb.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_ifb.c

ll2m_iff.o: $(SRCDIR)ll2m_iff.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_iff.c

ll2m_ifl.o: $(SRCDIR)ll2m_ifl.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_ifl.c

ll2m_ift.o: $(SRCDIR)ll2m_ift.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_ift.c

ll2m_tre.o: $(SRCDIR)ll2m_tre.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_tre.c

ll2m_zut.o: $(SRCDIR)ll2m_zut.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_zut.c

ll2m_cmp.o: $(SRCDIR)ll2m_cmp.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_cmp.c

ll2m_unc.o: $(SRCDIR)ll2m_unc.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_unc.c

ll2m_gzc.o: $(SRCDIR)ll2m_gzc.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_gzc.c

ll2m_gzl.o: $(SRCDIR)ll2m_gzl.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_gzl.c

ll2m_gzr.o: $(SRCDIR)ll2m_gzr.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_gzr.c

ll2m_gzw.o: $(SRCDIR)ll2m_gzw.c
	$(CC) $(CFLAGS) $(ZINC) -c -o $@ $(SRCDIR)ll2m_gzw.c


ll2m_a32.lo: $(SRCDIR)ll2m_a32.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_a32.o $(SRCDIR)ll2m_a32.c
	-@mv objs/ll2m_a32.o $@

ll2m_c32.lo: $(SRCDIR)ll2m_c32.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_c32.o $(SRCDIR)ll2m_c32.c
	-@mv objs/ll2m_c32.o $@

ll2m_dfl.lo: $(SRCDIR)ll2m_dfl.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_dfl.o $(SRCDIR)ll2m_dfl.c
	-@mv objs/ll2m_dfl.o $@

ll2m_ifb.lo: $(SRCDIR)ll2m_ifb.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_ifb.o $(SRCDIR)ll2m_ifb.c
	-@mv objs/ll2m_ifb.o $@

ll2m_iff.lo: $(SRCDIR)ll2m_iff.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_iff.o $(SRCDIR)ll2m_iff.c
	-@mv objs/ll2m_iff.o $@

ll2m_ifl.lo: $(SRCDIR)ll2m_ifl.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_ifl.o $(SRCDIR)ll2m_ifl.c
	-@mv objs/ll2m_ifl.o $@

ll2m_ift.lo: $(SRCDIR)ll2m_ift.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_ift.o $(SRCDIR)ll2m_ift.c
	-@mv objs/ll2m_ift.o $@

ll2m_tre.lo: $(SRCDIR)ll2m_tre.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_tre.o $(SRCDIR)ll2m_tre.c
	-@mv objs/ll2m_tre.o $@

ll2m_zut.lo: $(SRCDIR)ll2m_zut.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_zut.o $(SRCDIR)ll2m_zut.c
	-@mv objs/ll2m_zut.o $@

ll2m_cmp.lo: $(SRCDIR)ll2m_cmp.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_cmp.o $(SRCDIR)ll2m_cmp.c
	-@mv objs/ll2m_cmp.o $@

ll2m_unc.lo: $(SRCDIR)ll2m_unc.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_unc.o $(SRCDIR)ll2m_unc.c
	-@mv objs/ll2m_unc.o $@

ll2m_gzc.lo: $(SRCDIR)ll2m_gzc.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_gzc.o $(SRCDIR)ll2m_gzc.c
	-@mv objs/ll2m_gzc.o $@

ll2m_gzl.lo: $(SRCDIR)ll2m_gzl.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_gzl.o $(SRCDIR)ll2m_gzl.c
	-@mv objs/ll2m_gzl.o $@

ll2m_gzr.lo: $(SRCDIR)ll2m_gzr.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_gzr.o $(SRCDIR)ll2m_gzr.c
	-@mv objs/ll2m_gzr.o $@

ll2m_gzw.lo: $(SRCDIR)ll2m_gzw.c
	-@mkdir objs 2>/dev/null || test -d objs
	$(CC) $(SFLAGS) $(ZINC) -DPIC -c -o objs/ll2m_gzw.o $(SRCDIR)ll2m_gzw.c
	-@mv objs/ll2m_gzw.o $@


placebo $(SHAREDLIBV): $(PIC_OBJS) libz.a
	$(LDSHARED) $(SFLAGS) -o $@ $(PIC_OBJS) $(LDSHAREDLIBC) $(LDFLAGS)
	rm -f $(SHAREDLIB) $(SHAREDLIBM)
	ln -s $@ $(SHAREDLIB)
	ln -s $@ $(SHAREDLIBM)
	-@rmdir objs

example$(EXE): example.o $(STATICLIB)
	$(CC) $(CFLAGS) -o $@ example.o $(TEST_LDFLAGS)

minigzip$(EXE): minigzip.o $(STATICLIB)
	$(CC) $(CFLAGS) -o $@ minigzip.o $(TEST_LDFLAGS)

examplesh$(EXE): example.o $(SHAREDLIBV)
	$(CC) $(CFLAGS) -o $@ example.o -L. $(SHAREDLIBV)

minigzipsh$(EXE): minigzip.o $(SHAREDLIBV)
	$(CC) $(CFLAGS) -o $@ minigzip.o -L. $(SHAREDLIBV)

example64$(EXE): example64.o $(STATICLIB)
	$(CC) $(CFLAGS) -o $@ example64.o $(TEST_LDFLAGS)

minigzip64$(EXE): minigzip64.o $(STATICLIB)
	$(CC) $(CFLAGS) -o $@ minigzip64.o $(TEST_LDFLAGS)

install-libs: $(LIBS)
	-@if [ ! -d $(DESTDIR)$(exec_prefix)  ]; then mkdir -p $(DESTDIR)$(exec_prefix); fi
	-@if [ ! -d $(DESTDIR)$(libdir)       ]; then mkdir -p $(DESTDIR)$(libdir); fi
	-@if [ ! -d $(DESTDIR)$(sharedlibdir) ]; then mkdir -p $(DESTDIR)$(sharedlibdir); fi
	-@if [ ! -d $(DESTDIR)$(man3dir)      ]; then mkdir -p $(DESTDIR)$(man3dir); fi
	-@if [ ! -d $(DESTDIR)$(pkgconfigdir) ]; then mkdir -p $(DESTDIR)$(pkgconfigdir); fi
	rm -f $(DESTDIR)$(libdir)/$(STATICLIB)
	cp $(STATICLIB) $(DESTDIR)$(libdir)
	chmod 644 $(DESTDIR)$(libdir)/$(STATICLIB)
	-@($(RANLIB) $(DESTDIR)$(libdir)/libz.a || true) >/dev/null 2>&1
	-@if test -n "$(SHAREDLIBV)"; then \
	  rm -f $(DESTDIR)$(sharedlibdir)/$(SHAREDLIBV); \
	  cp $(SHAREDLIBV) $(DESTDIR)$(sharedlibdir); \
	  echo "cp $(SHAREDLIBV) $(DESTDIR)$(sharedlibdir)"; \
	  chmod 755 $(DESTDIR)$(sharedlibdir)/$(SHAREDLIBV); \
	  echo "chmod 755 $(DESTDIR)$(sharedlibdir)/$(SHAREDLIBV)"; \
	  rm -f $(DESTDIR)$(sharedlibdir)/$(SHAREDLIB) $(DESTDIR)$(sharedlibdir)/$(SHAREDLIBM); \
	  ln -s $(SHAREDLIBV) $(DESTDIR)$(sharedlibdir)/$(SHAREDLIB); \
	  ln -s $(SHAREDLIBV) $(DESTDIR)$(sharedlibdir)/$(SHAREDLIBM); \
	  ($(LDCONFIG) || true)  >/dev/null 2>&1; \
	fi
	rm -f $(DESTDIR)$(man3dir)/ll2m_zlb.3
	cp $(SRCDIR)ll2m_zlb.3 $(DESTDIR)$(man3dir)
	chmod 644 $(DESTDIR)$(man3dir)/ll2m_zlb.3
	rm -f $(DESTDIR)$(pkgconfigdir)/ll2m_zlb.pc
	cp ll2m_zlb.pc $(DESTDIR)$(pkgconfigdir)
	chmod 644 $(DESTDIR)$(pkgconfigdir)/ll2m_zlb.pc
# The ranlib in install is needed on NeXTSTEP which checks file times
# ldconfig is for Linux

install: install-libs
	-@if [ ! -d $(DESTDIR)$(includedir)   ]; then mkdir -p $(DESTDIR)$(includedir); fi
	rm -f $(DESTDIR)$(includedir)/ll2m_zlb.h $(DESTDIR)$(includedir)/ll2m_zcf.h
	cp $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(DESTDIR)$(includedir)
	chmod 644 $(DESTDIR)$(includedir)/ll2m_zlb.h $(DESTDIR)$(includedir)/ll2m_zcf.h

uninstall:
	cd $(DESTDIR)$(includedir) && rm -f ll2m_zlb.h ll2m_zcf.h
	cd $(DESTDIR)$(libdir) && rm -f libz.a; \
	if test -n "$(SHAREDLIBV)" -a -f $(SHAREDLIBV); then \
	  rm -f $(SHAREDLIBV) $(SHAREDLIB) $(SHAREDLIBM); \
	fi
	cd $(DESTDIR)$(man3dir) && rm -f ll2m_zlb.3
	cd $(DESTDIR)$(pkgconfigdir) && rm -f ll2m_zlb.pc

docs: ll2m_zlb.3.pdf

ll2m_zlb.3.pdf: $(SRCDIR)ll2m_zlb.3
	groff -mandoc -f H -T ps $(SRCDIR)ll2m_zlb.3 | ps2pdf - $@

ll2m_zcf.h.cmakein: $(SRCDIR)ll2m_zcf.h.in
	-@ TEMPFILE=zconfh_$$; \
	echo "/#define ZCONF_H/ a\\\\\n#cmakedefine Z_PREFIX\\\\\n#cmakedefine Z_HAVE_UNISTD_H\n" >> $$TEMPFILE &&\
	sed -f $$TEMPFILE $(SRCDIR)ll2m_zcf.h.in > $@ &&\
	touch -r $(SRCDIR)ll2m_zcf.h.in $@ &&\
	rm $$TEMPFILE

ll2m_zcf: $(SRCDIR)ll2m_zcf.h.in
	cp -p $(SRCDIR)ll2m_zcf.h.in ll2m_zcf.h

mostlyclean: clean
clean:
	rm -f *.o *.lo *~ \
	   example$(EXE) minigzip$(EXE) examplesh$(EXE) minigzipsh$(EXE) \
	   example64$(EXE) minigzip64$(EXE) \
	   infcover \
	   libz.* foo.gz so_locations \
	   _match.s maketree contrib/infback9/*.o
	rm -rf objs
	rm -f *.gcda *.gcno *.gcov
	rm -f contrib/infback9/*.gcda contrib/infback9/*.gcno contrib/infback9/*.gcov

maintainer-clean: distclean
distclean: clean ll2m_zcf ll2m_zcf.h.cmakein docs
	rm -f Makefile ll2m_zlb.pc configure.log
	-@rm -f .DS_Store
	@if [ -f Makefile.in ]; then \
	printf 'all:\n\t-@echo "Please use ./configure first.  Thank you."\n' > Makefile ; \
	printf '\ndistclean:\n\tmake -f Makefile.in distclean\n' >> Makefile ; \
	touch -r $(SRCDIR)Makefile.in Makefile ; fi
	@if [ ! -f ll2m_zcf.h.in ]; then rm -f ll2m_zcf.h ll2m_zcf.h.cmakein ; fi
	@if [ ! -f ll2m_zlb.3 ]; then rm -f ll2m_zlb.3.pdf ; fi

tags:
	etags $(SRCDIR)*.[ch]

ll2m_a32.o ll2m_zut.o: $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h
ll2m_gzc.o ll2m_gzl.o ll2m_gzr.o ll2m_gzw.o: $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(SRCDIR)gzguts.h
ll2m_cmp.o example.o minigzip.o ll2m_unc.o: $(SRCDIR)ll2m_zlb.h ll2m_zcf.h
ll2m_c32.o: $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(SRCDIR)ll2m_c32.h
ll2m_dfl.o: $(SRCDIR)ll2m_dfl.h $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h
ll2m_ifb.o ll2m_ifl.o: $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(SRCDIR)ll2m_ift.h $(SRCDIR)ll2m_ifl.h $(SRCDIR)ll2m_iff.h $(SRCDIR)inffixed.h
ll2m_iff.o: $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(SRCDIR)ll2m_ift.h $(SRCDIR)ll2m_ifl.h $(SRCDIR)ll2m_iff.h
ll2m_ift.o: $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(SRCDIR)ll2m_ift.h
ll2m_tre.o: $(SRCDIR)ll2m_dfl.h $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(SRCDIR)ll2m_tre.h

ll2m_a32.lo ll2m_zut.lo: $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h
ll2m_gzc.lo ll2m_gzl.lo ll2m_gzr.lo ll2m_gzw.lo: $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(SRCDIR)gzguts.h
ll2m_cmp.lo example.lo minigzip.lo ll2m_unc.lo: $(SRCDIR)ll2m_zlb.h ll2m_zcf.h
ll2m_c32.lo: $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(SRCDIR)ll2m_c32.h
ll2m_dfl.lo: $(SRCDIR)ll2m_dfl.h $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h
ll2m_ifb.lo ll2m_ifl.lo: $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(SRCDIR)ll2m_ift.h $(SRCDIR)ll2m_ifl.h $(SRCDIR)ll2m_iff.h $(SRCDIR)inffixed.h
ll2m_iff.lo: $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(SRCDIR)ll2m_ift.h $(SRCDIR)ll2m_ifl.h $(SRCDIR)ll2m_iff.h
ll2m_ift.lo: $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(SRCDIR)ll2m_ift.h
ll2m_tre.lo: $(SRCDIR)ll2m_dfl.h $(SRCDIR)ll2m_zut.h $(SRCDIR)ll2m_zlb.h ll2m_zcf.h $(SRCDIR)ll2m_tre.h
