SCRIPT_DIR := $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
REPO_ROOT  := $(abspath $(SCRIPT_DIR)/..)
WS_DIR    := /tmp/openfst-build

BLD_DIR      := $(WS_DIR)/stage-01-build
INSTALL_DIR  := $(WS_DIR)/stage-02-install
PYBLD_DIR    := $(WS_DIR)/stage-03-pybuild
WHEEL_DIR    := $(WS_DIR)/stage-04-wheels
DIST_DIR     := $(WS_DIR)/stage-05-dist

PY_VERSIONS  := 3.10 3.11 3.12 3.13
OBJ_MAKEFILE := $(BLD_DIR)/Makefile
STAGE_LIB    := $(INSTALL_DIR)/lib/libfst.so
CPP_SRC      := $(REPO_ROOT)/src/extensions/python/pywrapfst.cpp
SETUP_PY     := $(SCRIPT_DIR)/setup.py

.PHONY: all configure build wheels clean-wheels clean reconfigure setup-auditwheel dist bootstrap
all: dist

configure: $(OBJ_MAKEFILE)
build: $(STAGE_LIB)
wheels: $(WHEEL_DIR)/.built
dist: $(DIST_DIR)/.bundled
bootstrap: $(REPO_ROOT)/configure

reconfigure:
	rm -f $(OBJ_MAKEFILE) $(STAGE_LIB)
	$(MAKE) configure

# Generate configure, Makefile.in etc. (ignored by git)
$(REPO_ROOT)/configure: $(REPO_ROOT)/configure.ac
	cd $(REPO_ROOT) && autoreconf -fi

# 0. dependencies
setup-auditwheel:
	uv tool install --with patchelf auditwheel

# 1. configure
$(OBJ_MAKEFILE): $(REPO_ROOT)/configure
	mkdir -p $(BLD_DIR) $(INSTALL_DIR)
	cd $(BLD_DIR) && $(REPO_ROOT)/configure --prefix=$(INSTALL_DIR) --enable-fsts --enable-far

# 2. Compile and stage C++ libraries
$(STAGE_LIB): $(OBJ_MAKEFILE)
	$(MAKE) -C $(BLD_DIR) -j$(shell nproc)
	$(MAKE) -C $(BLD_DIR) install

# 3. Build raw wheels
$(WHEEL_DIR)/.built: $(STAGE_LIB) $(SETUP_PY) $(CPP_SRC)
	rm -rf $(WHEEL_DIR) && mkdir -p $(WHEEL_DIR)
	for py_ver in $(PY_VERSIONS); do \
		INSTALL_DIR=$(INSTALL_DIR) uv run --managed-python --no-project --python $$py_ver \
			--with setuptools --with wheel \
			python $(SETUP_PY) \
				build --build-base $(PYBLD_DIR)/python-v$$py_ver \
				bdist_wheel --dist-dir $(WHEEL_DIR) || exit 1; \
	done
	touch $@


# 4. Bundle C++ .so libraries into standalone wheels
$(DIST_DIR)/.bundled: $(WHEEL_DIR)/.built
	rm -rf $(DIST_DIR) && mkdir -p $(DIST_DIR)
	LD_LIBRARY_PATH="$(INSTALL_DIR)/lib:$${LD_LIBRARY_PATH}" \
		uvx --with patchelf auditwheel repair $(WHEEL_DIR)/*.whl -w $(DIST_DIR)
	touch $@

# Capture EE
%:
	$(error No rule to make target '$@')

clean-wheels:
	rm -rf $(WS_DIR)/python-v* $(WHEEL_DIR) $(DIST_DIR)

clean:
	rm -rf $(WS_DIR)
