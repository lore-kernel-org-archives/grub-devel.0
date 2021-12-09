Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mvNr6-0000HW-Bq
	for mharc-grub-devel@gnu.org; Thu, 09 Dec 2021 13:09:20 -0500
Received: from eggs.gnu.org ([209.51.188.92]:60628)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mvNqt-00009j-C4
 for grub-devel@gnu.org; Thu, 09 Dec 2021 13:09:07 -0500
Received: from [2a00:1450:4864:20::52c] (port=34365
 helo=mail-ed1-x52c.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mvNqn-0005WE-In
 for grub-devel@gnu.org; Thu, 09 Dec 2021 13:09:03 -0500
Received: by mail-ed1-x52c.google.com with SMTP id x15so22779307edv.1
 for <grub-devel@gnu.org>; Thu, 09 Dec 2021 10:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=FNbYS5u4gU+vUYgaHXYuuwpP9DKWUK+dmQa3dgPmRe0=;
 b=co7Ei3FW87nf3O3gKnrpo7A4wMJkPRYJrOcfEsTaCR0trxval7nJ+09zG2zJcxD88G
 0Dn/9iSO6NKnhuY9jF5ddTh01GCsGtwVUJ2bMrt7bUGF3pVWFTnC4D0Ibt4LwPmQB1F9
 2NopDnpffBaoGahJcE7P8qGumwxD3ADJuILJiv9bRiPoayabuVm5Bu+w9F4NBARu4mZW
 E/ISvXvjSnRcYMhQyB0cT295lNXns787B6qYdjLdQskjmVGaBh69Zly5acHBzlBT/RVg
 7Z6GejI10V3Eum/SU5SEQWT1Qx1usy7WxrXREHTHeaPPtUwEvbo91Nel2Nkjk+Xnjsuy
 hQMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=FNbYS5u4gU+vUYgaHXYuuwpP9DKWUK+dmQa3dgPmRe0=;
 b=6T41b/QsU+pr7WHE2j7lXGKvvcRXnL8ylad76v/PtU0rGfpTeFHpZuN7hdJ7eNk7OS
 /bUMiskBle0P2egTslasTJp1fwK/PX3lf84t/vwCvDxYBs4RyPhFQDU+sEf+FljAvpGD
 ALYNzJq2Qi2P01iQSa5nVC5QtCEokEX6zq5bnXt0iig9U1F61QofgXu3HAMLMDtzV+jQ
 1znrJMBmEBVIEHQ5fr2L41Zpli6Iba9GYQ1fkdeR+54O9d1KKZsYi2hXxU2x/nA4sKNp
 zTpkIPVsnGd6djW0EI56rVOzONCv6mzF8aQsrjfvqn07X/Yr6mcF4TsYqDOxDpGeCp1j
 12Bg==
X-Gm-Message-State: AOAM533Zt8HzQI4pS2695+/bdcxTGD1bqMS5CFUj5zKdS0Jf29DlFNJl
 eA5lPgxQs/DYkSNtSo+SFZ0OkeXh/be0OL3KxKtylDIx+M01yQ==
X-Google-Smtp-Source: ABdhPJwuch7Fo0gQqAPIsNMnp5l9Iz/PXuZEriOFjufYojZ+1OOp6w5vKV8EauBzNRDAYej4lsrNntEML8cVK81Xf2M=
X-Received: by 2002:a17:907:1c81:: with SMTP id
 nb1mr17621666ejc.9.1639073282962; 
 Thu, 09 Dec 2021 10:08:02 -0800 (PST)
MIME-Version: 1.0
References: <tencent_3A5F345530B451BA21FDC488@qq.com>
In-Reply-To: <tencent_3A5F345530B451BA21FDC488@qq.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 9 Dec 2021 19:07:47 +0100
Message-ID: <CAEaD8JMe+je72msY2G973EseHbb3jdWP_XJV_LbScVZxvoujzg@mail.gmail.com>
Subject: Re: [PATCH] Fix authentication not working in multi-level menus
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000cab95405d2ba7ca5"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::52c
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52c.google.com
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 09 Dec 2021 18:09:08 -0000

--000000000000cab95405d2ba7ca5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Why not just add "export superusers" to the  config file?

Le jeu. 9 d=C3=A9c. 2021, 15:42, =E5=91=A8=E5=AD=90=E9=9A=86 <zhouzilong@un=
iontech.com> a =C3=A9crit :

> Since GRUB supports multi-level menu entries:
>    In order to enable authentication support, the "superusers" variable
>  and "--unrestricted" in menu entry has been set, but GRUB authentication
> only works in the top-level menu entry. When entering a menu entry with
> "--unrestricted" set, users can still edit menu entry and enter a GRUB
> shell, which I thought was a problem. After checking the code, I found th=
e
> reason is that the "superusers" variable was NULL in the submenu, which
> caused the authentication function is_authenticated() to return 1, thus
> skipping authentication.
>
> Solution: Save "superusers" variable when switching menu entry, and
> unauthenticate when returning to the higher-level menu entry.
> * grub-core/normal/menu.c (grub_menu_execute_entry): Save "superusers"
> variable and disable authentication when returning to the last menu entry=
.
> * grub-core/normal/menu.c (grub_show_menu): control whether to
> authenticate via "force_auth".
> * grub-core/commands/legacycfg.c (grub_cmd_legacy_source): enable
> authentication by default (keep previous).
> * grub-core/commands/syslinuxcfg.c (grub_cmd_syslinux_source): Likewise.
> * grub-core/normal/main.c (grub_normal_execute): Likewise.
> * grub-core/normal/menu_entry.c (run): Likewise.
>
> Signed-off-by: zhouzilong <zhouzilong@uniontech.com>
> ---
>  grub-core/commands/legacycfg.c   |  2 +-
>  grub-core/commands/syslinuxcfg.c |  2 +-
>  grub-core/normal/main.c          |  2 +-
>  grub-core/normal/menu.c          | 25 +++++++++++++++----------
>  grub-core/normal/menu_entry.c    |  2 +-
>  include/grub/normal.h            |  2 +-
>  6 files changed, 20 insertions(+), 15 deletions(-)
>
> diff --git a/grub-core/commands/legacycfg.c
> b/grub-core/commands/legacycfg.c
> index cc5971f4d..ee6ff8f52 100644
> --- a/grub-core/commands/legacycfg.c
> +++ b/grub-core/commands/legacycfg.c
> @@ -246,7 +246,7 @@ grub_cmd_legacy_source (struct grub_command *cmd,
>        grub_menu_t menu;
>        menu =3D grub_env_get_menu ();
>        if (menu && menu->size)
> - grub_show_menu (menu, 1, 0);
> + grub_show_menu (menu, 1, 0, 1);
>        if (!extractor)
>   grub_env_context_close ();
>      }
> diff --git a/grub-core/commands/syslinuxcfg.c
> b/grub-core/commands/syslinuxcfg.c
> index 7be28fada..e88a00ef6 100644
> --- a/grub-core/commands/syslinuxcfg.c
> +++ b/grub-core/commands/syslinuxcfg.c
> @@ -164,7 +164,7 @@ grub_cmd_syslinux_source (grub_extcmd_context_t ctxt,
>        grub_menu_t menu;
>        menu =3D grub_env_get_menu ();
>        if (menu && menu->size)
> - grub_show_menu (menu, 1, 0);
> + grub_show_menu (menu, 1, 0, 1);
>        if (!extractor)
>   grub_env_context_close ();
>      }
> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> index c4ebe9e22..d87faf308 100644
> --- a/grub-core/normal/main.c
> +++ b/grub-core/normal/main.c
> @@ -288,7 +288,7 @@ grub_normal_execute (const char *config, int nested,
> int batch)
>   {
>
>    grub_boot_time ("Entering menu");
> -  grub_show_menu (menu, nested, 0);
> +  grub_show_menu (menu, nested, 0, 1);
>    if (nested)
>      grub_normal_free_menu (menu);
>   }
> diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c
> index 8397886fa..71b09d512 100644
> --- a/grub-core/normal/menu.c
> +++ b/grub-core/normal/menu.c
> @@ -208,7 +208,7 @@ grub_menu_execute_entry(grub_menu_entry_t entry, int
> auto_boot)
>    int errs_before;
>    grub_menu_t menu =3D NULL;
>    char *optr, *buf, *oldchosen =3D NULL, *olddefault =3D NULL;
> -  const char *ptr, *chosen, *def;
> +  const char *ptr, *chosen, *def, *superusers;
>    grub_size_t sz =3D 0;
>
>    if (entry->restricted)
> @@ -225,6 +225,7 @@ grub_menu_execute_entry(grub_menu_entry_t entry, int
> auto_boot)
>
>    chosen =3D grub_env_get ("chosen");
>    def =3D grub_env_get ("default");
> +  superusers =3D grub_env_get ("superusers");
>
>    if (entry->submenu)
>      {
> @@ -294,6 +295,8 @@ grub_menu_execute_entry(grub_menu_entry_t entry, int
> auto_boot)
>    else
>      grub_env_unset ("default");
>
> +  grub_env_set ("superusers", superusers);
> +
>    grub_script_execute_new_scope (entry->sourcecode, entry->argc,
> entry->args);
>
>    if (errs_before !=3D grub_err_printed_errors)
> @@ -312,7 +315,7 @@ grub_menu_execute_entry(grub_menu_entry_t entry, int
> auto_boot)
>      {
>        if (menu && menu->size)
>   {
> -  grub_show_menu (menu, 1, auto_boot);
> +  grub_show_menu (menu, 1, auto_boot, 0);
>    grub_normal_free_menu (menu);
>   }
>        grub_env_context_close ();
> @@ -884,7 +887,7 @@ show_menu (grub_menu_t menu, int nested, int
> autobooted)
>  }
>
>  grub_err_t
> -grub_show_menu (grub_menu_t menu, int nested, int autoboot)
> +grub_show_menu (grub_menu_t menu, int nested, int autoboot, int
> force_auth)
>  {
>    grub_err_t err1, err2;
>
> @@ -897,13 +900,15 @@ grub_show_menu (grub_menu_t menu, int nested, int
> autoboot)
>        if (grub_normal_exit_level)
>   break;
>
> -      err2 =3D grub_auth_check_authentication (NULL);
> -      if (err2)
> - {
> -  grub_print_error ();
> -  grub_errno =3D GRUB_ERR_NONE;
> -  continue;
> - }
> +      if (force_auth) {
> +        err2 =3D grub_auth_check_authentication (NULL);
> +        if (err2)
> +        {
> +          grub_print_error ();
> +          grub_errno =3D GRUB_ERR_NONE;
> +          continue;
> +        }
> +      }
>
>        break;
>      }
> diff --git a/grub-core/normal/menu_entry.c b/grub-core/normal/menu_entry.=
c
> index 50eef918c..1a0595fc3 100644
> --- a/grub-core/normal/menu_entry.c
> +++ b/grub-core/normal/menu_entry.c
> @@ -1227,7 +1227,7 @@ run (struct screen *screen)
>      {
>        if (menu && menu->size)
>   {
> -  grub_show_menu (menu, 1, 0);
> +  grub_show_menu (menu, 1, 0, 1);
>    grub_normal_free_menu (menu);
>   }
>        grub_env_context_close ();
> diff --git a/include/grub/normal.h b/include/grub/normal.h
> index 218cbabcc..58daf3d25 100644
> --- a/include/grub/normal.h
> +++ b/include/grub/normal.h
> @@ -113,7 +113,7 @@ void grub_print_message_indented (const char *msg, in=
t
> margin_left,
>  void
>  grub_menu_text_register_instances (int entry, grub_menu_t menu, int
> nested);
>  grub_err_t
> -grub_show_menu (grub_menu_t menu, int nested, int autobooted);
> +grub_show_menu (grub_menu_t menu, int nested, int autobooted, int
> force_auth);
>
>  /* Defined in `handler.c'.  */
>  void read_handler_list (void);
> --
> 2.20.1
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000cab95405d2ba7ca5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Why not just add &quot;export superusers&quot; to the=C2=
=A0 config file?</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">Le jeu. 9 d=C3=A9c. 2021, 15:42, =E5=91=A8=E5=AD=90=E9=9A=
=86 &lt;<a href=3D"mailto:zhouzilong@uniontech.com">zhouzilong@uniontech.co=
m</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div>=
<font>Since GRUB supports multi-level menu entries:<br>=C2=A0 =C2=A0In orde=
r to enable authentication support, the &quot;superusers&quot; variable =C2=
=A0and &quot;--unrestricted&quot; in menu entry has been set, but GRUB auth=
entication only works in the top-level menu entry. When entering a menu ent=
ry with &quot;--unrestricted&quot; set, users can still edit menu entry and=
 enter a GRUB shell, which I thought was a problem. After checking the code=
, I found the reason is that the &quot;superusers&quot; variable was NULL i=
n the submenu, which caused the authentication function is_authenticated() =
to return 1, thus skipping authentication.<br><br>Solution: Save &quot;supe=
rusers&quot; variable when switching menu entry, and unauthenticate when re=
turning to the higher-level menu entry.<div>* grub-core/normal/menu.c (grub=
_menu_execute_entry): Save &quot;superusers&quot; variable and disable auth=
entication when returning to the last menu entry.<br>* grub-core/normal/men=
u.c (grub_show_menu): control whether to authenticate via &quot;force_auth&=
quot;.<br>* grub-core/commands/legacycfg.c (grub_cmd_legacy_source): enable=
 authentication by default (keep previous). =C2=A0<br>* grub-core/commands/=
syslinuxcfg.c (grub_cmd_syslinux_source): Likewise. <br>* grub-core/normal/=
main.c (grub_normal_execute): Likewise.<br>* grub-core/normal/menu_entry.c =
(run): Likewise.<br><br>Signed-off-by: zhouzilong &lt;<a href=3D"mailto:zho=
uzilong@uniontech.com" target=3D"_blank" rel=3D"noreferrer">zhouzilong@unio=
ntech.com</a>&gt;<br>---<br>=C2=A0grub-core/commands/legacycfg.c =C2=A0 | =
=C2=A02 +-<br>=C2=A0grub-core/commands/syslinuxcfg.c | =C2=A02 +-<br>=C2=A0=
grub-core/normal/main.c =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| =C2=A02 +-<br>=
=C2=A0grub-core/normal/menu.c =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 25 ++++++=
+++++++++----------<br>=C2=A0grub-core/normal/menu_entry.c =C2=A0 =C2=A0| =
=C2=A02 +-<br>=C2=A0include/grub/normal.h =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0| =C2=A02 +-<br>=C2=A06 files changed, 20 insertions(+), 15 delet=
ions(-)<br><br>diff --git a/grub-core/commands/legacycfg.c b/grub-core/comm=
ands/legacycfg.c<br>index cc5971f4d..ee6ff8f52 100644<br>--- a/grub-core/co=
mmands/legacycfg.c<br>+++ b/grub-core/commands/legacycfg.c<br>@@ -246,7 +24=
6,7 @@ grub_cmd_legacy_source (struct grub_command *cmd,<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0grub_menu_t menu;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0menu =3D grub_=
env_get_menu ();<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0if (menu &amp;&amp; menu-&gt=
;size)<br>-	grub_show_menu (menu, 1, 0);<br>+	grub_show_menu (menu, 1, 0, 1=
);<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!extractor)<br>=C2=A0	grub_env_context=
_close ();<br>=C2=A0 =C2=A0 =C2=A0}<br>diff --git a/grub-core/commands/sysl=
inuxcfg.c b/grub-core/commands/syslinuxcfg.c<br>index 7be28fada..e88a00ef6 =
100644<br>--- a/grub-core/commands/syslinuxcfg.c<br>+++ b/grub-core/command=
s/syslinuxcfg.c<br>@@ -164,7 +164,7 @@ grub_cmd_syslinux_source (grub_extcm=
d_context_t ctxt,<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_menu_t menu;<br>=C2=A0=
 =C2=A0 =C2=A0 =C2=A0menu =3D grub_env_get_menu ();<br>=C2=A0 =C2=A0 =C2=A0=
 =C2=A0if (menu &amp;&amp; menu-&gt;size)<br>-	grub_show_menu (menu, 1, 0);=
<br>+	grub_show_menu (menu, 1, 0, 1);<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!ex=
tractor)<br>=C2=A0	grub_env_context_close ();<br>=C2=A0 =C2=A0 =C2=A0}<br>d=
iff --git a/grub-core/normal/main.c b/grub-core/normal/main.c<br>index c4eb=
e9e22..d87faf308 100644<br>--- a/grub-core/normal/main.c<br>+++ b/grub-core=
/normal/main.c<br>@@ -288,7 +288,7 @@ grub_normal_execute (const char *conf=
ig, int nested, int batch)<br>=C2=A0	{<br>=C2=A0<br>=C2=A0	 =C2=A0grub_boot=
_time (&quot;Entering menu&quot;);<br>-	 =C2=A0grub_show_menu (menu, nested=
, 0);<br>+	 =C2=A0grub_show_menu (menu, nested, 0, 1);<br>=C2=A0	 =C2=A0if =
(nested)<br>=C2=A0	 =C2=A0 =C2=A0grub_normal_free_menu (menu);<br>=C2=A0	}<=
br>diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c<br>index =
8397886fa..71b09d512 100644<br>--- a/grub-core/normal/menu.c<br>+++ b/grub-=
core/normal/menu.c<br>@@ -208,7 +208,7 @@ grub_menu_execute_entry(grub_menu=
_entry_t entry, int auto_boot)<br>=C2=A0 =C2=A0int errs_before;<br>=C2=A0 =
=C2=A0grub_menu_t menu =3D NULL;<br>=C2=A0 =C2=A0char *optr, *buf, *oldchos=
en =3D NULL, *olddefault =3D NULL;<br>- =C2=A0const char *ptr, *chosen, *de=
f;<br>+ =C2=A0const char *ptr, *chosen, *def, *superusers;<br>=C2=A0 =C2=A0=
grub_size_t sz =3D 0;<br>=C2=A0<br>=C2=A0 =C2=A0if (entry-&gt;restricted)<b=
r>@@ -225,6 +225,7 @@ grub_menu_execute_entry(grub_menu_entry_t entry, int =
auto_boot)<br>=C2=A0<br>=C2=A0 =C2=A0chosen =3D grub_env_get (&quot;chosen&=
quot;);<br>=C2=A0 =C2=A0def =3D grub_env_get (&quot;default&quot;);<br>+ =
=C2=A0superusers =3D grub_env_get (&quot;superusers&quot;);<br>=C2=A0<br>=
=C2=A0 =C2=A0if (entry-&gt;submenu)<br>=C2=A0 =C2=A0 =C2=A0{<br>@@ -294,6 +=
295,8 @@ grub_menu_execute_entry(grub_menu_entry_t entry, int auto_boot)<br=
>=C2=A0 =C2=A0else<br>=C2=A0 =C2=A0 =C2=A0grub_env_unset (&quot;default&quo=
t;);<br>=C2=A0<br>+ =C2=A0grub_env_set (&quot;superusers&quot;, superusers)=
;<br>+<br>=C2=A0 =C2=A0grub_script_execute_new_scope (entry-&gt;sourcecode,=
 entry-&gt;argc, entry-&gt;args);<br>=C2=A0<br>=C2=A0 =C2=A0if (errs_before=
 !=3D grub_err_printed_errors)<br>@@ -312,7 +315,7 @@ grub_menu_execute_ent=
ry(grub_menu_entry_t entry, int auto_boot)<br>=C2=A0 =C2=A0 =C2=A0{<br>=C2=
=A0 =C2=A0 =C2=A0 =C2=A0if (menu &amp;&amp; menu-&gt;size)<br>=C2=A0	{<br>-=
	 =C2=A0grub_show_menu (menu, 1, auto_boot);<br>+	 =C2=A0grub_show_menu (me=
nu, 1, auto_boot, 0);<br>=C2=A0	 =C2=A0grub_normal_free_menu (menu);<br>=C2=
=A0	}<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_context_close ();<br>@@ -884,7=
 +887,7 @@ show_menu (grub_menu_t menu, int nested, int autobooted)<br>=C2=
=A0}<br>=C2=A0<br>=C2=A0grub_err_t<br>-grub_show_menu (grub_menu_t menu, in=
t nested, int autoboot)<br>+grub_show_menu (grub_menu_t menu, int nested, i=
nt autoboot, int force_auth)<br>=C2=A0{<br>=C2=A0 =C2=A0grub_err_t err1, er=
r2;<br>=C2=A0<br>@@ -897,13 +900,15 @@ grub_show_menu (grub_menu_t menu, in=
t nested, int autoboot)<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_normal_exit_=
level)<br>=C2=A0	break;<br>=C2=A0<br>- =C2=A0 =C2=A0 =C2=A0err2 =3D grub_au=
th_check_authentication (NULL);<br>- =C2=A0 =C2=A0 =C2=A0if (err2)<br>-	{<b=
r>-	 =C2=A0grub_print_error ();<br>-	 =C2=A0grub_errno =3D GRUB_ERR_NONE;<b=
r>-	 =C2=A0continue;<br>-	}<br>+ =C2=A0 =C2=A0 =C2=A0if (force_auth) {<br>+=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0err2 =3D grub_auth_check_authentication (NULL);=
<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err2)<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0=
{<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_print_error ();<br>+ =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br>+ =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0continue;<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>+ =C2=
=A0 =C2=A0 =C2=A0}<br>=C2=A0<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>=C2=A0=
 =C2=A0 =C2=A0}<br>diff --git a/grub-core/normal/menu_entry.c b/grub-core/n=
ormal/menu_entry.c<br>index 50eef918c..1a0595fc3 100644<br>--- a/grub-core/=
normal/menu_entry.c<br>+++ b/grub-core/normal/menu_entry.c<br>@@ -1227,7 +1=
227,7 @@ run (struct screen *screen)<br>=C2=A0 =C2=A0 =C2=A0{<br>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0if (menu &amp;&amp; menu-&gt;size)<br>=C2=A0	{<br>-	 =C2=
=A0grub_show_menu (menu, 1, 0);<br>+	 =C2=A0grub_show_menu (menu, 1, 0, 1);=
<br>=C2=A0	 =C2=A0grub_normal_free_menu (menu);<br>=C2=A0	}<br>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_env_context_close ();<br>diff --git a/include/grub/no=
rmal.h b/include/grub/normal.h<br>index 218cbabcc..58daf3d25 100644<br>--- =
a/include/grub/normal.h<br>+++ b/include/grub/normal.h<br>@@ -113,7 +113,7 =
@@ void grub_print_message_indented (const char *msg, int margin_left,<br>=
=C2=A0void<br>=C2=A0grub_menu_text_register_instances (int entry, grub_menu=
_t menu, int nested);<br>=C2=A0grub_err_t<br>-grub_show_menu (grub_menu_t m=
enu, int nested, int autobooted);<br>+grub_show_menu (grub_menu_t menu, int=
 nested, int autobooted, int force_auth);<br>=C2=A0<br>=C2=A0/* Defined in =
`handler.c&#39;. =C2=A0*/<br>=C2=A0void read_handler_list (void);<br>-- <br=
>2.20.1<br></div></font></div><div><u></u><u></u></div>____________________=
___________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000cab95405d2ba7ca5--

