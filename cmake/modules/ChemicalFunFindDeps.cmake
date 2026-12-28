# Find pybind11 library (if needed)
if(CHEMICALFUN_BUILD_PYTHON)
    find_package (Python3 COMPONENTS Interpreter Development)
    find_package(pybind11 REQUIRED)
    if(NOT pybind11_FOUND)
        message(WARNING "Could not find pybind11 - the Python module `thermofun` will not be built.")
        set(CHEMICALFUN_BUILD_PYTHON OFF)
    else()
        message(STATUS "Found pybind11 v${pybind11_VERSION}: ${pybind11_INCLUDE_DIRS}")
    endif()
endif()

if(USE_SPDLOG_PRECOMPILED)
   if(NOT TARGET spdlog::spdlog)
       find_package(spdlog CONFIG REQUIRED)
   endif()
   message(STATUS "Found spdlog v${spdlog_VERSION}")
endif()

find_package(Eigen3 REQUIRED NO_MODULE)
if(Eigen3_VERSION VERSION_LESS 3.4)
  message(FATAL_ERROR "Eigen 3.4 or newer is required (found ${Eigen3_VERSION})")
endif()
message(STATUS "Found Eigen3 v${Eigen3_VERSION}")



