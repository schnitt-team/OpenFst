<div align="center">

# OpenFst — Python Wheels

[![License](https://img.shields.io/github/license/schnitt-team/OpenFst?style=flat-square)](https://github.com/schnitt-team/OpenFst/blob/dev/v1.8.5/LICENSE)
[![C++17](https://img.shields.io/badge/C%2B%2B-17-blue.svg?style=flat-square&logo=cplusplus)](https://isocpp.org/)
[![Python](https://img.shields.io/badge/Python-3.10%20%7C%203.11%20%7C%203.12-blue.svg?style=flat-square&logo=python&logoColor=white)](https://www.python.org/)

*Pre-built Python wheels for OpenFst.*

</div>



[![License](https://img.shields.io/github/license/OWNER/REPO?style=flat-square)](https://github.com/OWNER/REPO/blob/main/LICENSE)
[![C++17](https://img.shields.io/badge/C%2B%2B-17-blue.svg?style=flat-square&logo=cplusplus)](https://isocpp.org/)
[![Python](https://img.shields.io/badge/Python-3.10%20%7C%203.11%20%7C%203.12-blue.svg?style=flat-square&logo=python&logoColor=white)](https://www.python.org/)

# OpenFst - a fork for Python wheels 
* this is a public fork from https://www.openfst.org/twiki/bin/view/FST/FstDownload
* see also  
  - https://github.com/google-research/openfst : latest-greatest
  - https://github.com/alphacep/openfst : patches from Nickolay V. Shmyrev




# Build OpenFst Python wheel
* build with `make`
```
make -C release dist
```

* install into your env

```
uv venv 
source ./venv/bin/activate
uv pip install /
```


# Build OpenFst manually

## Default build 
* configure project and add missing dependencies
```bash
./configure
make -j4 
make install
```

## Build with Python Bindings
```
./configure --enable-python
```
```bash
make -j8

# look for the binary
ldd ./src/extensions/python/.libs/pywrapfst.so
```
* it should result in 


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
* select number of cores to build with
```bash 
make -j12
# if there is enough memory, use all the cores
# make  `-j$(nproc)` 
```
```bash
make install 
```
If successful, the result as follows: 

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

# Dev Notes
## Git Branching

```bash
upstream/v1.8.5       # as-is forked from official repo
dev/v1.8.5            # integration branch for a specific version
feat/v1.8.5/new-feat  # feature branch
```
