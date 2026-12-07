#include <iostream>
#include <string>

namespace Glimpy {
    void initializeCore() {
        std::cout << "[Glimpy] Initializing core mod architecture..." << std::endl;
        std::cout << "[Glimpy] Loading config files and checking dependencies..." << std::endl;
    }

    void loadMods() {
        std::cout << "[Glimpy] Scanning directory for loaded mods..." << std::endl;
        // Mod loading logic goes here
    }
}

// Universal entry point
extern "C" {
    #if defined(_WIN32)
    __declspec(dllexport) void GlimpyMain() {
        Glimpy::initializeCore();
        Glimpy::loadMods();
    }
    #elif defined(__APPLE__) || defined(__ANDROID__)
    __attribute__((constructor)) void GlimpyMain() {
        Glimpy::initializeCore();
        Glimpy::loadMods();
    }
    #endif
}
