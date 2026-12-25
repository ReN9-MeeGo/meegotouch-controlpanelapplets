// Part of libprofile's C interface that the applets use: the SDK has no
// header for libprofile.so.0. Names are its exported symbols.
#ifndef COMPAT_LIBPROFILE_H
#define COMPAT_LIBPROFILE_H

#ifdef __cplusplus
extern "C" {
#endif

typedef struct profileval_t
{
    char *pv_key;
    char *pv_val;
    char *pv_type;
} profileval_t;

typedef void (*profile_track_profile_fn_data)(const char *profile, void *user_data);
typedef void (*profile_track_value_fn_data)(const char *profile, const char *key,
                                            const char *val, const char *type,
                                            void *user_data);
typedef void (*profile_user_data_free_fn)(void *user_data);

char **profile_get_profiles(void);
void profile_free_profiles(char **profiles);
char *profile_get_profile(void);
int profile_set_profile(const char *profile);

profileval_t *profile_get_values(const char *profile);
void profile_free_values(profileval_t *values);
char *profile_get_type(const char *key);
char *profile_get_value(const char *profile, const char *key);
int profile_get_value_as_bool(const char *profile, const char *key);
int profile_get_value_as_int(const char *profile, const char *key);
int profile_set_value(const char *profile, const char *key, const char *val);
int profile_set_value_as_bool(const char *profile, const char *key, int val);
int profile_set_value_as_int(const char *profile, const char *key, int val);
int profile_set_value_as_double(const char *profile, const char *key, double val);
int profile_parse_bool(const char *text);
int profile_parse_int(const char *text);

void profile_track_add_profile_cb(profile_track_profile_fn_data cb, void *user_data,
                                  profile_user_data_free_fn free_cb);
void profile_track_add_active_cb(profile_track_value_fn_data cb, void *user_data,
                                 profile_user_data_free_fn free_cb);
int profile_track_remove_active_cb(profile_track_value_fn_data cb, void *user_data);
void profile_track_add_change_cb(profile_track_value_fn_data cb, void *user_data,
                                 profile_user_data_free_fn free_cb);
int profile_track_remove_change_cb(profile_track_value_fn_data cb, void *user_data);

int profile_tracker_init(void);
void profile_tracker_quit(void);
void profile_connection_enable_autoconnect(void);

#ifdef __cplusplus
}
#endif

#endif
