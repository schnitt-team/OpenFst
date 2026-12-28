# OpenFst - fork to build Python wheels 
* this is a public fork from https://www.openfst.org/twiki/bin/view/FST/FstDownload
* see also  
  - https://github.com/google-research/openfst : the official Google repository
  - https://github.com/alphacep/openfst : patches from Nickolay V. Shmyrev
# Build with Make 
* this works for my setup
```bash 
./build-with-make.sh
```

## Default build steps 
* configure project 
* add missing dependencies - if needed
```bash
./configure
```
* make sure use more than 1 core 
```bash
make -j4 
```
* installs system-wide : probably not what you want
  * to specify install dir: use a `--prefix` path with `configure`   
```bash
make install
```

## Build with Python Bindings
```
./configure --enable-python
```
```bash
make -j8

# when done -> look for the 'pywrapfst' binary
ldd ./src/extensions/python/.libs/pywrapfst.so
```
*  install
```
make install 
```


## Full example

```bash 
./configure  \
  --prefix=/opt/openfst/v1.8.5/ \
  --enable-bin             \
  --enable-compact-fsts    \
  --enable-compress        \
  --enable-const-fsts      \
  --enable-far             \
  --enable-fsts            \
  --enable-grm             \
  --enable-linear-fsts     \
  --enable-lookahead-fsts  \
  --enable-ngram-fsts      \
  --enable-python          \
  --enable-special
```
* select the number of cores for compilation
```bash 
make -j12
# use all the cores, if there is enough memory 
# make -j$(nproc) 
```
```bash
make install 
```
* check prefix dir
``` 
$ tree -d /opt/openfst/v1.8.5
/opt/openfst/v1.8.5
├── bin
├── include
│   └── fst
│       ├── extensions
│       │   ├── compress
│       │   ├── far
│       │   ├── linear
│       │   ├── mpdt
│       │   ├── ngram
│       │   ├── pdt
│       │   └── special
│       ├── script
│       ├── status
│       └── test
└── lib
    ├── fst
    └── python3.12
        └── site-packages


```

## Git Branching

```bash
upstream/v1.8.5       # as-is forked from official repo
dev/v1.8.5            # integration branch for a specific version
feat/v1.8.5/new-feat  # feature branch
```
