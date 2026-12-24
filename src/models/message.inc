model Message, "messages"
    integer user_id
    varchar username, 64
    varchar email, 254
    longtext body
    integer created_at
endmodel

extern Message.reserve
extern Message.is_too_soon
extern Message.send
extern current_message
