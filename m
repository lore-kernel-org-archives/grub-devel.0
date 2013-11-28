Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VluxC-0004qr-VF
	for mharc-grub-devel@gnu.org; Thu, 28 Nov 2013 01:19:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34955)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vlux8-0004lT-7W
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:19:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vlux4-0003fE-RQ
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:19:54 -0500
Received: from mail-wi0-x22d.google.com ([2a00:1450:400c:c05::22d]:44372)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vlux4-0003eq-CG
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:19:50 -0500
Received: by mail-wi0-f173.google.com with SMTP id hm4so361042wib.6
	for <grub-devel@gnu.org>; Wed, 27 Nov 2013 22:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=USIl5nNE6a5FAHTVgAq4pxQn7s3ywqiYbELi2WaL2qw=;
	b=QWrKxDnkCkxVuwKcsqnKaJ/Ph9hTpkQ3ZoKRWGHHHioG9Fw65vTZ+SYe9XGdXWvdDK
	lXrNT8Wgdn5l2SiZe34U8TzlT8n8Oka8onImp7UmACooIPBjhtLRd15JPrdQTVOWDxdO
	eOt0EOT0rUh7RIWCGLf7oDVfiOFfG9YiRhHNuZ/Lb2BN8gf/syiiQKfkE+NfKEvOMmxI
	WgMyqndM/z9qm7gEuhZIOODn4c8gWGewEwQVqtLreQqwhTZ9mQkoCtZzLQW2xdPoo7k4
	XKC/1yMyoR5yaIrjsrqzPGshvrF6FZQSqGMSDxocpugBg+R9TF4NberlpesYfTr6MpG+
	whEw==
MIME-Version: 1.0
X-Received: by 10.180.85.42 with SMTP id e10mr880216wiz.1.1385619589081; Wed,
	27 Nov 2013 22:19:49 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Wed, 27 Nov 2013 22:19:46 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Wed, 27 Nov 2013 22:19:46 -0800 (PST)
In-Reply-To: <20131128023056.GA19545@riva.ucam.org>
References: <20130911131804.GA10979@riva.ucam.org>
	<20130911133129.GB10979@riva.ucam.org>
	<CACtxs8r+hzwrBS9Oe8a7V+J83sroz3KhX7A9D_NZ30HsUP7cWA@mail.gmail.com>
	<CACtxs8pWwedHjgwRsShkAVPiYuAq=gyREq--AfUqVEsJHUJhEg@mail.gmail.com>
	<CACtxs8pzFhEAxjFG3B3ZDY2Y3V=KpsC=sbG_1RHkTTThnowmew@mail.gmail.com>
	<CACtxs8oYSbV-w=k_kLFWLZwVpPb8M3NhHcrW1OUrkTTZsM72ig@mail.gmail.com>
	<20131127234057.GA23139@riva.ucam.org>
	<20131128023056.GA19545@riva.ucam.org>
Date: Thu, 28 Nov 2013 07:19:46 +0100
Message-ID: <CAEaD8JMyTg4aGDx6me+f_KG-VupuH2toS5KdXnd0BGqitjEkiQ@mail.gmail.com>
Subject: Re: [RFC][PATCH] Allow hotkeys to interrupt hidden menu
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d0443047266b0a404ec36b389
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22d
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Nov 2013 06:19:57 -0000

--f46d0443047266b0a404ec36b389
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

On Nov 28, 2013 3:31 AM, "Colin Watson" <cjwatson@ubuntu.com> wrote:
>
> Following discussion with Vladimir on IRC, here's another attempt.  The
> preferred user-facing configuration mechanism is now simpler, although
> some unfortunate compatibility code is required to make all this work.
>
> Revamp hidden timeout handling
>
> Add a new timeout_style environment variable and a corresponding
> GRUB_TIMEOUT_STYLE configuration key for grub-mkconfig.  This
> controls hidden-timeout handling more simply than the previous
> arrangements, and pressing any hotkeys associated with menu entries
> during the hidden timeout will now boot the corresponding menu entry
> immediately.
>
> GRUB_HIDDEN_TIMEOUT=3D<non-empty> + GRUB_TIMEOUT=3D<non-zero> now
> generates a warning, and if it shows the menu it will do so as if
> the second timeout were not present.  Other combinations are
> translated into reasonable equivalents.
> ---
>  ChangeLog                |  14 ++++
>  docs/grub.texi           |  57 ++++++++++++---
>  grub-core/normal/main.c  |   2 +-
>  grub-core/normal/menu.c  | 175
+++++++++++++++++++++++++++++++++++++++++------
>  util/grub-mkconfig.in    |   1 +
>  util/grub.d/00_header.in |  35 +++++++++-
>  6 files changed, 251 insertions(+), 33 deletions(-)
>
> diff --git a/ChangeLog b/ChangeLog
> index d24f533..4cc4562 100644
> --- a/ChangeLog
> +++ b/ChangeLog
> @@ -1,3 +1,17 @@
> +2013-11-28  Colin Watson  <cjwatson@ubuntu.com>
> +
> +       Add a new timeout_style environment variable and a corresponding
> +       GRUB_TIMEOUT_STYLE configuration key for grub-mkconfig.  This
> +       controls hidden-timeout handling more simply than the previous
> +       arrangements, and pressing any hotkeys associated with menu
entries
> +       during the hidden timeout will now boot the corresponding menu
entry
> +       immediately.
> +
> +       GRUB_HIDDEN_TIMEOUT=3D<non-empty> + GRUB_TIMEOUT=3D<non-zero> now
> +       generates a warning, and if it shows the menu it will do so as if
> +       the second timeout were not present.  Other combinations are
> +       translated into reasonable equivalents.
> +
>  2013-11-27  Vladimir Serbinenko  <phcoder@gmail.com>
>
>         Eliminate variable length arrays in grub_vsnprintf_real.
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 6aee292..f494a3d 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -1298,19 +1298,46 @@ a key is pressed.  The default is @samp{5}.  Set
to @samp{0} to boot
>  immediately without displaying the menu, or to @samp{-1} to wait
>  indefinitely.
>
> +If @samp{GRUB_TIMEOUT_STYLE} is set to @samp{countdown} or @samp{hidden}=
,
> +the timeout is instead counted before the menu is displayed.
> +
> +@item GRUB_TIMEOUT_STYLE
> +If this option is unset or set to @samp{menu}, then GRUB will display th=
e
> +menu and then wait for the timeout set by @samp{GRUB_TIMEOUT} to expire
> +before booting the default entry.  Pressing a key interrupts the timeout=
.
> +
> +If this option is set to @samp{countdown} or @samp{hidden}, then, before
> +displaying the menu, GRUB will wait for the timeout set by
> +@samp{GRUB_TIMEOUT} to expire.  If @key{ESC} is pressed during that
time, it
> +will display the menu and wait for input according to
@samp{GRUB_TIMEOUT}.
> +If a hotkey associated with a menu entry is pressed, it will boot the
> +associated menu entry immediately.  If the timeout expires before either
of
> +these happens, it will display the menu.
What you describe here doesn=91t serm what code is doing. Copypaste error?
> In the @samp{countdown} case, it
> +will show a one-line indication of the remaining time.
> +
>  @item GRUB_HIDDEN_TIMEOUT
> -Wait this many seconds for @key{ESC} to be pressed before displaying the
menu.
> -If no @key{ESC} is pressed during that time, display the menu for the
number of
> -seconds specified in GRUB_TIMEOUT before booting the default entry. We
expect
> -that most people who use GRUB_HIDDEN_TIMEOUT will want to have
GRUB_TIMEOUT set
> -to @samp{0} so that the menu is not displayed at all unless @key{ESC} is
> -pressed.
> -Unset by default.
> +Wait this many seconds before displaying the menu.  If @key{ESC} is
pressed
> +during that time, display the menu and wait for input according to
> +@samp{GRUB_TIMEOUT}.  If a hotkey associated with a menu entry is
pressed,
> +boot the associated menu entry immediately.  If the timeout expires
before
> +either of these happens, display the menu for the number of seconds
> +specified in @samp{GRUB_TIMEOUT} before booting the default entry.
> +
> +If you set @samp{GRUB_HIDDEN_TIMEOUT}, you should also set
> +@samp{GRUB_TIMEOUT=3D0} so that the menu is not displayed at all unless
> +@key{ESC} is pressed.
> +
> +This option is unset by default, and is deprecated in favour of the less
> +confusing @samp{GRUB_TIMEOUT_STYLE=3Dcountdown} or
> +@samp{GRUB_TIMEOUT_STYLE=3Dhidden}.
>
>  @item GRUB_HIDDEN_TIMEOUT_QUIET
>  In conjunction with @samp{GRUB_HIDDEN_TIMEOUT}, set this to @samp{true}
to
>  suppress the verbose countdown while waiting for a key to be pressed
before
> -displaying the menu.  Unset by default.
> +displaying the menu.
> +
> +This option is unset by default, and is deprecated in favour of the less
> +confusing @samp{GRUB_TIMEOUT_STYLE=3Dcountdown}.
>
>  @item GRUB_DEFAULT_BUTTON
>  @itemx GRUB_TIMEOUT_BUTTON
> @@ -3030,6 +3057,7 @@ These variables have special meaning to GRUB.
>  * superusers::
>  * theme::
>  * timeout::
> +* timeout_style::
>  @end menu
>
>
> @@ -3462,10 +3490,23 @@ keyboard input before booting the default menu
entry.  A timeout of @samp{0}
>  means to boot the default entry immediately without displaying the menu;
a
>  timeout of @samp{-1} (or unset) means to wait indefinitely.
>
> +If @samp{timeout_style} (@pxref{timeout_style}) is set to
@samp{countdown}
> +or @samp{hidden}, the timeout is instead counted before the menu is
> +displayed.
> +
>  This variable is often set by @samp{GRUB_TIMEOUT} or
>  @samp{GRUB_HIDDEN_TIMEOUT} (@pxref{Simple configuration}).
>
>
> +@node timeout_style
> +@subsection timeout_style
> +
> +This variable may be set to @samp{menu}, @samp{countdown}, or
@samp{hidden}
> +to control the way in which the timeout (@pxref{timeout}) interacts with
> +displaying the menu.  See the documentation of @samp{GRUB_TIMEOUT_STYLE}
> +(@pxref{Simple configuration}) for details.
> +
> +
>  @node Environment block
>  @section The GRUB environment block
>
> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> index ad36273..778de61 100644
> --- a/grub-core/normal/main.c
> +++ b/grub-core/normal/main.c
> @@ -523,7 +523,7 @@ static const char *features[] =3D {
>    "feature_chainloader_bpb", "feature_ntldr",
"feature_platform_search_hint",
>    "feature_default_font_path", "feature_all_video_module",
>    "feature_menuentry_id", "feature_menuentry_options",
"feature_200_final",
> -  "feature_nativedisk_cmd"
> +  "feature_nativedisk_cmd", "feature_timeout_style"
>  };
>
>  GRUB_MOD_INIT(normal)
> diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c
> index 9b88290..fa85c35 100644
> --- a/grub-core/normal/menu.c
> +++ b/grub-core/normal/menu.c
> @@ -40,6 +40,22 @@
>  grub_err_t (*grub_gfxmenu_try_hook) (int entry, grub_menu_t menu,
>                                      int nested) =3D NULL;
>
> +enum timeout_style {
> +  TIMEOUT_STYLE_MENU,
> +  TIMEOUT_STYLE_COUNTDOWN,
> +  TIMEOUT_STYLE_HIDDEN
> +};
> +
> +struct timeout_style_name {
> +  const char *name;
> +  enum timeout_style style;
> +} timeout_style_names[] =3D {
> +  {"menu", TIMEOUT_STYLE_MENU},
> +  {"countdown", TIMEOUT_STYLE_COUNTDOWN},
> +  {"hidden", TIMEOUT_STYLE_HIDDEN},
> +  {NULL, 0}
> +};
> +
>  /* Wait until the user pushes any key so that the user
>     can see what happened.  */
>  void
> @@ -70,6 +86,38 @@ grub_menu_get_entry (grub_menu_t menu, int no)
>    return e;
>  }
>
> +/* Get the index of a menu entry associated with a given hotkey, or -1.
 */
> +static int
> +get_entry_index_by_hotkey (grub_menu_t menu, int hotkey)
> +{
> +  grub_menu_entry_t entry;
> +  int i;
> +
> +  for (i =3D 0, entry =3D menu->entry_list; i < menu->size;
> +       i++, entry =3D entry->next)
> +    if (entry->hotkey =3D=3D hotkey)
> +      return i;
> +
> +  return -1;
> +}
> +
> +/* Return the timeout style.  If the variable "timeout_style" is not set
or
> +   invalid, default to TIMEOUT_STYLE_MENU.  */
> +static enum timeout_style
> +get_timeout_style (void)
> +{
> +  const char *val;
> +  struct timeout_style_name *style_name;
> +
> +  val =3D grub_env_get ("timeout_style");
> +  if (val)
> +    for (style_name =3D timeout_style_names; style_name->name;
style_name++)
> +      if (grub_strcmp (style_name->name, val) =3D=3D 0)
> +       return style_name->style;
> +
> +  return TIMEOUT_STYLE_MENU;
> +}
> +
>  /* Return the current timeout. If the variable "timeout" is not set or
>     invalid, return -1.  */
>  int
> @@ -488,6 +536,33 @@ get_entry_number (grub_menu_t menu, const char *name=
)
>    return entry;
>  }
>
> +/* Check whether a second has elapsed since the last tick.  If so, adjus=
t
> +   the timer and return 1; otherwise, return 0.  */
> +static int
> +has_second_elapsed (grub_uint64_t *saved_time)
> +{
> +  grub_uint64_t current_time;
> +
> +  current_time =3D grub_get_time_ms ();
> +  if (current_time - *saved_time >=3D 1000)
> +    {
> +      *saved_time =3D current_time;
> +      return 1;
> +    }
> +  else
> +    return 0;
> +}
> +
> +static void
> +print_countdown (struct grub_term_coordinate *pos, int n)
> +{
> +  grub_term_restore_pos (pos);
> +  /* NOTE: Do not remove the trailing space characters.
> +     They are required to clear the line.  */
> +  grub_printf ("%d    ", n);
> +  grub_refresh ();
> +}
> +
>  #define GRUB_MENU_PAGE_SIZE 10
>
>  /* Show the menu and handle menu entry selection.  Returns the menu entr=
y
> @@ -502,6 +577,7 @@ run_menu (grub_menu_t menu, int nested, int
*auto_boot)
>    grub_uint64_t saved_time;
>    int default_entry, current_entry;
>    int timeout;
> +  enum timeout_style timeout_style;
>
>    default_entry =3D get_entry_number (menu, "default");
>
> @@ -510,8 +586,71 @@ run_menu (grub_menu_t menu, int nested, int
*auto_boot)
>    if (default_entry < 0 || default_entry >=3D menu->size)
>      default_entry =3D 0;
>
> +  timeout =3D grub_menu_get_timeout ();
> +  if (timeout < 0)
> +    /* If there is no timeout, the "countdown" and "hidden" styles
result in
> +       the system doing nothing and providing no or very little
indication
> +       why.  Technically this is what the user asked for, but it's not
very
> +       useful and likely to be a source of confusion, so we disallow
this.  */
> +    grub_env_unset ("timeout_style");
> +
> +  timeout_style =3D get_timeout_style ();
> +
> +  if (timeout_style =3D=3D TIMEOUT_STYLE_COUNTDOWN
> +      || timeout_style =3D=3D TIMEOUT_STYLE_HIDDEN)
> +    {
> +      static struct grub_term_coordinate *pos;
> +      int entry =3D -1;
> +
> +      if (timeout_style =3D=3D TIMEOUT_STYLE_COUNTDOWN && timeout)
> +       {
> +         pos =3D grub_term_save_pos ();
> +         print_countdown (pos, timeout);
> +       }
> +
> +      /* Enter interruptible sleep until Escape or a menu hotkey is
pressed,
> +         or the timeout expires.  */
> +      saved_time =3D grub_get_time_ms ();
> +      while (1)
> +       {
> +         int key;
> +
> +         key =3D grub_getkey_noblock ();
> +         if (key !=3D GRUB_TERM_NO_KEY)
> +           {
> +             entry =3D get_entry_index_by_hotkey (menu, key);
> +             if (entry >=3D 0)
> +               break;
> +           }
> +         if (key =3D=3D GRUB_TERM_ESC)
> +           {
> +             timeout =3D -1;
> +             break;
> +           }
> +
> +         if (timeout > 0 && has_second_elapsed (&saved_time))
> +           {
> +             timeout--;
> +             if (timeout_style =3D=3D TIMEOUT_STYLE_COUNTDOWN)
> +               print_countdown (pos, timeout);
> +           }
> +
> +         if (timeout =3D=3D 0)
> +           /* We will fall through to auto-booting the default entry.  *=
/
> +           break;
> +       }
> +
> +      grub_env_unset ("timeout");
> +      grub_env_unset ("timeout_style");
> +      if (entry >=3D 0)
> +       {
> +         *auto_boot =3D 0;
> +         return entry;
> +       }
> +    }
> +
>    /* If timeout is 0, drawing is pointless (and ugly).  */
> -  if (grub_menu_get_timeout () =3D=3D 0)
> +  if (timeout =3D=3D 0)
>      {
>        *auto_boot =3D 1;
>        return default_entry;
> @@ -540,18 +679,11 @@ run_menu (grub_menu_t menu, int nested, int
*auto_boot)
>        if (grub_normal_exit_level)
>         return -1;
>
> -      if (timeout > 0)
> +      if (timeout > 0 && has_second_elapsed (&saved_time))
>         {
> -         grub_uint64_t current_time;
> -
> -         current_time =3D grub_get_time_ms ();
> -         if (current_time - saved_time >=3D 1000)
> -           {
> -             timeout--;
> -             grub_menu_set_timeout (timeout);
> -             saved_time =3D current_time;
> -             menu_print_timeout (timeout);
> -           }
> +         timeout--;
> +         grub_menu_set_timeout (timeout);
> +         menu_print_timeout (timeout);
>         }
>
>        if (timeout =3D=3D 0)
> @@ -653,16 +785,15 @@ run_menu (grub_menu_t menu, int nested, int
*auto_boot)
>
>             default:
>               {
> -               grub_menu_entry_t entry;
> -               int i;
> -               for (i =3D 0, entry =3D menu->entry_list; i < menu->size;
> -                    i++, entry =3D entry->next)
> -                 if (entry->hotkey =3D=3D c)
> -                   {
> -                     menu_fini ();
> -                     *auto_boot =3D 0;
> -                     return i;
> -                   }
> +               int entry;
> +
> +               entry =3D get_entry_index_by_hotkey (menu, c);
> +               if (entry >=3D 0)
> +                 {
> +                   menu_fini ();
> +                   *auto_boot =3D 0;
> +                   return entry;
> +                 }
>               }
>               break;
>             }
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index ba1d4ef..50f73aa 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -186,6 +186,7 @@ export GRUB_DEFAULT \
>    GRUB_HIDDEN_TIMEOUT \
>    GRUB_HIDDEN_TIMEOUT_QUIET \
>    GRUB_TIMEOUT \
> +  GRUB_TIMEOUT_STYLE \
you need button variant as well
>    GRUB_DEFAULT_BUTTON \
>    GRUB_HIDDEN_TIMEOUT_BUTTON \
>    GRUB_TIMEOUT_BUTTON \
> diff --git a/util/grub.d/00_header.in b/util/grub.d/00_header.in
> index 9838720..d5cf342 100644
> --- a/util/grub.d/00_header.in
> +++ b/util/grub.d/00_header.in
> @@ -282,14 +282,45 @@ fi
>
>  make_timeout ()
>  {
> -    if [ "x${1}" !=3D "x" ] ; then
> +    if [ "x${GRUB_TIMEOUT_STYLE}" !=3D "x" ] ; then
> +       cat << EOF
> +if [ x\$feature_timeout_style =3D xy ] ; then
> +  set timeout_style=3D${GRUB_TIMEOUT_STYLE}
> +  set timeout=3D${2}
> +EOF
> +       if [ "x${GRUB_TIMEOUT_STYLE}" !=3D "xmenu" ] ; then
> +           # Fallback hidden-timeout code in case the timeout_style
feature
> +           # is unavailable.  Note that we now ignore GRUB_HIDDEN_TIMEOU=
T
> +           # and take the hidden-timeout from GRUB_TIMEOUT instead.
> +           if [ "x${GRUB_TIMEOUT_STYLE}" =3D "xhidden" ] ; then
> +               verbose=3D
> +           else
> +               verbose=3D" --verbose"
> +           fi
> +           cat << EOF
> +elif sleep$verbose --interruptible ${2} ; then
> +  set timeout=3D0
> +EOF
> +       fi
> +       cat << EOF
> +fi
> +EOF
> +    elif [ "x${1}" !=3D "x" ] ; then
> +       if [ "x${2}" !=3D "x0" ] ; then
> +           grub_warn "$(gettext "Setting GRUB_TIMEOUT to a non-zero
value when GRUB_HIDDEN_TIMEOUT is set is no longer supported.")"
> +       fi
>         if [ "x${GRUB_HIDDEN_TIMEOUT_QUIET}" =3D "xtrue" ] ; then
>             verbose=3D
> +           style=3D"hidden"
>         else
>             verbose=3D" --verbose"
> +           style=3D"countdown"
>         fi
>         cat << EOF
> -if sleep$verbose --interruptible ${1} ; then
> +if [ x\$feature_timeout_style =3D xy ] ; then
> +  set timeout_style=3D$style
> +  set timeout=3D${1}
> +elif sleep$verbose --interruptible ${1} ; then
>    set timeout=3D${2}
Is behaviour mismatch between both versions intentional?
I see 2 ways of handling double timeout: either not supporting at all
anymore or generate old code for it. This one seems to be mix of both
>  fi
>  EOF
> --
> 1.8.4.4
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--f46d0443047266b0a404ec36b389
Content-Type: text/html; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

<p><br>
On Nov 28, 2013 3:31 AM, &quot;Colin Watson&quot; &lt;<a href=3D"mailto:cjw=
atson@ubuntu.com">cjwatson@ubuntu.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Following discussion with Vladimir on IRC, here&#39;s another attempt.=
 =A0The<br>
&gt; preferred user-facing configuration mechanism is now simpler, although=
<br>
&gt; some unfortunate compatibility code is required to make all this work.=
<br>
&gt;<br>
&gt; Revamp hidden timeout handling<br>
&gt;<br>
&gt; Add a new timeout_style environment variable and a corresponding<br>
&gt; GRUB_TIMEOUT_STYLE configuration key for grub-mkconfig. =A0This<br>
&gt; controls hidden-timeout handling more simply than the previous<br>
&gt; arrangements, and pressing any hotkeys associated with menu entries<br=
>
&gt; during the hidden timeout will now boot the corresponding menu entry<b=
r>
&gt; immediately.<br>
&gt;<br>
&gt; GRUB_HIDDEN_TIMEOUT=3D&lt;non-empty&gt; + GRUB_TIMEOUT=3D&lt;non-zero&=
gt; now<br>
&gt; generates a warning, and if it shows the menu it will do so as if<br>
&gt; the second timeout were not present. =A0Other combinations are<br>
&gt; translated into reasonable equivalents.<br>
&gt; ---<br>
&gt; =A0ChangeLog =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0| =A014 ++++<br>
&gt; =A0docs/grub.texi =A0 =A0 =A0 =A0 =A0 | =A057 ++++++++++++---<br>
&gt; =A0grub-core/normal/main.c =A0| =A0 2 +-<br>
&gt; =A0grub-core/normal/menu.c =A0| 175 ++++++++++++++++++++++++++++++++++=
+++++++------<br>
&gt; =A0util/<a href=3D"http://grub-mkconfig.in">grub-mkconfig.in</a> =A0 =
=A0| =A0 1 +<br>
&gt; =A0util/grub.d/<a href=3D"http://00_header.in">00_header.in</a> | =A03=
5 +++++++++-<br>
&gt; =A06 files changed, 251 insertions(+), 33 deletions(-)<br>
&gt;<br>
&gt; diff --git a/ChangeLog b/ChangeLog<br>
&gt; index d24f533..4cc4562 100644<br>
&gt; --- a/ChangeLog<br>
&gt; +++ b/ChangeLog<br>
&gt; @@ -1,3 +1,17 @@<br>
&gt; +2013-11-28 =A0Colin Watson =A0&lt;<a href=3D"mailto:cjwatson@ubuntu.c=
om">cjwatson@ubuntu.com</a>&gt;<br>
&gt; +<br>
&gt; + =A0 =A0 =A0 Add a new timeout_style environment variable and a corre=
sponding<br>
&gt; + =A0 =A0 =A0 GRUB_TIMEOUT_STYLE configuration key for grub-mkconfig. =
=A0This<br>
&gt; + =A0 =A0 =A0 controls hidden-timeout handling more simply than the pr=
evious<br>
&gt; + =A0 =A0 =A0 arrangements, and pressing any hotkeys associated with m=
enu entries<br>
&gt; + =A0 =A0 =A0 during the hidden timeout will now boot the correspondin=
g menu entry<br>
&gt; + =A0 =A0 =A0 immediately.<br>
&gt; +<br>
&gt; + =A0 =A0 =A0 GRUB_HIDDEN_TIMEOUT=3D&lt;non-empty&gt; + GRUB_TIMEOUT=
=3D&lt;non-zero&gt; now<br>
&gt; + =A0 =A0 =A0 generates a warning, and if it shows the menu it will do=
 so as if<br>
&gt; + =A0 =A0 =A0 the second timeout were not present. =A0Other combinatio=
ns are<br>
&gt; + =A0 =A0 =A0 translated into reasonable equivalents.<br>
&gt; +<br>
&gt; =A02013-11-27 =A0Vladimir Serbinenko =A0&lt;<a href=3D"mailto:phcoder@=
gmail.com">phcoder@gmail.com</a>&gt;<br>
&gt;<br>
&gt; =A0 =A0 =A0 =A0 Eliminate variable length arrays in grub_vsnprintf_rea=
l.<br>
&gt; diff --git a/docs/grub.texi b/docs/grub.texi<br>
&gt; index 6aee292..f494a3d 100644<br>
&gt; --- a/docs/grub.texi<br>
&gt; +++ b/docs/grub.texi<br>
&gt; @@ -1298,19 +1298,46 @@ a key is pressed. =A0The default is @samp{5}. =
=A0Set to @samp{0} to boot<br>
&gt; =A0immediately without displaying the menu, or to @samp{-1} to wait<br=
>
&gt; =A0indefinitely.<br>
&gt;<br>
&gt; +If @samp{GRUB_TIMEOUT_STYLE} is set to @samp{countdown} or @samp{hidd=
en},<br>
&gt; +the timeout is instead counted before the menu is displayed.<br>
&gt; +<br>
&gt; +@item GRUB_TIMEOUT_STYLE<br>
&gt; +If this option is unset or set to @samp{menu}, then GRUB will display=
 the<br>
&gt; +menu and then wait for the timeout set by @samp{GRUB_TIMEOUT} to expi=
re<br>
&gt; +before booting the default entry. =A0Pressing a key interrupts the ti=
meout.<br>
&gt; +<br>
&gt; +If this option is set to @samp{countdown} or @samp{hidden}, then, bef=
ore<br>
&gt; +displaying the menu, GRUB will wait for the timeout set by<br>
&gt; +@samp{GRUB_TIMEOUT} to expire. =A0If @key{ESC} is pressed during that=
 time, it<br>
&gt; +will display the menu and wait for input according to @samp{GRUB_TIME=
OUT}.<br>
&gt; +If a hotkey associated with a menu entry is pressed, it will boot the=
<br>
&gt; +associated menu entry immediately. =A0If the timeout expires before e=
ither of<br>
&gt; +these happens, it will display the menu.<br>
What you describe here doesn=91t serm what code is doing. Copypaste error?<=
br>
 &gt;=A0In the @samp{countdown} case, it<br>
&gt; +will show a one-line indication of the remaining time.<br>
&gt; +<br>
&gt; =A0@item GRUB_HIDDEN_TIMEOUT<br>
&gt; -Wait this many seconds for @key{ESC} to be pressed before displaying =
the menu.<br>
&gt; -If no @key{ESC} is pressed during that time, display the menu for the=
 number of<br>
&gt; -seconds specified in GRUB_TIMEOUT before booting the default entry. W=
e expect<br>
&gt; -that most people who use GRUB_HIDDEN_TIMEOUT will want to have GRUB_T=
IMEOUT set<br>
&gt; -to @samp{0} so that the menu is not displayed at all unless @key{ESC}=
 is<br>
&gt; -pressed.<br>
&gt; -Unset by default.<br>
&gt; +Wait this many seconds before displaying the menu. =A0If @key{ESC} is=
 pressed<br>
&gt; +during that time, display the menu and wait for input according to<br=
>
&gt; +@samp{GRUB_TIMEOUT}. =A0If a hotkey associated with a menu entry is p=
ressed,<br>
&gt; +boot the associated menu entry immediately. =A0If the timeout expires=
 before<br>
&gt; +either of these happens, display the menu for the number of seconds<b=
r>
&gt; +specified in @samp{GRUB_TIMEOUT} before booting the default entry.<br=
>
&gt; +<br>
&gt; +If you set @samp{GRUB_HIDDEN_TIMEOUT}, you should also set<br>
&gt; +@samp{GRUB_TIMEOUT=3D0} so that the menu is not displayed at all unle=
ss<br>
&gt; +@key{ESC} is pressed.<br>
&gt; +<br>
&gt; +This option is unset by default, and is deprecated in favour of the l=
ess<br>
&gt; +confusing @samp{GRUB_TIMEOUT_STYLE=3Dcountdown} or<br>
&gt; +@samp{GRUB_TIMEOUT_STYLE=3Dhidden}.<br>
&gt;<br>
&gt; =A0@item GRUB_HIDDEN_TIMEOUT_QUIET<br>
&gt; =A0In conjunction with @samp{GRUB_HIDDEN_TIMEOUT}, set this to @samp{t=
rue} to<br>
&gt; =A0suppress the verbose countdown while waiting for a key to be presse=
d before<br>
&gt; -displaying the menu. =A0Unset by default.<br>
&gt; +displaying the menu.<br>
&gt; +<br>
&gt; +This option is unset by default, and is deprecated in favour of the l=
ess<br>
&gt; +confusing @samp{GRUB_TIMEOUT_STYLE=3Dcountdown}.<br>
&gt;<br>
&gt; =A0@item GRUB_DEFAULT_BUTTON<br>
&gt; =A0@itemx GRUB_TIMEOUT_BUTTON<br>
&gt; @@ -3030,6 +3057,7 @@ These variables have special meaning to GRUB.<br=
>
&gt; =A0* superusers::<br>
&gt; =A0* theme::<br>
&gt; =A0* timeout::<br>
&gt; +* timeout_style::<br>
&gt; =A0@end menu<br>
&gt;<br>
&gt;<br>
&gt; @@ -3462,10 +3490,23 @@ keyboard input before booting the default menu=
 entry. =A0A timeout of @samp{0}<br>
&gt; =A0means to boot the default entry immediately without displaying the =
menu; a<br>
&gt; =A0timeout of @samp{-1} (or unset) means to wait indefinitely.<br>
&gt;<br>
&gt; +If @samp{timeout_style} (@pxref{timeout_style}) is set to @samp{count=
down}<br>
&gt; +or @samp{hidden}, the timeout is instead counted before the menu is<b=
r>
&gt; +displayed.<br>
&gt; +<br>
&gt; =A0This variable is often set by @samp{GRUB_TIMEOUT} or<br>
&gt; =A0@samp{GRUB_HIDDEN_TIMEOUT} (@pxref{Simple configuration}).<br>
&gt;<br>
&gt;<br>
&gt; +@node timeout_style<br>
&gt; +@subsection timeout_style<br>
&gt; +<br>
&gt; +This variable may be set to @samp{menu}, @samp{countdown}, or @samp{h=
idden}<br>
&gt; +to control the way in which the timeout (@pxref{timeout}) interacts w=
ith<br>
&gt; +displaying the menu. =A0See the documentation of @samp{GRUB_TIMEOUT_S=
TYLE}<br>
&gt; +(@pxref{Simple configuration}) for details.<br>
&gt; +<br>
&gt; +<br>
&gt; =A0@node Environment block<br>
&gt; =A0@section The GRUB environment block<br>
&gt;<br>
&gt; diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c<br>
&gt; index ad36273..778de61 100644<br>
&gt; --- a/grub-core/normal/main.c<br>
&gt; +++ b/grub-core/normal/main.c<br>
&gt; @@ -523,7 +523,7 @@ static const char *features[] =3D {<br>
&gt; =A0 =A0&quot;feature_chainloader_bpb&quot;, &quot;feature_ntldr&quot;,=
 &quot;feature_platform_search_hint&quot;,<br>
&gt; =A0 =A0&quot;feature_default_font_path&quot;, &quot;feature_all_video_=
module&quot;,<br>
&gt; =A0 =A0&quot;feature_menuentry_id&quot;, &quot;feature_menuentry_optio=
ns&quot;, &quot;feature_200_final&quot;,<br>
&gt; - =A0&quot;feature_nativedisk_cmd&quot;<br>
&gt; + =A0&quot;feature_nativedisk_cmd&quot;, &quot;feature_timeout_style&q=
uot;<br>
&gt; =A0};<br>
&gt;<br>
&gt; =A0GRUB_MOD_INIT(normal)<br>
&gt; diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c<br>
&gt; index 9b88290..fa85c35 100644<br>
&gt; --- a/grub-core/normal/menu.c<br>
&gt; +++ b/grub-core/normal/menu.c<br>
&gt; @@ -40,6 +40,22 @@<br>
&gt; =A0grub_err_t (*grub_gfxmenu_try_hook) (int entry, grub_menu_t menu,<b=
r>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0int nested) =3D NULL;<br>
&gt;<br>
&gt; +enum timeout_style {<br>
&gt; + =A0TIMEOUT_STYLE_MENU,<br>
&gt; + =A0TIMEOUT_STYLE_COUNTDOWN,<br>
&gt; + =A0TIMEOUT_STYLE_HIDDEN<br>
&gt; +};<br>
&gt; +<br>
&gt; +struct timeout_style_name {<br>
&gt; + =A0const char *name;<br>
&gt; + =A0enum timeout_style style;<br>
&gt; +} timeout_style_names[] =3D {<br>
&gt; + =A0{&quot;menu&quot;, TIMEOUT_STYLE_MENU},<br>
&gt; + =A0{&quot;countdown&quot;, TIMEOUT_STYLE_COUNTDOWN},<br>
&gt; + =A0{&quot;hidden&quot;, TIMEOUT_STYLE_HIDDEN},<br>
&gt; + =A0{NULL, 0}<br>
&gt; +};<br>
&gt; +<br>
&gt; =A0/* Wait until the user pushes any key so that the user<br>
&gt; =A0 =A0 can see what happened. =A0*/<br>
&gt; =A0void<br>
&gt; @@ -70,6 +86,38 @@ grub_menu_get_entry (grub_menu_t menu, int no)<br>
&gt; =A0 =A0return e;<br>
&gt; =A0}<br>
&gt;<br>
&gt; +/* Get the index of a menu entry associated with a given hotkey, or -=
1. =A0*/<br>
&gt; +static int<br>
&gt; +get_entry_index_by_hotkey (grub_menu_t menu, int hotkey)<br>
&gt; +{<br>
&gt; + =A0grub_menu_entry_t entry;<br>
&gt; + =A0int i;<br>
&gt; +<br>
&gt; + =A0for (i =3D 0, entry =3D menu-&gt;entry_list; i &lt; menu-&gt;size=
;<br>
&gt; + =A0 =A0 =A0 i++, entry =3D entry-&gt;next)<br>
&gt; + =A0 =A0if (entry-&gt;hotkey =3D=3D hotkey)<br>
&gt; + =A0 =A0 =A0return i;<br>
&gt; +<br>
&gt; + =A0return -1;<br>
&gt; +}<br>
&gt; +<br>
&gt; +/* Return the timeout style. =A0If the variable &quot;timeout_style&q=
uot; is not set or<br>
&gt; + =A0 invalid, default to TIMEOUT_STYLE_MENU. =A0*/<br>
&gt; +static enum timeout_style<br>
&gt; +get_timeout_style (void)<br>
&gt; +{<br>
&gt; + =A0const char *val;<br>
&gt; + =A0struct timeout_style_name *style_name;<br>
&gt; +<br>
&gt; + =A0val =3D grub_env_get (&quot;timeout_style&quot;);<br>
&gt; + =A0if (val)<br>
&gt; + =A0 =A0for (style_name =3D timeout_style_names; style_name-&gt;name;=
 style_name++)<br>
&gt; + =A0 =A0 =A0if (grub_strcmp (style_name-&gt;name, val) =3D=3D 0)<br>
&gt; + =A0 =A0 =A0 return style_name-&gt;style;<br>
&gt; +<br>
&gt; + =A0return TIMEOUT_STYLE_MENU;<br>
&gt; +}<br>
&gt; +<br>
&gt; =A0/* Return the current timeout. If the variable &quot;timeout&quot; =
is not set or<br>
&gt; =A0 =A0 invalid, return -1. =A0*/<br>
&gt; =A0int<br>
&gt; @@ -488,6 +536,33 @@ get_entry_number (grub_menu_t menu, const char *n=
ame)<br>
&gt; =A0 =A0return entry;<br>
&gt; =A0}<br>
&gt;<br>
&gt; +/* Check whether a second has elapsed since the last tick. =A0If so, =
adjust<br>
&gt; + =A0 the timer and return 1; otherwise, return 0. =A0*/<br>
&gt; +static int<br>
&gt; +has_second_elapsed (grub_uint64_t *saved_time)<br>
&gt; +{<br>
&gt; + =A0grub_uint64_t current_time;<br>
&gt; +<br>
&gt; + =A0current_time =3D grub_get_time_ms ();<br>
&gt; + =A0if (current_time - *saved_time &gt;=3D 1000)<br>
&gt; + =A0 =A0{<br>
&gt; + =A0 =A0 =A0*saved_time =3D current_time;<br>
&gt; + =A0 =A0 =A0return 1;<br>
&gt; + =A0 =A0}<br>
&gt; + =A0else<br>
&gt; + =A0 =A0return 0;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void<br>
&gt; +print_countdown (struct grub_term_coordinate *pos, int n)<br>
&gt; +{<br>
&gt; + =A0grub_term_restore_pos (pos);<br>
&gt; + =A0/* NOTE: Do not remove the trailing space characters.<br>
&gt; + =A0 =A0 They are required to clear the line. =A0*/<br>
&gt; + =A0grub_printf (&quot;%d =A0 =A0&quot;, n);<br>
&gt; + =A0grub_refresh ();<br>
&gt; +}<br>
&gt; +<br>
&gt; =A0#define GRUB_MENU_PAGE_SIZE 10<br>
&gt;<br>
&gt; =A0/* Show the menu and handle menu entry selection. =A0Returns the me=
nu entry<br>
&gt; @@ -502,6 +577,7 @@ run_menu (grub_menu_t menu, int nested, int *auto_=
boot)<br>
&gt; =A0 =A0grub_uint64_t saved_time;<br>
&gt; =A0 =A0int default_entry, current_entry;<br>
&gt; =A0 =A0int timeout;<br>
&gt; + =A0enum timeout_style timeout_style;<br>
&gt;<br>
&gt; =A0 =A0default_entry =3D get_entry_number (menu, &quot;default&quot;);=
<br>
&gt;<br>
&gt; @@ -510,8 +586,71 @@ run_menu (grub_menu_t menu, int nested, int *auto=
_boot)<br>
&gt; =A0 =A0if (default_entry &lt; 0 || default_entry &gt;=3D menu-&gt;size=
)<br>
&gt; =A0 =A0 =A0default_entry =3D 0;<br>
&gt;<br>
&gt; + =A0timeout =3D grub_menu_get_timeout ();<br>
&gt; + =A0if (timeout &lt; 0)<br>
&gt; + =A0 =A0/* If there is no timeout, the &quot;countdown&quot; and &quo=
t;hidden&quot; styles result in<br>
&gt; + =A0 =A0 =A0 the system doing nothing and providing no or very little=
 indication<br>
&gt; + =A0 =A0 =A0 why. =A0Technically this is what the user asked for, but=
 it&#39;s not very<br>
&gt; + =A0 =A0 =A0 useful and likely to be a source of confusion, so we dis=
allow this. =A0*/<br>
&gt; + =A0 =A0grub_env_unset (&quot;timeout_style&quot;);<br>
&gt; +<br>
&gt; + =A0timeout_style =3D get_timeout_style ();<br>
&gt; +<br>
&gt; + =A0if (timeout_style =3D=3D TIMEOUT_STYLE_COUNTDOWN<br>
&gt; + =A0 =A0 =A0|| timeout_style =3D=3D TIMEOUT_STYLE_HIDDEN)<br>
&gt; + =A0 =A0{<br>
&gt; + =A0 =A0 =A0static struct grub_term_coordinate *pos;<br>
&gt; + =A0 =A0 =A0int entry =3D -1;<br>
&gt; +<br>
&gt; + =A0 =A0 =A0if (timeout_style =3D=3D TIMEOUT_STYLE_COUNTDOWN &amp;&am=
p; timeout)<br>
&gt; + =A0 =A0 =A0 {<br>
&gt; + =A0 =A0 =A0 =A0 pos =3D grub_term_save_pos ();<br>
&gt; + =A0 =A0 =A0 =A0 print_countdown (pos, timeout);<br>
&gt; + =A0 =A0 =A0 }<br>
&gt; +<br>
&gt; + =A0 =A0 =A0/* Enter interruptible sleep until Escape or a menu hotke=
y is pressed,<br>
&gt; + =A0 =A0 =A0 =A0 or the timeout expires. =A0*/<br>
&gt; + =A0 =A0 =A0saved_time =3D grub_get_time_ms ();<br>
&gt; + =A0 =A0 =A0while (1)<br>
&gt; + =A0 =A0 =A0 {<br>
&gt; + =A0 =A0 =A0 =A0 int key;<br>
&gt; +<br>
&gt; + =A0 =A0 =A0 =A0 key =3D grub_getkey_noblock ();<br>
&gt; + =A0 =A0 =A0 =A0 if (key !=3D GRUB_TERM_NO_KEY)<br>
&gt; + =A0 =A0 =A0 =A0 =A0 {<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 entry =3D get_entry_index_by_hotkey (menu, k=
ey);<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 if (entry &gt;=3D 0)<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;<br>
&gt; + =A0 =A0 =A0 =A0 =A0 }<br>
&gt; + =A0 =A0 =A0 =A0 if (key =3D=3D GRUB_TERM_ESC)<br>
&gt; + =A0 =A0 =A0 =A0 =A0 {<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 timeout =3D -1;<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 break;<br>
&gt; + =A0 =A0 =A0 =A0 =A0 }<br>
&gt; +<br>
&gt; + =A0 =A0 =A0 =A0 if (timeout &gt; 0 &amp;&amp; has_second_elapsed (&a=
mp;saved_time))<br>
&gt; + =A0 =A0 =A0 =A0 =A0 {<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 timeout--;<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 if (timeout_style =3D=3D TIMEOUT_STYLE_COUNT=
DOWN)<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 print_countdown (pos, timeout);<br>
&gt; + =A0 =A0 =A0 =A0 =A0 }<br>
&gt; +<br>
&gt; + =A0 =A0 =A0 =A0 if (timeout =3D=3D 0)<br>
&gt; + =A0 =A0 =A0 =A0 =A0 /* We will fall through to auto-booting the defa=
ult entry. =A0*/<br>
&gt; + =A0 =A0 =A0 =A0 =A0 break;<br>
&gt; + =A0 =A0 =A0 }<br>
&gt; +<br>
&gt; + =A0 =A0 =A0grub_env_unset (&quot;timeout&quot;);<br>
&gt; + =A0 =A0 =A0grub_env_unset (&quot;timeout_style&quot;);<br>
&gt; + =A0 =A0 =A0if (entry &gt;=3D 0)<br>
&gt; + =A0 =A0 =A0 {<br>
&gt; + =A0 =A0 =A0 =A0 *auto_boot =3D 0;<br>
&gt; + =A0 =A0 =A0 =A0 return entry;<br>
&gt; + =A0 =A0 =A0 }<br>
&gt; + =A0 =A0}<br>
&gt; +<br>
&gt; =A0 =A0/* If timeout is 0, drawing is pointless (and ugly). =A0*/<br>
&gt; - =A0if (grub_menu_get_timeout () =3D=3D 0)<br>
&gt; + =A0if (timeout =3D=3D 0)<br>
&gt; =A0 =A0 =A0{<br>
&gt; =A0 =A0 =A0 =A0*auto_boot =3D 1;<br>
&gt; =A0 =A0 =A0 =A0return default_entry;<br>
&gt; @@ -540,18 +679,11 @@ run_menu (grub_menu_t menu, int nested, int *aut=
o_boot)<br>
&gt; =A0 =A0 =A0 =A0if (grub_normal_exit_level)<br>
&gt; =A0 =A0 =A0 =A0 return -1;<br>
&gt;<br>
&gt; - =A0 =A0 =A0if (timeout &gt; 0)<br>
&gt; + =A0 =A0 =A0if (timeout &gt; 0 &amp;&amp; has_second_elapsed (&amp;sa=
ved_time))<br>
&gt; =A0 =A0 =A0 =A0 {<br>
&gt; - =A0 =A0 =A0 =A0 grub_uint64_t current_time;<br>
&gt; -<br>
&gt; - =A0 =A0 =A0 =A0 current_time =3D grub_get_time_ms ();<br>
&gt; - =A0 =A0 =A0 =A0 if (current_time - saved_time &gt;=3D 1000)<br>
&gt; - =A0 =A0 =A0 =A0 =A0 {<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 timeout--;<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 grub_menu_set_timeout (timeout);<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 saved_time =3D current_time;<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 menu_print_timeout (timeout);<br>
&gt; - =A0 =A0 =A0 =A0 =A0 }<br>
&gt; + =A0 =A0 =A0 =A0 timeout--;<br>
&gt; + =A0 =A0 =A0 =A0 grub_menu_set_timeout (timeout);<br>
&gt; + =A0 =A0 =A0 =A0 menu_print_timeout (timeout);<br>
&gt; =A0 =A0 =A0 =A0 }<br>
&gt;<br>
&gt; =A0 =A0 =A0 =A0if (timeout =3D=3D 0)<br>
&gt; @@ -653,16 +785,15 @@ run_menu (grub_menu_t menu, int nested, int *aut=
o_boot)<br>
&gt;<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 default:<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 {<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 grub_menu_entry_t entry;<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 int i;<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 for (i =3D 0, entry =3D menu-&gt;entry_l=
ist; i &lt; menu-&gt;size;<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0i++, entry =3D entry-&gt;next=
)<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (entry-&gt;hotkey =3D=3D c)<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 {<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 menu_fini ();<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 *auto_boot =3D 0;<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return i;<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 }<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 int entry;<br>
&gt; +<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 entry =3D get_entry_index_by_hotkey (men=
u, c);<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (entry &gt;=3D 0)<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 {<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 menu_fini ();<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 *auto_boot =3D 0;<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return entry;<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 }<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 }<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 }<br>
&gt; diff --git a/util/<a href=3D"http://grub-mkconfig.in">grub-mkconfig.in=
</a> b/util/<a href=3D"http://grub-mkconfig.in">grub-mkconfig.in</a><br>
&gt; index ba1d4ef..50f73aa 100644<br>
&gt; --- a/util/<a href=3D"http://grub-mkconfig.in">grub-mkconfig.in</a><br=
>
&gt; +++ b/util/<a href=3D"http://grub-mkconfig.in">grub-mkconfig.in</a><br=
>
&gt; @@ -186,6 +186,7 @@ export GRUB_DEFAULT \<br>
&gt; =A0 =A0GRUB_HIDDEN_TIMEOUT \<br>
&gt; =A0 =A0GRUB_HIDDEN_TIMEOUT_QUIET \<br>
&gt; =A0 =A0GRUB_TIMEOUT \<br>
&gt; + =A0GRUB_TIMEOUT_STYLE \<br>
you need button variant as well<br>
&gt; =A0 =A0GRUB_DEFAULT_BUTTON \<br>
&gt; =A0 =A0GRUB_HIDDEN_TIMEOUT_BUTTON \<br>
&gt; =A0 =A0GRUB_TIMEOUT_BUTTON \<br>
&gt; diff --git a/util/grub.d/<a href=3D"http://00_header.in">00_header.in<=
/a> b/util/grub.d/<a href=3D"http://00_header.in">00_header.in</a><br>
&gt; index 9838720..d5cf342 100644<br>
&gt; --- a/util/grub.d/<a href=3D"http://00_header.in">00_header.in</a><br>
&gt; +++ b/util/grub.d/<a href=3D"http://00_header.in">00_header.in</a><br>
&gt; @@ -282,14 +282,45 @@ fi<br>
&gt;<br>
&gt; =A0make_timeout ()<br>
&gt; =A0{<br>
&gt; - =A0 =A0if [ &quot;x${1}&quot; !=3D &quot;x&quot; ] ; then<br>
&gt; + =A0 =A0if [ &quot;x${GRUB_TIMEOUT_STYLE}&quot; !=3D &quot;x&quot; ] =
; then<br>
&gt; + =A0 =A0 =A0 cat &lt;&lt; EOF<br>
&gt; +if [ x\$feature_timeout_style =3D xy ] ; then<br>
&gt; + =A0set timeout_style=3D${GRUB_TIMEOUT_STYLE}<br>
&gt; + =A0set timeout=3D${2}<br>
&gt; +EOF<br>
&gt; + =A0 =A0 =A0 if [ &quot;x${GRUB_TIMEOUT_STYLE}&quot; !=3D &quot;xmenu=
&quot; ] ; then<br>
&gt; + =A0 =A0 =A0 =A0 =A0 # Fallback hidden-timeout code in case the timeo=
ut_style feature<br>
&gt; + =A0 =A0 =A0 =A0 =A0 # is unavailable. =A0Note that we now ignore GRU=
B_HIDDEN_TIMEOUT<br>
&gt; + =A0 =A0 =A0 =A0 =A0 # and take the hidden-timeout from GRUB_TIMEOUT =
instead.<br>
&gt; + =A0 =A0 =A0 =A0 =A0 if [ &quot;x${GRUB_TIMEOUT_STYLE}&quot; =3D &quo=
t;xhidden&quot; ] ; then<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 verbose=3D<br>
&gt; + =A0 =A0 =A0 =A0 =A0 else<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 verbose=3D&quot; --verbose&quot;<br>
&gt; + =A0 =A0 =A0 =A0 =A0 fi<br>
&gt; + =A0 =A0 =A0 =A0 =A0 cat &lt;&lt; EOF<br>
&gt; +elif sleep$verbose --interruptible ${2} ; then<br>
&gt; + =A0set timeout=3D0<br>
&gt; +EOF<br>
&gt; + =A0 =A0 =A0 fi<br>
&gt; + =A0 =A0 =A0 cat &lt;&lt; EOF<br>
&gt; +fi<br>
&gt; +EOF<br>
&gt; + =A0 =A0elif [ &quot;x${1}&quot; !=3D &quot;x&quot; ] ; then<br>
&gt; + =A0 =A0 =A0 if [ &quot;x${2}&quot; !=3D &quot;x0&quot; ] ; then<br>
&gt; + =A0 =A0 =A0 =A0 =A0 grub_warn &quot;$(gettext &quot;Setting GRUB_TIM=
EOUT to a non-zero value when GRUB_HIDDEN_TIMEOUT is set is no longer suppo=
rted.&quot;)&quot;<br>
&gt; + =A0 =A0 =A0 fi<br>
&gt; =A0 =A0 =A0 =A0 if [ &quot;x${GRUB_HIDDEN_TIMEOUT_QUIET}&quot; =3D &qu=
ot;xtrue&quot; ] ; then<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 verbose=3D<br>
&gt; + =A0 =A0 =A0 =A0 =A0 style=3D&quot;hidden&quot;<br>
&gt; =A0 =A0 =A0 =A0 else<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 verbose=3D&quot; --verbose&quot;<br>
&gt; + =A0 =A0 =A0 =A0 =A0 style=3D&quot;countdown&quot;<br>
&gt; =A0 =A0 =A0 =A0 fi<br>
&gt; =A0 =A0 =A0 =A0 cat &lt;&lt; EOF<br>
&gt; -if sleep$verbose --interruptible ${1} ; then<br>
&gt; +if [ x\$feature_timeout_style =3D xy ] ; then<br>
&gt; + =A0set timeout_style=3D$style<br>
&gt; + =A0set timeout=3D${1}<br>
&gt; +elif sleep$verbose --interruptible ${1} ; then<br>
&gt; =A0 =A0set timeout=3D${2}<br>
Is behaviour mismatch between both versions intentional?<br>
I see 2 ways of handling double timeout: either not supporting at all anymo=
re or generate old code for it. This one seems to be mix of both<br>
&gt; =A0fi<br>
&gt; =A0EOF<br>
&gt; --<br>
&gt; 1.8.4.4<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--f46d0443047266b0a404ec36b389--

