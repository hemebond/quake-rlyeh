CC=fteqcc64
# CFLAGS=-O3  # Disabled because optimisations removes centerprint which then breaks some detection
CFLAGS=



# all: effectinfo.txt progs.dat csprogs.dat
# all: progs.dat csprogs.dat
.PHONY: all
all: progs.dat \
     csprogs.dat \
     menu.dat

.PHONY: clean
clean:
	rm *.lno
	rm *.dat



# menuqc is only used when you want to replace the main game menus
menu.dat: $(shell find qc/ -type f -name "*.src") $(shell find qc/ -name *.qc)
	$(CC) $(CFLAGS) -srcfile qc/m_progs.src


progs.dat: $(shell find qc/ -type f -name "*.src") $(shell find qc/ -type f -name "*.qc")
	$(CC) $(CFLAGS) -srcfile qc/sv_progs.src


csprogs.dat: $(shell find qc/ -type f -name "*.src") $(shell find qc/ -type f -name "*.qc")
	$(CC) $(CFLAGS) -srcfile qc/cl_progs.src
