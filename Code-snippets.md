# Code snippets

## Use this page to post useful snippets of code


***
### Test of ability to compile and dynamically load C
The following tests whether you have the ability to compile codes and dynamically link them into an `R` session:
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
If it doesn't work, consult the installation instructions for your system!
***