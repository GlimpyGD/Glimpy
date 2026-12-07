cmake_minimum_required(VERSION 3.20)
project(Glimpy CXX C)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Include directories
include_directories(${CMAKE_CURRENT_SOURCE_DIR}/include)

# Add source files
add_library(glimpy SHARED
    src/main.cpp
    src/loader/hooks.cpp
)

if(ANDROID)
    message(STATUS "Configuring Glimpy for Android / JNI...")
    # Add Android-specific flags and libraries here
elseif(APPLE)
    message(STATUS "Configuring Glimpy for macOS/iOS (Objective-C++)...")
    enable_language(OBJCXX)
    target_sources(glimpy PRIVATE src/platform/macos_loader.mm)
endif()
