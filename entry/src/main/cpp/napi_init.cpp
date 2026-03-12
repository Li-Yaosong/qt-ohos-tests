#include "napi/native_api.h"
static napi_value startQtApplication(napi_env, napi_callback_info) { return nullptr; }

static napi_value handleDestroyed(napi_env, napi_callback_info) { return nullptr; }

static napi_value attachAbilityStage(napi_env, napi_callback_info) { return nullptr; }

static napi_value handleOnNewWant(napi_env, napi_callback_info) { return nullptr; }

EXTERN_C_START
static napi_value Init(napi_env env, napi_value exports)
{
    napi_property_descriptor desc[] = {
        { "startQtApplication", nullptr, startQtApplication, nullptr, nullptr, nullptr, napi_default, nullptr },
        { "handleDestroyed", nullptr, handleDestroyed, nullptr, nullptr, nullptr, napi_default, nullptr },
        { "attachAbilityStage", nullptr, attachAbilityStage, nullptr, nullptr, nullptr, napi_default, nullptr },
        { "handleOnNewWant", nullptr, handleOnNewWant, nullptr, nullptr, nullptr, napi_default, nullptr }
    };
    napi_define_properties(env, exports, sizeof(desc) / sizeof(desc[0]), desc);
    return exports;
}
EXTERN_C_END

static napi_module plugins_platforms_qopenharmony = {
    .nm_version = 1,
    .nm_flags = 0,
    .nm_filename = nullptr,
    .nm_register_func = Init,
    .nm_modname = "entry",
    .nm_priv = ((void*)0),
    .reserved = { 0 },
};

extern "C" __attribute__((constructor)) void RegisterEntryModule(void)
{
    napi_module_register(&plugins_platforms_qopenharmony);
}
