#include <jni.h>
#include <android/log.h>

#define LOG_TAG "GlimpyLoader"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, __VA_ARGS__)

extern "C" {

    // This function is called from Java/Kotlin when the app starts up
    JNIEXPORT jboolean JNICALL
    Java_com_glimpy_loader_ModLoader_nativeInit(JNIEnv *env, jobject thiz, jstring apk_path) {
        const char *nativeString = env->GetStringUTFChars(apk_path, 0);
        
        LOGI("Glimpy successfully injected into Android runtime!");
        LOGI("Target APK Path: %s", nativeString);

        // Release string memory
        env->ReleaseStringUTFChars(apk_path, nativeString);

        // Perform initialization routines here (hooking libcocos2d.so, etc.)
        
        return JNI_TRUE;
    }

    JNIEXPORT void JNICALL
    Java_com_glimpy_loader_ModLoader_nativeLoadMods(JNIEnv *env, jobject thiz) {
        LOGI("Loading user mods on Android...");
    }

}
