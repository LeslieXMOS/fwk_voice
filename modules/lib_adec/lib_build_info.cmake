set(LIB_NAME lib_adec)
set(LIB_VERSION 3.3.0)
set(LIB_INCLUDES api)
set(LIB_DEPENDENT_MODULES   "lib_xcore_math"
                            "lib_aec")
set(LIB_COMPILER_FLAGS -Os)

XMOS_REGISTER_MODULE()
