![OpenFst Logo](docs/images/logo.svg)
# OpenFst — Python Wheels

[![build-wheels](https://github.com/schnitt-team/OpenFst/actions/workflows/build-wheels.yml/badge.svg)](https://github.com/schnitt-team/OpenFst/actions/workflows/build-wheels.yml)
[![License](https://img.shields.io/github/license/schnitt-team/OpenFst?style=flat-square)](https://github.com/schnitt-team/OpenFst/blob/dev/v1.8.5/LICENSE)
[![C++17](https://img.shields.io/badge/C%2B%2B-17-blue.svg?style=flat-square&logo=cplusplus)](https://isocpp.org/)
[![Python](https://img.shields.io/badge/Python-3.10%20%7C%203.11%20%7C%203.12%20%7C%203.13-blue.svg?style=flat-square&logo=python&logoColor=white)](https://www.python.org/)

* pre-built Python wheels for OpenFst
* fork of legacy packages from: https://www.openfst.org/twiki/bin/view/FST/FstDownload
* see also  
  - https://github.com/google-research/openfst : Google's official repo
  - https://github.com/alphacep/openfst : patches from Nickolay V. Shmyrev



# Build OpenFst Python Wheels
* build with `make`
* makefile is in dir `release`, target is `dist`
```bash
make -C release dist
```
* check output
```
$ tree /tmp/openfst-build/stage-05-dist/
/tmp/openfst-build/stage-05-dist/
├── pywrapfst-1.8.5-cp310-cp310-manylinux_2_39_x86_64.whl
├── pywrapfst-1.8.5-cp311-cp311-manylinux_2_39_x86_64.whl
├── pywrapfst-1.8.5-cp312-cp312-manylinux_2_39_x86_64.whl
└── pywrapfst-1.8.5-cp313-cp313-manylinux_2_39_x86_64.whl
```

* install the wheel into your env

```
uv venv 
source ./venv/bin/activate
uv pip install /tmp/openfst-build/stage-05-dist/pywrapfst-1.8.5-cp313-cp313-manylinux_2_39_x86_64.whl
```


# Build OpenFst manually

## Default build 
* install system-wide, so `sudo` is needed
```bash
./configure
make -j4 
make install
```

## Build with Python Bindings
```
./configure --enable-python --prefix=/opt/openfst/v1.8.5/ 
```
```bash
make -j8

# assert binary is built
ldd ./src/extensions/python/.libs/pywrapfst.so
```
* install, if needed

```
make install 
```
* results in this install tree
``` 
$ tree -d /opt/openfst/v1.8.5
/opt/openfst/v1.8.5
├── bin
├── include
│   └── fst
│       ├── extensions
│       ├── script
│       ├── status
│       └── test
└── lib
    ├── fst
    └── python3.12
        └── site-packages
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

make install 
```


# Dev Notes
## Git Branching

```bash
upstream/v1.8.5       # as-is forked from official repo
dev/v1.8.5            # integration branch for a specific version
feat/v1.8.5/new-feat  # feature branch
```


