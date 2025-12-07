if(NOT EXISTS "@CMAKE_BINARY_DIR@/install_manifest.txt")
    message(FATAL_ERROR "install_manifest.txt not found.")
endif()

file(READ "@CMAKE_BINARY_DIR@/install_manifest.txt" files)
string(REPLACE "\n" ";" files "${files}")

foreach(f ${files})
    message(STATUS "Removing ${f}")
    execute_process(COMMAND ${CMAKE_COMMAND} -E rm -f "${f}")
endforeach()

