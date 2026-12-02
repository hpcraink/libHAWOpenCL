-- -*- lua -*-
--[==[
# Cluster:         bwUniCluster
# Module:          devel/hawopencl/.0.9
# Revision:        esbw11
# TargetSystem:    RHEL75
# MainLocation:    /opt/bwhpc/common/
# Status:          optional
# 2ndLevelSupport: rainer.keller@hs-esslingen.de
# License:         GPL v2
# URL:             
# SpecFile:        
# InstallDoc:      
]==]--     

local version =  ".0.9"
local base_dir = pathJoin("/opt/bwhpc/common/devel/hawopencl", version)
local bin_dir =  pathJoin(base_dir, "bin")
local lib_dir =  pathJoin(base_dir, "lib")
local inc_dir =  pathJoin(base_dir, "include")

-- Set basic environment variables:

setenv("HAWOPENCL_VERSION", version)
setenv("HAWOPENCL_HOME",    base_dir)
setenv("HAWOPENCL_BIN_DIR", bin_dir)
setenv("HAWOPENCL_LIB_DIR", lib_dir)
setenv("HAWOPENCL_INC_DIR", inc_dir)
append_path("CMAKE_MODULE_PATH", pathJoin(base_dir, "share/cmake/Modules/"))

-- Setup of PATH environment:

prepend_path("PATH", bin_dir)
prepend_path("LD_LIBRARY_PATH", lib_dir)

whatis("libHAWOpenCL "..version.." is a small library to abstract away hassles of OpenCL Platforms, Devices and Kernel loading")

help([[
Documentation:
Please read module help and references therein for additional infos.

Extensive documentation and tutorials can be found in the lecture
AIM elective course High Performance Computing at HS-Esslingen.

----------

In case of problems, please contact rainer.keller@hs-esslingen.de.
]])
