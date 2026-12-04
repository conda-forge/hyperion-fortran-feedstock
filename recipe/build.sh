#!/bin/bash

# Since version 1.0.0, configure enables optimization by default (-O2, and
# link-time optimization for gfortran)
./configure --prefix=$PREFIX

# Each binary is built in its own directory, so they can be built in parallel
make -j${CPU_COUNT}

# In some cases the compilation process can produce .dSYM debug directories,
# so we remove those before installation
rm -rf bin/*.dSYM

make install
