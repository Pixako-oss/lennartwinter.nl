model User, "users"
    varchar discord_id, 32, "UNIQUE"
    varchar username, 64
    varchar display_name, 64
endmodel

extern User.login
extern User.is_admin
extern current_user
