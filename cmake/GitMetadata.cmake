include_guard(GLOBAL)

# Set OUTPUT_VAR to an empty string when Git metadata is unavailable. Callers choose
# whether that is an error or whether to provide a project-specific fallback.
function(cmakesupport_get_git_short_hash output_var)
    cmake_parse_arguments(PARSE_ARGV 1 GIT "" "WORKING_DIRECTORY;LENGTH" "")
    if(GIT_UNPARSED_ARGUMENTS OR GIT_KEYWORDS_MISSING_VALUES)
        message(FATAL_ERROR "Invalid cmakesupport_get_git_short_hash arguments")
    endif()
    if(NOT GIT_WORKING_DIRECTORY)
        set(GIT_WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}")
    endif()
    if(NOT GIT_LENGTH)
        set(GIT_LENGTH 8)
    endif()
    if(NOT GIT_LENGTH MATCHES "^[1-9][0-9]*$")
        message(FATAL_ERROR "Git short-hash length must be a positive integer")
    endif()

    execute_process(
        COMMAND git rev-parse "--short=${GIT_LENGTH}" HEAD
        WORKING_DIRECTORY "${GIT_WORKING_DIRECTORY}"
        OUTPUT_VARIABLE _value
        OUTPUT_STRIP_TRAILING_WHITESPACE
        ERROR_QUIET
        RESULT_VARIABLE _result)
    if(_result EQUAL 0 AND _value MATCHES "^[0-9a-fA-F]+$")
        set(${output_var} "${_value}" PARENT_SCOPE)
    else()
        set(${output_var} "" PARENT_SCOPE)
    endif()
endfunction()

function(cmakesupport_get_git_revision_count output_var)
    cmake_parse_arguments(PARSE_ARGV 1 GIT "" "WORKING_DIRECTORY" "")
    if(GIT_UNPARSED_ARGUMENTS OR GIT_KEYWORDS_MISSING_VALUES)
        message(FATAL_ERROR "Invalid cmakesupport_get_git_revision_count arguments")
    endif()
    if(NOT GIT_WORKING_DIRECTORY)
        set(GIT_WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}")
    endif()

    execute_process(
        COMMAND git rev-list HEAD --count
        WORKING_DIRECTORY "${GIT_WORKING_DIRECTORY}"
        OUTPUT_VARIABLE _value
        OUTPUT_STRIP_TRAILING_WHITESPACE
        ERROR_QUIET
        RESULT_VARIABLE _result)
    if(_result EQUAL 0 AND _value MATCHES "^[0-9]+$")
        set(${output_var} "${_value}" PARENT_SCOPE)
    else()
        set(${output_var} "" PARENT_SCOPE)
    endif()
endfunction()
