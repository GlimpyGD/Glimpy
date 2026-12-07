cmake_minimum_required(VERSION 3.20)
project(Glimpy CXX C)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Include directories
include_directories(${CMAKE_CURRENT_SOURCE_DIR}/include)

# Core library sources
add_library(glimpy SHARED
    src/main.cpp
    src/loader/hooks.cpp
)

# Platform-specific source compilation
if(ANDROID)
    message(STATUS "Configuring Glimpy for Android / JNI...")
    target_sources(glimpy PRIVATE src/platform/android_jni.cpp)
elseif(APPLE)
    message(STATUS "Configuring Glimpy for macOS/iOS (Objective-C++)...")
    enable_language(OBJCXX)
    # target_sources(glimpy PRIVATE src/platform/macos_loader.mm)
endif()

# ==========================================
# All-in-One CPack Packaging Configuration
# ==========================================
set(CPACK_PACKAGE_NAME "Glimpy")
set(CPACK_PACKAGE_VENDOR "Glimpy Team")
set(CPACK_PACKAGE_VERSION "1.0.0")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "The next-generation, cross-platform mod loader for Geometry Dash")
set(CPACK_PACKAGE_CONTACT "support@glimpy.loader")

if(WIN32)
    set(CPACK_GENERATOR "NSIS")
elseif(APPLE)
    set(CPACK_GENERATOR "DragNDrop")
elseif(UNIX)
    set(CPACK_GENERATOR "DEB")
endif()

include(CPack)
