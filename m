Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C2916C3ABC3
	for <grub-devel@archiver.kernel.org>; Fri,  9 May 2025 12:48:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uDN8r-00012L-Kr; Fri, 09 May 2025 08:47:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDN8p-00011N-B2
 for grub-devel@gnu.org; Fri, 09 May 2025 08:47:51 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDN8m-0003vz-AK
 for grub-devel@gnu.org; Fri, 09 May 2025 08:47:51 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-30ddad694c1so22684451fa.2
 for <grub-devel@gnu.org>; Fri, 09 May 2025 05:47:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746794864; x=1747399664; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=/UHdmi5e++N7SlR1yE0hPogeLcbKXFnZmu6LSKWQ37U=;
 b=P2gp2WUH1eX2Sh9gMX2aNUiJ6eBPiTi5GK4QrrXAzMO1UUd08lEjCRJXBIsjiP5dC3
 8v7ZFKl2Zedw4iHVwSxJmNhDO4wZZs80AZM4GTESdgn5epaMkuPkBRyYP7HylFQ2DYKl
 fcOwSSbkXR3/MRGIqS/ZaY0fdQ517qDo2/wHFHJ+ufgVnMeBU9UnMvr29Zrfki8TORku
 MCCsD0NWe9bCs10XAcnJ37KttyExW/MdeQs/PJVj18hp4TT0F5eiCV8AvUyMt7b2UFth
 DyqSoGVd3FDvMrW9Ae1Brk1TfunVy6qJeK6uaNuk5Dg7in3yo/EW36oXphBVI/0QEE3v
 YYVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746794864; x=1747399664;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=/UHdmi5e++N7SlR1yE0hPogeLcbKXFnZmu6LSKWQ37U=;
 b=TwUi0pxFHV0NzLcrzFt7dapTU/Mn3fJ5LbOi8onLUmBa2/ZyD6Wqn2C9KIeFJilnSx
 atWLFR77IaIidlIHF+XAVR0ezxlQkyFi8Qsx7uCuoxK3atfBFvea98WDGnYxD7Gj4y36
 x1m7qTd7X95y29gPFfQnt3O7zAN/c3+PBclGKjHySsFEE92nZbqiqKkuoQSRIrctGHii
 4zaovkc9pmTJNZ9dlSBNmVp4/t/AuqXUmrLC4K76QB0yNf5/bQ2yk2ycNRtcca4FafjF
 AvIby4+AOjvghyZVZHtCZqNeVAlMGbKqThXjs5wnz7CvWwDBmMA0fKpk5Ab4Hi3ItXxS
 0A9A==
X-Gm-Message-State: AOJu0Yz5IfFCe6ugMbVsAL5FbbRA4Z9Ws4wRUGn0Kqxt+Fy8WX7/mAUA
 ZrZ8RHpgTqQUT2kmO06EG+oIvCk0SRuNpe8dBx4xj1XxPfWQ9ENF3AhXZJCHJPIagGl2b/ELr4s
 bwN4KiFCDAcO83jgd8/pgbUZ3lfQCFHTv
X-Gm-Gg: ASbGncsAZG5qKqSWyxLpt/twnXINvRIsMIU/0teZwbwjgpojj1b/V5cvd8uQyl8MM71
 PLMDADaSz9BeiWze1St3Pf7VQ1ulqJ7ZuemSdYiXOuoJ+37kWXbgADQJl/XfSBqElPsrZkzkZOV
 QTn/MEP8gx0yLbEiwDfwkQwg==
X-Google-Smtp-Source: AGHT+IGyelhWdEc9NvbbPFQQqK4dZHJVex3rLjIY92fvX//3u/3NIZdAg8Av1PRCyf2Q/lLDsr8Lc5laC0xWFhyhag4=
X-Received: by 2002:a05:651c:1513:b0:30d:e104:9ad3 with SMTP id
 38308e7fff4ca-326c46ae439mr14060921fa.40.1746794864267; Fri, 09 May 2025
 05:47:44 -0700 (PDT)
MIME-Version: 1.0
References: <20250508170214.26577-1-daniel.kiper@oracle.com>
 <20250508170214.26577-3-daniel.kiper@oracle.com>
In-Reply-To: <20250508170214.26577-3-daniel.kiper@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 9 May 2025 15:47:34 +0300
X-Gm-Features: AX0GCFv82Zi30C8w_kvmhDIIX4UaT0z3egxW6rI4zUkVTTS1FcAHSzJ9tw5JrxU
Message-ID: <CAEaD8JN0dnWarGtcnOYY1jgWSc25zVaXeXVvVP+-0Et20ujuLA@mail.gmail.com>
Subject: Re: [SECURITY PATCH 2/8] commands/search: Introduce the
 --cryptodisk-only argument
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============4822458765864217066=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4822458765864217066==
Content-Type: multipart/alternative; boundary="00000000000061564a0634b35f19"

--00000000000061564a0634b35f19
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Small nitpick, otherwise
Reviewed-by: Vladimir Serbinenko phcoder@gmail.com

Le jeu. 8 mai 2025, 20:03, Daniel Kiper via Grub-devel <grub-devel@gnu.org>
a =C3=A9crit :

> From: Maxim Suhanov <dfirblog@gmail.com>
>
> This allows users to restrict the "search" command's scope to
> encrypted disks only.
>
> Typically, this command is used to "rebase" $root and $prefix
> before loading additional configuration files via "source" or
> "configfile". Unfortunately, this leads to security problems,
> like CVE-2023-4001, when an unexpected, attacker-controlled
> device is chosen by the "search" command.
>
> The --cryptodisk-only argument allows users to ensure that the
> file system picked is encrypted.
>
> This feature supports the CLI authentication, blocking bypass
> attempts.
>
> Signed-off-by: Maxim Suhanov <dfirblog@gmail.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/commands/search.c      | 20 ++++++++++++++++++++
>  grub-core/commands/search_wrap.c |  7 ++++++-
>  grub-core/normal/main.c          |  3 ++-
>  include/grub/search.h            |  7 ++++---
>  4 files changed, 32 insertions(+), 5 deletions(-)
>
> diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c
> index 263f1501c..f6bfef958 100644
> --- a/grub-core/commands/search.c
> +++ b/grub-core/commands/search.c
> @@ -86,6 +86,26 @@ iterate_device (const char *name, void *data)
>        grub_device_close (dev);
>      }
>
> +  /* Limit to encrypted disks when requested. */
> +  if (ctx->flags & SEARCH_FLAGS_CRYPTODISK_ONLY)
> +    {
> +      grub_device_t dev;
> +
> +      dev =3D grub_device_open (name);
> +      if (dev =3D=3D NULL)
> +       {
> +         grub_errno =3D GRUB_ERR_NONE;
> +         return 0;
> +       }
> +      if (dev->disk =3D=3D NULL || dev->disk->dev->id !=3D
> GRUB_DISK_DEVICE_CRYPTODISK_ID)
> +       {
> +         grub_device_close (dev);
> +         grub_errno =3D GRUB_ERR_NONE;
>
I think this grub_errno setting is redundant as device_open succeeded

> +         return 0;
> +       }
> +      grub_device_close (dev);
> +    }
> +
>  #ifdef DO_SEARCH_FS_UUID
>  #define compare_fn grub_strcasecmp
>  #else
> diff --git a/grub-core/commands/search_wrap.c
> b/grub-core/commands/search_wrap.c
> index 318581f3b..5f536006c 100644
> --- a/grub-core/commands/search_wrap.c
> +++ b/grub-core/commands/search_wrap.c
> @@ -41,6 +41,7 @@ static const struct grub_arg_option options[] =3D
>       ARG_TYPE_STRING},
>      {"no-floppy",      'n', 0, N_("Do not probe any floppy drive."), 0,
> 0},
>      {"efidisk-only",   0, 0, N_("Only probe EFI disks."), 0, 0},
> +    {"cryptodisk-only",        0, 0, N_("Only probe encrypted disks."),
> 0, 0},
>      {"hint",           'h', GRUB_ARG_OPTION_REPEATABLE,
>       N_("First try the device HINT. If HINT ends in comma, "
>         "also try subpartitions"), N_("HINT"), ARG_TYPE_STRING},
> @@ -75,6 +76,7 @@ enum options
>      SEARCH_SET,
>      SEARCH_NO_FLOPPY,
>      SEARCH_EFIDISK_ONLY,
> +    SEARCH_CRYPTODISK_ONLY,
>      SEARCH_HINT,
>      SEARCH_HINT_IEEE1275,
>      SEARCH_HINT_BIOS,
> @@ -189,6 +191,9 @@ grub_cmd_search (grub_extcmd_context_t ctxt, int argc=
,
> char **args)
>    if (state[SEARCH_EFIDISK_ONLY].set)
>      flags |=3D SEARCH_FLAGS_EFIDISK_ONLY;
>
> +  if (state[SEARCH_CRYPTODISK_ONLY].set)
> +    flags |=3D SEARCH_FLAGS_CRYPTODISK_ONLY;
> +
>    if (state[SEARCH_LABEL].set)
>      grub_search_label (id, var, flags, hints, nhints);
>    else if (state[SEARCH_FS_UUID].set)
> @@ -210,7 +215,7 @@ GRUB_MOD_INIT(search)
>    cmd =3D
>      grub_register_extcmd ("search", grub_cmd_search,
>                           GRUB_COMMAND_FLAG_EXTRACTOR |
> GRUB_COMMAND_ACCEPT_DASH,
> -                         N_("[-f|-l|-u|-s|-n] [--hint HINT [--hint HINT]
> ...]"
> +                         N_("[-f|-l|-u|-s|-n] [--cryptodisk-only] [--hin=
t
> HINT [--hint HINT] ...]"
>                              " NAME"),
>                           N_("Search devices by file, filesystem label"
>                              " or filesystem UUID."
> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> index 04d058f55..96abfda2f 100644
> --- a/grub-core/normal/main.c
> +++ b/grub-core/normal/main.c
> @@ -511,7 +511,8 @@ static const char *features[] =3D {
>    "feature_chainloader_bpb", "feature_ntldr",
> "feature_platform_search_hint",
>    "feature_default_font_path", "feature_all_video_module",
>    "feature_menuentry_id", "feature_menuentry_options",
> "feature_200_final",
> -  "feature_nativedisk_cmd", "feature_timeout_style"
> +  "feature_nativedisk_cmd", "feature_timeout_style",
> +  "feature_search_cryptodisk_only"
>  };
>
>  GRUB_MOD_INIT(normal)
> diff --git a/include/grub/search.h b/include/grub/search.h
> index ffd2411ca..3eabaf0cc 100644
> --- a/include/grub/search.h
> +++ b/include/grub/search.h
> @@ -21,9 +21,10 @@
>
>  enum search_flags
>    {
> -    SEARCH_FLAGS_NONE          =3D 0,
> -    SEARCH_FLAGS_NO_FLOPPY     =3D 1,
> -    SEARCH_FLAGS_EFIDISK_ONLY  =3D 2
> +    SEARCH_FLAGS_NONE            =3D 0,
> +    SEARCH_FLAGS_NO_FLOPPY       =3D 1,
> +    SEARCH_FLAGS_EFIDISK_ONLY    =3D 2,
> +    SEARCH_FLAGS_CRYPTODISK_ONLY =3D 4
>    };
>
>  void grub_search_fs_file (const char *key, const char *var,
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000061564a0634b35f19
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div>Small nitpick, otherwise</div><div dir=3D"auto"=
>Reviewed-by: Vladimir Serbinenko <a href=3D"mailto:phcoder@gmail.com">phco=
der@gmail.com</a></div><br><div class=3D"gmail_quote gmail_quote_container"=
><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 8 mai 2025, 20:03, Daniel Ki=
per via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu=
.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Fr=
om: Maxim Suhanov &lt;<a href=3D"mailto:dfirblog@gmail.com" target=3D"_blan=
k" rel=3D"noreferrer">dfirblog@gmail.com</a>&gt;<br>
<br>
This allows users to restrict the &quot;search&quot; command&#39;s scope to=
<br>
encrypted disks only.<br>
<br>
Typically, this command is used to &quot;rebase&quot; $root and $prefix<br>
before loading additional configuration files via &quot;source&quot; or<br>
&quot;configfile&quot;. Unfortunately, this leads to security problems,<br>
like CVE-2023-4001, when an unexpected, attacker-controlled<br>
device is chosen by the &quot;search&quot; command.<br>
<br>
The --cryptodisk-only argument allows users to ensure that the<br>
file system picked is encrypted.<br>
<br>
This feature supports the CLI authentication, blocking bypass<br>
attempts.<br>
<br>
Signed-off-by: Maxim Suhanov &lt;<a href=3D"mailto:dfirblog@gmail.com" targ=
et=3D"_blank" rel=3D"noreferrer">dfirblog@gmail.com</a>&gt;<br>
Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/commands/search.c=C2=A0 =C2=A0 =C2=A0 | 20 ++++++++++++++++=
++++<br>
=C2=A0grub-core/commands/search_wrap.c |=C2=A0 7 ++++++-<br>
=C2=A0grub-core/normal/main.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 3 +=
+-<br>
=C2=A0include/grub/search.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=
=A0 7 ++++---<br>
=C2=A04 files changed, 32 insertions(+), 5 deletions(-)<br>
<br>
diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c<br>
index 263f1501c..f6bfef958 100644<br>
--- a/grub-core/commands/search.c<br>
+++ b/grub-core/commands/search.c<br>
@@ -86,6 +86,26 @@ iterate_device (const char *name, void *data)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_device_close (dev);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
+=C2=A0 /* Limit to encrypted disks when requested. */<br>
+=C2=A0 if (ctx-&gt;flags &amp; SEARCH_FLAGS_CRYPTODISK_ONLY)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_device_t dev;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 dev =3D grub_device_open (name);<br>
+=C2=A0 =C2=A0 =C2=A0 if (dev =3D=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk =3D=3D NULL || dev-&gt;disk-&gt;dev-=
&gt;id !=3D GRUB_DISK_DEVICE_CRYPTODISK_ID)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_device_close (dev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br></block=
quote></div></div><div dir=3D"auto">I think this grub_errno setting is redu=
ndant as device_open succeeded=C2=A0</div><div dir=3D"auto"><div class=3D"g=
mail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 grub_device_close (dev);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0#ifdef DO_SEARCH_FS_UUID<br>
=C2=A0#define compare_fn grub_strcasecmp<br>
=C2=A0#else<br>
diff --git a/grub-core/commands/search_wrap.c b/grub-core/commands/search_w=
rap.c<br>
index 318581f3b..5f536006c 100644<br>
--- a/grub-core/commands/search_wrap.c<br>
+++ b/grub-core/commands/search_wrap.c<br>
@@ -41,6 +41,7 @@ static const struct grub_arg_option options[] =3D<br>
=C2=A0 =C2=A0 =C2=A0 ARG_TYPE_STRING},<br>
=C2=A0 =C2=A0 =C2=A0{&quot;no-floppy&quot;,=C2=A0 =C2=A0 =C2=A0 &#39;n&#39;=
, 0, N_(&quot;Do not probe any floppy drive.&quot;), 0, 0},<br>
=C2=A0 =C2=A0 =C2=A0{&quot;efidisk-only&quot;,=C2=A0 =C2=A00, 0, N_(&quot;O=
nly probe EFI disks.&quot;), 0, 0},<br>
+=C2=A0 =C2=A0 {&quot;cryptodisk-only&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 0, =
0, N_(&quot;Only probe encrypted disks.&quot;), 0, 0},<br>
=C2=A0 =C2=A0 =C2=A0{&quot;hint&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0&#39;h&#39;, GRUB_ARG_OPTION_REPEATABLE,<br>
=C2=A0 =C2=A0 =C2=A0 N_(&quot;First try the device HINT. If HINT ends in co=
mma, &quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;also try subpartitions&quot;), N_(&quot;H=
INT&quot;), ARG_TYPE_STRING},<br>
@@ -75,6 +76,7 @@ enum options<br>
=C2=A0 =C2=A0 =C2=A0SEARCH_SET,<br>
=C2=A0 =C2=A0 =C2=A0SEARCH_NO_FLOPPY,<br>
=C2=A0 =C2=A0 =C2=A0SEARCH_EFIDISK_ONLY,<br>
+=C2=A0 =C2=A0 SEARCH_CRYPTODISK_ONLY,<br>
=C2=A0 =C2=A0 =C2=A0SEARCH_HINT,<br>
=C2=A0 =C2=A0 =C2=A0SEARCH_HINT_IEEE1275,<br>
=C2=A0 =C2=A0 =C2=A0SEARCH_HINT_BIOS,<br>
@@ -189,6 +191,9 @@ grub_cmd_search (grub_extcmd_context_t ctxt, int argc, =
char **args)<br>
=C2=A0 =C2=A0if (state[SEARCH_EFIDISK_ONLY].set)<br>
=C2=A0 =C2=A0 =C2=A0flags |=3D SEARCH_FLAGS_EFIDISK_ONLY;<br>
<br>
+=C2=A0 if (state[SEARCH_CRYPTODISK_ONLY].set)<br>
+=C2=A0 =C2=A0 flags |=3D SEARCH_FLAGS_CRYPTODISK_ONLY;<br>
+<br>
=C2=A0 =C2=A0if (state[SEARCH_LABEL].set)<br>
=C2=A0 =C2=A0 =C2=A0grub_search_label (id, var, flags, hints, nhints);<br>
=C2=A0 =C2=A0else if (state[SEARCH_FS_UUID].set)<br>
@@ -210,7 +215,7 @@ GRUB_MOD_INIT(search)<br>
=C2=A0 =C2=A0cmd =3D<br>
=C2=A0 =C2=A0 =C2=A0grub_register_extcmd (&quot;search&quot;, grub_cmd_sear=
ch,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 GRUB_COMMAND_FLAG_EXTRACTOR | GRUB_COMMAND_ACCEPT_DASH,<b=
r>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0N_(&quot;[-f|-l|-u|-s|-n] [--hint HINT [--hint HINT] ...]&=
quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0N_(&quot;[-f|-l|-u|-s|-n] [--cryptodisk-only] [--hint HINT=
 [--hint HINT] ...]&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot; NAME&quot;),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 N_(&quot;Search devices by file, filesystem label&quot;<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot; or filesystem UUID.&quot;<br>
diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c<br>
index 04d058f55..96abfda2f 100644<br>
--- a/grub-core/normal/main.c<br>
+++ b/grub-core/normal/main.c<br>
@@ -511,7 +511,8 @@ static const char *features[] =3D {<br>
=C2=A0 =C2=A0&quot;feature_chainloader_bpb&quot;, &quot;feature_ntldr&quot;=
, &quot;feature_platform_search_hint&quot;,<br>
=C2=A0 =C2=A0&quot;feature_default_font_path&quot;, &quot;feature_all_video=
_module&quot;,<br>
=C2=A0 =C2=A0&quot;feature_menuentry_id&quot;, &quot;feature_menuentry_opti=
ons&quot;, &quot;feature_200_final&quot;,<br>
-=C2=A0 &quot;feature_nativedisk_cmd&quot;, &quot;feature_timeout_style&quo=
t;<br>
+=C2=A0 &quot;feature_nativedisk_cmd&quot;, &quot;feature_timeout_style&quo=
t;,<br>
+=C2=A0 &quot;feature_search_cryptodisk_only&quot;<br>
=C2=A0};<br>
<br>
=C2=A0GRUB_MOD_INIT(normal)<br>
diff --git a/include/grub/search.h b/include/grub/search.h<br>
index ffd2411ca..3eabaf0cc 100644<br>
--- a/include/grub/search.h<br>
+++ b/include/grub/search.h<br>
@@ -21,9 +21,10 @@<br>
<br>
=C2=A0enum search_flags<br>
=C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 SEARCH_FLAGS_NONE=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D 0,<b=
r>
-=C2=A0 =C2=A0 SEARCH_FLAGS_NO_FLOPPY=C2=A0 =C2=A0 =C2=A0=3D 1,<br>
-=C2=A0 =C2=A0 SEARCH_FLAGS_EFIDISK_ONLY=C2=A0 =3D 2<br>
+=C2=A0 =C2=A0 SEARCH_FLAGS_NONE=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=3D 0,<br>
+=C2=A0 =C2=A0 SEARCH_FLAGS_NO_FLOPPY=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D 1,<br>
+=C2=A0 =C2=A0 SEARCH_FLAGS_EFIDISK_ONLY=C2=A0 =C2=A0 =3D 2,<br>
+=C2=A0 =C2=A0 SEARCH_FLAGS_CRYPTODISK_ONLY =3D 4<br>
=C2=A0 =C2=A0};<br>
<br>
=C2=A0void grub_search_fs_file (const char *key, const char *var,<br>
-- <br>
2.11.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000061564a0634b35f19--


--===============4822458765864217066==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4822458765864217066==--

