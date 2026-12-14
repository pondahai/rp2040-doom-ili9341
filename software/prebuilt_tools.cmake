# Optional override for prebuilt host tools (useful on Windows when pico-sdk
# cannot build pioasm/elf2uf2 from source). Pass paths via CMake cache variables:
#   -DPREBUILT_PIOASM=/path/to/pioasm.exe
#   -DPREBUILT_ELF2UF2=/path/to/elf2uf2.exe

if(DEFINED PREBUILT_PIOASM AND EXISTS "${PREBUILT_PIOASM}")
    add_executable(Pioasm IMPORTED)
    set_property(TARGET Pioasm PROPERTY IMPORTED_LOCATION "${PREBUILT_PIOASM}")
    set(Pioasm_FOUND 1 CACHE INTERNAL "")
endif()

if(DEFINED PREBUILT_ELF2UF2 AND EXISTS "${PREBUILT_ELF2UF2}")
    add_executable(ELF2UF2 IMPORTED)
    set_property(TARGET ELF2UF2 PROPERTY IMPORTED_LOCATION "${PREBUILT_ELF2UF2}")
    set(ELF2UF2_FOUND 1 CACHE INTERNAL "")
endif()