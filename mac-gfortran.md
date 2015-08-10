## Why do I get an error message about `gfortran` when I try to install **pomp** from source on my Mac?

Compilation of **pomp** requires a fortran compiler, which has not been installed (or not installed properly) on your system.
See the [installation instructions](http://kingaa.github.io/pomp/install.html).
If you do download a binary version of GCC fortran and wish to install it, first unpack the directory in a safe place (such as `~/gfortran`) and edit your `~/.R/Makevars` file to inform **R** as to where the compiler is.
Thus for example, I did
```
mkdir ~/gfortran
cd ~/gfortran
curl -O http://r.research.att.com/libs/gfortran-4.8.2-darwin13.tar.bz2
tar jxvf gfortran-4.8.2-darwin13.tar.bz2
rm -f gfortran-4.8.2-darwin13.tar.bz2
```
then edited my `~/.R/Makevars` file to include the following lines
```
F77 = ~/gfortran/usr/local/bin/gfortran
FC = ~/gfortran/usr/local/bin/gfortran
FLIBS = -L~/gfortran/usr/local/lib
```
