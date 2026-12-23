%include "asmonly.inc"
%include "components/navlink.inc"
%include "components/project.inc"
%include "components/codeline.inc"
%include "components/tilemap.inc"
%include "components/post.inc"
%include "components/cachedasset.inc"
%include "pages/sitepage.inc"
%include "models/user.inc"
%include "models/session.inc"
%include "models/message.inc"
%include "auth/auth.inc"

extern Blog.register
extern AccountMenu.render
extern Stylesheet.link
extern stylesheet
extern favicon, large_icon, touch_icon
extern home_page
extern projects_page
extern blog_page
extern contact_page
extern contact_submit
extern admin_page
extern login_page
extern login_failed_page
extern account_page
extern missing_page
