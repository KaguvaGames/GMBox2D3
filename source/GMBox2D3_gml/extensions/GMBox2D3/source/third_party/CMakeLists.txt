cmake_minimum_required(VERSION 3.18)

# =============================================================================
# third_party: Box2D 3.2.0 (MIT, Erin Catto), vendored in box2d/ (include/, src/, LICENSE; commit in VERSION.txt).
#
#  - To update: copy include/ and src/ of a new release over it, update VERSION.txt, and check src/native/gmb2_internal.c
#    (it uses Box2D's private headers) and gmb2_character.cpp (a 3.2.0 bug it works around).
#  - Built as an OBJECT library whose objects go straight into our library (EXT_MAIN_TARGET): static libraries (iOS) do
#    not absorb the static libraries they link.
#  - The floating point options matter: Box2D gives the same results on every platform only without fused multiply-add.
# =============================================================================

enable_language(C)
add_library(ext_third_party INTERFACE)

set(B2_ROOT "${CMAKE_CURRENT_LIST_DIR}/box2d")
if(NOT EXISTS "${B2_ROOT}/include/box2d/box2d.h")
  message(FATAL_ERROR "[third_party] Box2D sources not found. Searched: ${B2_ROOT}/include/box2d/box2d.h")
endif()
file(GLOB B2_SOURCES CONFIGURE_DEPENDS "${B2_ROOT}/src/*.c")

add_library(tp_box2d OBJECT ${B2_SOURCES} "${CMAKE_CURRENT_LIST_DIR}/../src/native/gmb2_internal.c")
set_target_properties(tp_box2d PROPERTIES POSITION_INDEPENDENT_CODE ON C_VISIBILITY_PRESET hidden
                                          C_STANDARD 17 C_STANDARD_REQUIRED ON C_EXTENSIONS ON)
target_include_directories(tp_box2d PUBLIC "${B2_ROOT}/include" PRIVATE "${B2_ROOT}/src" "${CMAKE_CURRENT_LIST_DIR}/../src/native")

if(MSVC)
  target_compile_definitions(tp_box2d PRIVATE _CRT_SECURE_NO_WARNINGS)
  target_compile_options(tp_box2d PRIVATE /W1)
  # The AVX2 solver. Box2D checks the processor at run time and uses SSE2 on older ones
  if(CMAKE_C_COMPILER_ARCHITECTURE_ID MATCHES "^(x64|X86)$")
    set_source_files_properties("${B2_ROOT}/src/contact_solver_w8.c" PROPERTIES COMPILE_OPTIONS "/arch:AVX2")
  endif()
else()
  target_compile_options(tp_box2d PRIVATE -w -ffp-contract=off)
endif()

if(NOT EXT_MAIN_TARGET)
  set(EXT_MAIN_TARGET "${PROJECT_NAME}")
endif()
target_sources(${EXT_MAIN_TARGET} PRIVATE $<TARGET_OBJECTS:tp_box2d>)
# SYSTEM: our strict build must not see warnings from the headers
target_include_directories(ext_third_party SYSTEM INTERFACE "${B2_ROOT}/include")
if(UNIX AND NOT APPLE AND NOT ANDROID)
  target_link_libraries(ext_third_party INTERFACE m pthread)
endif()
