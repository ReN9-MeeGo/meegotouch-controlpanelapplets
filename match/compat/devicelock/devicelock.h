// PR1.3's devicelock has one more lock state than the SDK header;
// its value (9) is what libresetapplet.so passes to setState.
#define Undefined PasswordPromptIfEnabled, Undefined
#include_next <devicelock/devicelock.h>
#undef Undefined
