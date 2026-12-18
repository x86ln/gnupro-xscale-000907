MI=/home/cygweb/htdocs/eng/debugger/lib/mi

all: gdbmi.html gdbmi_toc.html

gdbmi.html: gdbmi.texinfo
	texi2html -monolithic gdbmi.texinfo

gdbmi_toc.html: gdbmi.texinfo
	texi2html -split_chapter gdbmi.texinfo

html: gdbmi_toc.html gdbmi.html

install: gdbmi.html gdbmi_toc.html
	rsync -v --rsh=ssh --rsync-path=/usr/clocal/bin/rsync \
		*.html cygweb.cygnus.com:$(MI)

clean:
	rm -f *.html
