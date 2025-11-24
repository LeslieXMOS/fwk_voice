set(LIB_NAME lib_vnr)
set(LIB_VERSION 3.3.0)
set(LIB_INCLUDES 
    api/common
    api/features
    api/inference)
set(LIB_DEPENDENT_MODULES   "lib_xcore_math")
set(LIB_COMPILER_FLAGS -Os)

## Export model
set(MODEL_IN_PATH ${CMAKE_CURRENT_LIST_DIR}/python/model/model_output/trained_model.tflite)
set(MODEL_OUT_PATH ${CMAKE_CURRENT_LIST_DIR}/src/inference/model/trained_model_xcore.tflite)
set(MODEL_N_CORES 1)
set(MODEL_TH 0.50)

# add_custom_command(
#     OUTPUT ${MODEL_OUT_PATH}.cpp ${MODEL_OUT_PATH}.h ${MODEL_OUT_PATH}
#     COMMAND xcore-opt ${MODEL_IN_PATH} -tc ${MODEL_N_CORES} -o ${MODEL_OUT_PATH} --xcore-conv-err-threshold ${MODEL_TH}
#     DEPENDS ${MODEL_IN_PATH}
# )
execute_process(
    COMMAND xcore-opt ${MODEL_IN_PATH} -tc ${MODEL_N_CORES} -o ${MODEL_OUT_PATH} --xcore-conv-err-threshold ${MODEL_TH}
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}
    COMMAND_ERROR_IS_FATAL ANY
)

file(GLOB_RECURSE VNR_INFERENCE_SOURCES RELATIVE ${CMAKE_CURRENT_LIST_DIR} ${CMAKE_CURRENT_LIST_DIR}/src/*.cc ${CMAKE_CURRENT_LIST_DIR}/src/*.cpp)
set(LIB_CXX_SRCS ${VNR_INFERENCE_SOURCES})

XMOS_REGISTER_MODULE()
