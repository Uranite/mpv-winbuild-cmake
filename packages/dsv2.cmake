configure_file(${CMAKE_CURRENT_SOURCE_DIR}/dsv2.pc.in ${CMAKE_CURRENT_BINARY_DIR}/dsv2.pc @ONLY)

set(DSV2_BUILD_SCRIPT ${CMAKE_CURRENT_BINARY_DIR}/build-dsv2.sh)
file(WRITE ${DSV2_BUILD_SCRIPT}
"#!/bin/bash
set -e
mkdir -p \"\$2\"
cd \"\$1\"
for f in bmc bs dsv dsv_decoder dsv_encoder frame hme hzcc sbt util; do
    ${TARGET_ARCH}-gcc -O3 -DDSV_MEMORY_STATS=0 -c src/\$f.c -o \"\$2/\$f.o\"
done
${TARGET_ARCH}-ar rcs \"\$2/libdsv2.a\" \"\$2/bmc.o\" \"\$2/bs.o\" \"\$2/dsv.o\" \"\$2/dsv_decoder.o\" \"\$2/dsv_encoder.o\" \"\$2/frame.o\" \"\$2/hme.o\" \"\$2/hzcc.o\" \"\$2/sbt.o\" \"\$2/util.o\"
")

ExternalProject_Add(dsv2
    GIT_REPOSITORY https://github.com/LMP88959/Digital-Subband-Video-2.git
    GIT_TAG a0148401f93f8d1cdfa10bc1b28c1d00c89a7711
    SOURCE_DIR ${SOURCE_LOCATION}
    GIT_CLONE_FLAGS "--filter=tree:0"
    PATCH_COMMAND ${EXEC} git apply ${CMAKE_CURRENT_SOURCE_DIR}/dsv2-0001-disable-asserts.patch
    UPDATE_COMMAND ""
    CONFIGURE_COMMAND ""
    BUILD_COMMAND ${EXEC} bash ${DSV2_BUILD_SCRIPT} <SOURCE_DIR> <BINARY_DIR>
    INSTALL_COMMAND ${EXEC} ${CMAKE_COMMAND} -E make_directory ${MINGW_INSTALL_PREFIX}/include/dsv2
    COMMAND ${EXEC} ${CMAKE_COMMAND} -E make_directory ${MINGW_INSTALL_PREFIX}/lib/pkgconfig
    COMMAND ${EXEC} ${CMAKE_COMMAND} -E copy <BINARY_DIR>/libdsv2.a ${MINGW_INSTALL_PREFIX}/lib/
    COMMAND ${EXEC} ${CMAKE_COMMAND} -E copy <SOURCE_DIR>/src/dsv.h ${MINGW_INSTALL_PREFIX}/include/dsv2/
    COMMAND ${EXEC} ${CMAKE_COMMAND} -E copy <SOURCE_DIR>/src/dsv_decoder.h ${MINGW_INSTALL_PREFIX}/include/dsv2/
    COMMAND ${EXEC} ${CMAKE_COMMAND} -E copy ${CMAKE_CURRENT_BINARY_DIR}/dsv2.pc ${MINGW_INSTALL_PREFIX}/lib/pkgconfig/
    LOG_DOWNLOAD 1 LOG_UPDATE 1 LOG_CONFIGURE 1 LOG_BUILD 1 LOG_INSTALL 1
)

force_rebuild_git(dsv2)
cleanup(dsv2 install)
