model Session, "sessions"
    varchar token_hash, 64, "UNIQUE"
    integer user_id
    integer expires_at
endmodel

extern Session.start
extern Session.user
extern Session.end
