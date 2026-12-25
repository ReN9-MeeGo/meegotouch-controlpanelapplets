// The SDK header is older than PR1.3; the two names are in libdisplayapplet.so.
#include_next <mce/dbus-names.h>
#ifndef MCE_COLOR_PROFILE_CHANGE_REQ
#define MCE_COLOR_PROFILE_CHANGE_REQ "req_color_profile_change"
#define MCE_COLOR_PROFILE_IDS_GET "get_color_profile_ids"
#endif
