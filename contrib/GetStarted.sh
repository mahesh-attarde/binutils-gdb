#! /bin/bash
SRC_REPO=$PWD
cd $SRC_REPO
mkdir dependent
${SRC_REPO}/contrib/download_prerequisite
cd gmp
./configure --prefix=$SRC_REPO/dependent/install 
make -j32 install
cd ../mpfr  
./configure --with-gmp-include=$SRC_REPO/dependent/install/include  \
--with-gmp-lib=$SRC_REPO/dependent/install/lib --prefix=$SRC_REPO/dependent/install
make -j32 install
cd ../mpc
./configure --with-gmp-include=$SRC_REPO/dependent/install/include  \
--with-gmp-lib=$SRC_REPO/dependent/install/lib --prefix=$SRC_REPO/dependent/install
make -j32 install
wget https://ftp.gnu.org/gnu/texinfo/texinfo-5.2.tar.xz
tar -xvf texinfo-5.2.tar.xz
cd texinfo-5.2
./configure --prefix=$SRC_REPO/dependent/install
make -j32 install
../configure --with-gmp=$SRC_REPO/dependent/install --enable-languages=c --disable-lto