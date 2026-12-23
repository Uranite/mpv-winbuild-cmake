configure_file(${CMAKE_CURRENT_SOURCE_DIR}/dsv2.pc.in ${CMAKE_CURRENT_BINARY_DIR}/dsv2.pc @ONLY)

ExternalProject_Add(dsv2
    GIT_REPOSITORY https://github.com/LMP88959/Digital-Subband-Video-2.git
    GIT_TAG a0148401f93f8d1cdfa10bc1b28c1d00c89a7711
    SOURCE_DIR ${SOURCE_LOCATION}
    GIT_CLONE_FLAGS "--filter=tree:0"
    PATCH_COMMAND ${EXEC} git apply ${CMAKE_CURRENT_SOURCE_DIR}/dsv2-0001-disable-asserts.patch
    UPDATE_COMMAND ""
    CONFIGURE_COMMAND ""
    BUILD_COMMAND ${EXEC} bash -c "mkdir -p <BINARY_DIR> && cd <SOURCE_DIR> && for f in bmc bs dsv dsv_decoder dsv_encoder frame hme hzcc sbt util; do ${TARGET_ARCH}-gcc -O3 -DDSV_MEMORY_STATS=0 -c src/\$f.c -o <BINARY_DIR>/\$f.o || exit 1; done && ${TARGET_ARCH}-ar rcs <BINARY_DIR>/libdsv2.a <BINARY_DIR>/bmc.o <BINARY_DIR>/bs.o <BINARY_DIR>/dsv.o <BINARY_DIR>/dsv_decoder.o <BINARY_DIR>/dsv_encoder.o <BINARY_DIR>/frame.o <BINARY_DIR>/hme.o <BINARY_DIR>/hzcc.o <BINARY_DIR>/sbt.o <BINARY_DIR>/util.o"
    INSTALL_COMMAND ${EXEC} bash -c "mkdir -p ${MINGW_INSTALL_PREFIX}/include/dsv2 ${MINGW_INSTALL_PREFIX}/lib/pkgconfig && cp <BINARY_DIR>/libdsv2.a ${MINGW_INSTALL_PREFIX}/lib/ && cp <SOURCE_DIR>/src/dsv.h <SOURCE_DIR>/src/dsv_decoder.h ${MINGW_INSTALL_PREFIX}/include/dsv2/ && cp ${CMAKE_CURRENT_BINARY_DIR}/dsv2.pc ${MINGW_INSTALL_PREFIX}/lib/pkgconfig/"
    LOG_DOWNLOAD 1 LOG_UPDATE 1 LOG_CONFIGURE 1 LOG_BUILD 1 LOG_INSTALL 1
)

force_rebuild_git(dsv2)
cleanup(dsv2 install)
