import os
from setuptools import Extension, setup

rel_dir = os.path.dirname(os.path.abspath(__file__))
repo_root = os.path.dirname(rel_dir)
# 'INSTALL_DIR' is set in Makefile
install_dir = os.environ.get("INSTALL_DIR", os.path.join(rel_dir, "build", "openfst-stage"))

ext = Extension(
    name="pywrapfst",
    sources=[os.path.join(repo_root, "src", "extensions", "python", "pywrapfst.cpp")],
    include_dirs=[os.path.join(install_dir, "include")],
    library_dirs=[os.path.join(install_dir, "lib")],
    libraries=["fstfarscript", "fstfar", "fstscript", "fst", "m", "dl"],
    extra_compile_args=["-std=c++17", "-Wno-sign-compare"],
)

setup(
    name="pywrapfst",
    description="Python bindings for OpenFst",
    ext_modules=[ext],
)
