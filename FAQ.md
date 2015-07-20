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

    Compilation of **pomp** requires a fortran compiler, which has not been installed on your system.
        See the [installation instructions](http://kingaa.github.io/pomp/install.html).
