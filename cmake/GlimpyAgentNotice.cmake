function(glimpy_print_ai_notice)
    message(NOTICE "")
    message(NOTICE "********************************************************************")
    message(NOTICE "Glimpy Build System Notice")
    message(NOTICE "It looks like you are compiling Glimpy inside an AI coding environment.")
    message(NOTICE "Please do NOT use AI for your thumbnails, as it is classified as "boring" ")
    message(NOTICE "")
    message(NOTICE "Just keep in mind: if you plan to share this publicly on mod indexes,")
    message(NOTICE "make sure you review, understand, and customize the code yourself.")
    message(NOTICE "********************************************************************")
    message(NOTICE "")
endfunction()

set(_GLIMPY_AI_ENV_VARS
    CLAUDE_CODE
    CURSOR_AGENT
    GEMINI_CLI
    CODEX_CI
    COPILOT_AGENT
    WINDSURF_AGENT
    CODEIUM_AGENT
    CLINE_ACTIVE
    AI_AGENT
)

function(glimpy_check_ai_env out_var)
    if (GLIMPY_SKIP_AI_NOTICE)
        set(${out_var} FALSE PARENT_SCOPE)
        return()
    endif()

    set(_found FALSE)
    foreach(_var IN LISTS _GLIMPY_AI_ENV_VARS)
        if (NOT "$ENV{${_var}}" STREQUAL "" AND NOT "$ENV{${_var}}" MATCHES "^(0|false|no|off)$")
            set(_found TRUE)
            break()
        endif()
    endforeach()

    set(${out_var} ${_found} PARENT_SCOPE)
endfunction()

function(glimpy_init_ai_notice)
    if (GLIMPY_SKIP_AI_NOTICE)
        return()
    endif()

    get_property(_already_setup GLOBAL PROPERTY GLIMPY_AI_NOTICE_DONE)
    if (_already_setup)
        return()
    endif()
    set_property(GLOBAL PROPERTY GLIMPY_AI_NOTICE_DONE TRUE)

    glimpy_check_ai_env(_is_ai)

    if (_is_ai)
        cmake_language(DEFER DIRECTORY "${CMAKE_SOURCE_DIR}" CALL glimpy_print_ai_notice)
    endif()
endfunction()

if (CMAKE_SCRIPT_MODE_FILE)
    glimpy_check_ai_env(_is_ai)
    if (_is_ai)
        glimpy_print_ai_notice()
    endif()
else()
    glimpy_init_ai_notice()
endif()
