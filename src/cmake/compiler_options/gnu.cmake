# Set Intel compiler specific flags:
enable_language (Fortran)
set(src_root_dir ${CMAKE_SOURCE_DIR}/..)

if (WIN32)
    message(FATAL_ERROR "GNU compilers are not supported on Windows. CMake will exit.")
endif(WIN32)

if (UNIX)
    # Set optional flags:
    message(STATUS "Setting Fortran compiler flags in Unix")

    set(CMAKE_CXX_FLAGS_RELEASE      "-O2 -fPIC -fopenmp")
    set(CMAKE_C_FLAGS_RELEASE        "-O2 -fPIC -fopenmp")
    # -cpp: Intel preprocesses all Fortran sources by default on Linux; mirror that
    # for GNU so that lower-case .f/.f90 files containing #if/#ifdef are handled.
    # -D__linux__: gfortran's integrated preprocessor (unlike Intel fpp / the C
    # preprocessor) does NOT predefine __linux__, so Fortran "#if defined(__linux__)"
    # guards (e.g. FILESEP in system_utils.F90) would wrongly take the Windows branch.
    set(CMAKE_Fortran_FLAGS          "-O2 -g -fPIC -fopenmp -cpp -D__linux__ -ffixed-line-length-132 -ffree-line-length-512 -fallow-argument-mismatch -fbacktrace")
    set(CMAKE_CXX_FLAGS_DEBUG        "-g -O0 -fPIC -fopenmp")
    set(CMAKE_C_FLAGS_DEBUG          "-g -O0 -fPIC -fopenmp")

    set(cpp_compiler_flags           "-std=c++17")
    set(dialect                      "-std=f2008")
    set(bounds                       "-fbounds-check")

    set(file_preprocessor_flag       "-cpp")
    set(traceback_flag               "-fbacktrace")

    set(CMAKE_POSITION_INDEPENDENT_CODE ON)
endif(UNIX)

set(waq_default_flags ${file_preprocessor_flag} ${traceback_flag})

# Ensure backtrace works at link time
set(CMAKE_EXE_LINKER_FLAGS "-fbacktrace ${CMAKE_EXE_LINKER_FLAGS}")
set(CMAKE_SHARED_LINKER_FLAGS "-fbacktrace ${CMAKE_SHARED_LINKER_FLAGS}")
