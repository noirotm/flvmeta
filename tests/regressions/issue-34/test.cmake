# https://github.com/noirotm/flvmeta/issues/34
include("${CMAKE_CURRENT_LIST_DIR}/../support/cli.cmake")

set(TEST_CONTEXT "issue-34 / generate valid audio file")
generate_fixture(input)
set(TEST_CONTEXT "issue-34 / regular file / YAML tag offset")
assert_flvmeta_exit_code(0 file_output -F -yq "${input}")
assert_contains("${file_output}" "type: audio")
assert_contains("${file_output}" "offset: 13")

if(UNIX AND EXISTS "/dev/stdin")
  find_program(CAT_EXECUTABLE cat)
  if(NOT CAT_EXECUTABLE)
    message(FATAL_ERROR "issue-34: cat is required for the pipe regression")
  endif()

  set(TEST_CONTEXT "issue-34 / pipe / unavailable YAML tag offset")
  # Use a pipe so ftell fails. CMake's INPUT_FILE would give a seekable input.
  execute_process(COMMAND "${CAT_EXECUTABLE}" "${input}"
    COMMAND "${FLVMETA}" -F -yq /dev/stdin
    RESULT_VARIABLE result OUTPUT_VARIABLE output ERROR_VARIABLE error TIMEOUT 10)
  assert_equal("${result}" "7")
  assert_contains("${error}" "invalid FLV tag")
  assert_not_contains("${output}" "offset:")
endif()

remove_fixtures("${input}")
