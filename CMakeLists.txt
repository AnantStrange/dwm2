cmake_minimum_required(VERSION 3.16)
project(dwm LANGUAGES C)

set(VERSION "6.5")
set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(ROOT ${CMAKE_CURRENT_SOURCE_DIR})
set(SRC_DIR ${CMAKE_CURRENT_SOURCE_DIR}/src) # root/src/
set(SRC_FILES
    ${SRC_DIR}/dwm.c
    ${SRC_DIR}/util.c
    ${SRC_DIR}/drw.c
    ${SRC_DIR}/layouts/fibspiraldwindle.c
    ${SRC_DIR}/layouts/centered.c
)

# Include directories
include_directories(
    ${SRC_DIR}
    ${SRC_DIR}/layouts
)

# Add the executable
add_executable(dwm ${SRC_FILES})
target_compile_options(dwm PRIVATE
    -std=c99
    -pedantic
    -Wall
    -Wno-deprecated-declarations
    -O2
    -march=native
    -mtune=native
    -fomit-frame-pointer
    -flto
    -D_DEFAULT_SOURCE
    -D_XOPEN_SOURCE=700
    -DVERSION=\"6.5\"
)

# find X11 libraries
find_package(X11 REQUIRED)
find_package(Freetype REQUIRED)
find_package(PkgConfig REQUIRED)
pkg_check_modules(XFT REQUIRED xft)
pkg_check_modules(FONTCONFIG REQUIRED fontconfig)


target_include_directories(dwm PRIVATE
    ${X11_INCLUDE_DIR}
    ${FREETYPE_INCLUDE_DIRS}
    ${XFT_INCLUDE_DIRS}
    ${FONTCONFIG_INCLUDE_DIRS}
)

target_link_libraries(dwm PRIVATE
    ${X11_LIBRARIES}
    ${FREETYPE_LIBRARIES}
    ${XFT_LIBRARIES}
    ${FONTCONFIG_LIBRARIES}
)


# ============================================
#  Install rules (replace VERSION in manpage)
# ============================================

# Generate dwm.1 with VERSION substituted
configure_file(
    ${ROOT}/dwm.1.in
    ${CMAKE_CURRENT_BINARY_DIR}/dwm.1
    @ONLY
)

# Install binary
install(
    TARGETS dwm
    RUNTIME DESTINATION bin
)

# Install manpage
install(
    FILES ${CMAKE_CURRENT_BINARY_DIR}/dwm.1
    DESTINATION share/man/man1
)

# ============================================
#  uninstall (CMake doesn't have this built-in)
# ============================================
add_custom_target(uninstall
    COMMAND ${CMAKE_COMMAND} -P ${CMAKE_CURRENT_BINARY_DIR}/cmake_uninstall.cmake
)

# Generate uninstall script
configure_file(
    ${ROOT}/cmake_uninstall.in.cmake
    ${CMAKE_CURRENT_BINARY_DIR}/cmake_uninstall.cmake
    @ONLY
)
