# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

file(MAKE_DIRECTORY
  "/home/yy/UAV/state-planner_ws/state-planner_obj6.1/build/nlopt/nlopt_src-prefix/src/nlopt_src"
  "/home/yy/UAV/state-planner_ws/state-planner_obj6.1/build/nlopt/nlopt_src-prefix/src/nlopt_src-build"
  "/home/yy/UAV/state-planner_ws/state-planner_obj6.1/build/nlopt/nlopt_src-prefix"
  "/home/yy/UAV/state-planner_ws/state-planner_obj6.1/build/nlopt/nlopt_src-prefix/tmp"
  "/home/yy/UAV/state-planner_ws/state-planner_obj6.1/build/nlopt/nlopt_src-prefix/src/nlopt_src-stamp"
  "/home/yy/UAV/state-planner_ws/state-planner_obj6.1/build/nlopt/nlopt_src-prefix/src"
  "/home/yy/UAV/state-planner_ws/state-planner_obj6.1/build/nlopt/nlopt_src-prefix/src/nlopt_src-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/home/yy/UAV/state-planner_ws/state-planner_obj6.1/build/nlopt/nlopt_src-prefix/src/nlopt_src-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/home/yy/UAV/state-planner_ws/state-planner_obj6.1/build/nlopt/nlopt_src-prefix/src/nlopt_src-stamp${cfgdir}") # cfgdir has leading slash
endif()
