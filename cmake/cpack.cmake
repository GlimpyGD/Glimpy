set(CPACK_PACKAGE_NAME "Glimpy")
set(CPACK_PACKAGE_VENDOR "Glimpy Team")
set(CPACK_PACKAGE_VERSION "1.0.0")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "The next-generation, cross-platform mod loader for Geometry Dash")
set(CPACK_PACKAGE_CONTACT "support@glimpy.loader") # Required for Linux DEB packaging

if(WIN32)
    set(CPACK_GENERATOR "NSIS")
elseif(APPLE)
    set(CPACK_GENERATOR "DragNDrop")
elseif(UNIX)
    set(CPACK_GENERATOR "DEB")
endif()

include(CPack)
