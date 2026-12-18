## Process this file with automake to generate Makefile.in

AUTOMAKE_OPTIONS = cygnus

BOARD_NAME = iq80310

@COMMON_IN@

if BUILD_IT
DEPEND_TARGETS=$(patsubst %.o,.deps/%.d,$(OBJECTS))
BOARD_TARGET  = 
BOARD_HDRS = @top_srcdir@/include/bsp/$(BOARD_NAME).h
BOARD_SPECS = $(BOARD_NAME).specs
BOARD_XTRAS = $(BOARD_NAME)-crt0.o
endif

BOARD_INCDIR = $(top_srcdir)/include
BOARD_ROM_STARTUP = 
BOARD_ROM_SPECS   = 

COMP_FLAGS= -L. -B./ -B${top_srcdir}/../../common/ -DHAVE_BSP_CLOCK
LDFLAGS = $(COMP_FLAGS)
AM_CFLAGS = $(LDFLAGS) -DNO_INIT_FUNCTION

INCLUDES = $(BSP_INCLUDES) -I$(BOARD_INCDIR)

noinst_DATA = $(DEPEND_TARGETS) $(BOARD_TARGET)
toollib_DATA = $(BOARD_XTRAS) $(BOARD_SPECS)
toollib_LIBRARIES = @BOARD_LIB@
EXTRA_LIBRARIES = libiq80310.a

CLEANFILES=

##
## Build just enough to support apps running on RedBoot
##
SYSLIB_SRC = open.c         \
	     close.c        \
	     exit.c         \
	     lseek.c        \
	     print.c        \
	     read.c         \
	     write.c        \
	     sbrk.c         \
	     getpid.c       \
	     fstat.c        \
	     isatty.c       \
	     kill.c         \
	     unlink.c       \
	     raise.c        \
	     gettimeofday.c \
	     times.c
	    
libiq80310_a_SOURCES = trap.S c_crt0.c  \
		     shared-data.c \
	             $(SYSLIB_SRC)

install-data-local: 
	$(mkinstalldirs) $(tooldir)/include/bsp
	-for i in $(BOARD_HDRS); do \
	    $(INSTALL_DATA) $$i $(tooldir)/include/bsp/`basename $$i`; \
	done;
	-for i in $(BOARD_SPECS); do \
	    $(INSTALL_DATA) $$i $(tooldir)/lib/`basename $$i`; \
	done;
