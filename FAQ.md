# Frequently asked questions

1. Why can't I run the demos, or use the `Csnippet` facility, or otherwise take advantage of the acceleration afforded by `pomp`'s use of compiled native codes?

    If your system does not support `R CMD SHLIB`, you won't be able to use these facilities.  To check this, run the following code snippet:
    ```
    cat("#include <R.h>\nvoid hello (void) {Rprintf(\"hello world!\\n\");}",file="hello.c")
    system("R CMD SHLIB hello.c")
    dyn.load(paste0("hello",.Platform$dynlib.ext))
   .C("hello",PACKAGE="hello")
    ```
    If it works, you should see
    ```
    hello world!
    list()
    ```
    If it doesn't work, consult the [installation instructions](http://kingaa.github.io/pomp/install.html).

1. Why do I get an error message about `gfortran` when I try to install **pomp** from source on my Mac?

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

1. Is the likelihood `mif` gives me the same as the likelihood I get from `pfilter`?

1. How can I explore the likelihood surface efficiently?