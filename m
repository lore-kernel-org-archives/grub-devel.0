Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 75A83CED266
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 05:12:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sy2Vy-0006Tr-Mg; Tue, 08 Oct 2024 01:12:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy2Vx-0006TT-2F
 for grub-devel@gnu.org; Tue, 08 Oct 2024 01:12:05 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy2Vu-0005Ku-Ti
 for grub-devel@gnu.org; Tue, 08 Oct 2024 01:12:04 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2fac787f39fso55457591fa.2
 for <grub-devel@gnu.org>; Mon, 07 Oct 2024 22:12:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728364321; x=1728969121; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=rBFUet+OrqX3ldaG1f4tBfs4QElwoYFv1xY3vYpuv0Q=;
 b=YLd7xXhfX2XBfH18FgMjrK85b1Np7yuJEQHaeOfSai3hDnanCnl1s1EZAbu9ADLPGR
 ANGInFDukSXQ64oiYIBa4xYXzfQx3AjvfiTHJ2WdgqazwNrN9lc4pp38OSEN2trzz/UE
 +KelSOHWkUTpOG+Yp6RGjG9hCvUR4Vb+R9vbeGTKSVv6SsIzT4Qrf5t3Hf78AAl7BdOo
 8rsmIZvH1Cy5HxOL5At6U14sovahuYv7b8/RodN1HgCxkWU1bo2R9RmUdewmTngs7UZR
 TonVVxHg+KVOdlBYT4m6KqylZwv3XyVJhzttTAxb5TMFC6EFXFe0m3fT5Al1GDZexSzY
 9+0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728364321; x=1728969121;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=rBFUet+OrqX3ldaG1f4tBfs4QElwoYFv1xY3vYpuv0Q=;
 b=MELdnvxw4Hd+VaZV/1k7j9ZO7YBf/fAqAdSg2moX/z+552sCZ08kGsxSVDbFtqUICI
 1z7t/5SbK0AzUsvF2Knqh32PDSAwqadhfXa/WpddUpx7j1iMMngOTXgH/dIz85FU2B5R
 iWbUZUZBARfqoKdTNsesu1Y9UIHQ1tPtdNYZ8xjFwpPmwrIbGn2noc+Oleak9ZXlNM4f
 wqhpxyxpp/hNLs0Fl9LSSbsdhwOHn58m81eeSGbZ8/GszzJ3HQC/jVB6nr2lj7d0uF7m
 tHpI2aszWvfnQZMZLRyR1Y4gZUQ/i7+s1J4lKgMD5DQVdAw/VEdSkpe/Y7ZbqVD/uW8X
 hi9Q==
X-Gm-Message-State: AOJu0YwDQWzLyMYDV92FFfiwTxliGgvr2YOnbCji31OxraiNPr8U9pjD
 sWWtQqdB7Yo2BjXjS8VNuyYpnpy7W0sZoikS66cGbmfiKpEvV01Uj99xbxWDRcQ8FNn4ZTcYrJ1
 uqFX9A2PxLrw7au1VBr6X04mcs1w1Nw9c
X-Google-Smtp-Source: AGHT+IHgAC504iTIMmTm6e+QVENp2HGM4uO7wqpXQMEPPA/x+aXzVbFnvEZ8scLj3nNJEWVQ7ILV7VfAZnpy2opB6c4=
X-Received: by 2002:a05:651c:1549:b0:2fa:d4ef:f21e with SMTP id
 38308e7fff4ca-2faf3d9107fmr57982851fa.41.1728364320330; Mon, 07 Oct 2024
 22:12:00 -0700 (PDT)
MIME-Version: 1.0
References: <20241007182110.1408064-1-lsandova@redhat.com>
 <20241007182110.1408064-8-lsandova@redhat.com>
In-Reply-To: <20241007182110.1408064-8-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 8 Oct 2024 08:11:51 +0300
Message-ID: <CAEaD8JP_rz2mr3mdfuG03JP2_ORu=g2k_n3BqM4i1sS06QJzDA@mail.gmail.com>
Subject: Re: [PATCH v1 24/37] backtrace: Make grub_fatal() also backtrace
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22e.google.com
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
Content-Type: multipart/mixed; boundary="===============7104211383756229778=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7104211383756229778==
Content-Type: multipart/alternative; boundary="0000000000005b1ca10623f02d54"

--0000000000005b1ca10623f02d54
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This increases the core size on i386-pc needlessly. And will increase even
more when we improve backtrace command. This needs to be a hook and loaded
together with normal. Also it needs to be cpu-agnostic

Le lun. 7 oct. 2024, 21:22, Leo Sandoval <lsandova@redhat.com> a =C3=A9crit=
 :

> From: Peter Jones <pjones@redhat.com>
>
> ---
>  grub-core/Makefile.core.def     |  3 ++
>  grub-core/kern/misc.c           |  6 ++++
>  grub-core/lib/arm64/backtrace.c | 62 +++++++++++++++++++++++++++++++++
>  grub-core/lib/backtrace.c       |  2 ++
>  grub-core/lib/i386/backtrace.c  | 14 +++++++-
>  5 files changed, 86 insertions(+), 1 deletion(-)
>  create mode 100644 grub-core/lib/arm64/backtrace.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 0bffbfea9..17b581220 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -199,6 +199,9 @@ kernel =3D {
>
>    softdiv =3D lib/division.c;
>
> +  x86 =3D lib/i386/backtrace.c;
> +  x86 =3D lib/backtrace.c;
> +
>    i386 =3D kern/i386/dl.c;
>    i386_xen =3D kern/i386/dl.c;
>    i386_xen_pvh =3D kern/i386/dl.c;
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index 11037dc02..465a8e74e 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -26,6 +26,7 @@
>  #include <grub/i18n.h>
>  #include <grub/types.h>
>  #include <grub/charset.h>
> +#include <grub/backtrace.h>
>
>  union printf_arg
>  {
> @@ -1301,6 +1302,11 @@ grub_printf_fmt_check (const char *fmt, const char
> *fmt_expected)
>  void __attribute__ ((noreturn))
>  grub_abort (void)
>  {
> +#ifndef GRUB_UTIL
> +#if defined(__i386__) || defined(__x86_64__)
> +  grub_backtrace();
> +#endif
> +#endif
>    grub_printf ("\nAborted.");
>
>  #ifndef GRUB_UTIL
> diff --git a/grub-core/lib/arm64/backtrace.c
> b/grub-core/lib/arm64/backtrace.c
> new file mode 100644
> index 000000000..1079b5380
> --- /dev/null
> +++ b/grub-core/lib/arm64/backtrace.c
> @@ -0,0 +1,62 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2009  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/misc.h>
> +#include <grub/command.h>
> +#include <grub/err.h>
> +#include <grub/dl.h>
> +#include <grub/mm.h>
> +#include <grub/term.h>
> +#include <grub/backtrace.h>
> +
> +#define MAX_STACK_FRAME 102400
> +
> +void
> +grub_backtrace_pointer (int frame)
> +{
> +  while (1)
> +    {
> +      void *lp =3D __builtin_return_address (frame);
> +      if (!lp)
> +       break;
> +
> +      lp =3D __builtin_extract_return_addr (lp);
> +
> +      grub_printf ("%p: ", lp);
> +      grub_backtrace_print_address (lp);
> +      grub_printf (" (");
> +      for (i =3D 0; i < 2; i++)
> +       grub_printf ("%p,", ((void **)ptr) [i + 2]);
> +      grub_printf ("%p)\n", ((void **)ptr) [i + 2]);
> +      nptr =3D *(void **)ptr;
> +      if (nptr < ptr || (void **) nptr - (void **) ptr > MAX_STACK_FRAME
> +         || nptr =3D=3D ptr)
> +       {
> +         grub_printf ("Invalid stack frame at %p (%p)\n", ptr, nptr);
> +         break;
> +       }
> +      ptr =3D nptr;
> +    }
> +}
> +
> +void
> +grub_backtrace (void)
> +{
> +  grub_backtrace_pointer (1);
> +}
> +
> diff --git a/grub-core/lib/backtrace.c b/grub-core/lib/backtrace.c
> index 825a8800e..c0ad6ab8b 100644
> --- a/grub-core/lib/backtrace.c
> +++ b/grub-core/lib/backtrace.c
> @@ -29,6 +29,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  void
>  grub_backtrace_print_address (void *addr)
>  {
> +#ifndef GRUB_UTIL
>    grub_dl_t mod;
>
>    FOR_DL_MODULES (mod)
> @@ -44,6 +45,7 @@ grub_backtrace_print_address (void *addr)
>         }
>    }
>
> +#endif
>    grub_printf ("%p", addr);
>  }
>
> diff --git a/grub-core/lib/i386/backtrace.c
> b/grub-core/lib/i386/backtrace.c
> index c3e03c727..c67273db3 100644
> --- a/grub-core/lib/i386/backtrace.c
> +++ b/grub-core/lib/i386/backtrace.c
> @@ -15,11 +15,23 @@
>   *  You should have received a copy of the GNU General Public License
>   *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>   */
> +#include <config.h>
> +#ifdef GRUB_UTIL
> +#define REALLY_GRUB_UTIL GRUB_UTIL
> +#undef GRUB_UTIL
> +#endif
> +
> +#include <grub/symbol.h>
> +#include <grub/dl.h>
> +
> +#ifdef REALLY_GRUB_UTIL
> +#define GRUB_UTIL REALLY_GRUB_UTIL
> +#undef REALLY_GRUB_UTIL
> +#endif
>
>  #include <grub/misc.h>
>  #include <grub/command.h>
>  #include <grub/err.h>
> -#include <grub/dl.h>
>  #include <grub/mm.h>
>  #include <grub/term.h>
>  #include <grub/backtrace.h>
> --
> 2.46.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000005b1ca10623f02d54
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">This increases the core size on i386-pc needlessly. And w=
ill increase even more when we improve backtrace command. This needs to be =
a hook and loaded together with normal. Also it needs to be cpu-agnostic</d=
iv><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le =
lun. 7 oct. 2024, 21:22, Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat=
.com">lsandova@redhat.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex">From: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.co=
m" target=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
<br>
---<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0|=C2=A0 3 ++<br>
=C2=A0grub-core/kern/misc.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0=
 6 ++++<br>
=C2=A0grub-core/lib/arm64/backtrace.c | 62 ++++++++++++++++++++++++++++++++=
+<br>
=C2=A0grub-core/lib/backtrace.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 2 ++<br>
=C2=A0grub-core/lib/i386/backtrace.c=C2=A0 | 14 +++++++-<br>
=C2=A05 files changed, 86 insertions(+), 1 deletion(-)<br>
=C2=A0create mode 100644 grub-core/lib/arm64/backtrace.c<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 0bffbfea9..17b581220 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -199,6 +199,9 @@ kernel =3D {<br>
<br>
=C2=A0 =C2=A0softdiv =3D lib/division.c;<br>
<br>
+=C2=A0 x86 =3D lib/i386/backtrace.c;<br>
+=C2=A0 x86 =3D lib/backtrace.c;<br>
+<br>
=C2=A0 =C2=A0i386 =3D kern/i386/dl.c;<br>
=C2=A0 =C2=A0i386_xen =3D kern/i386/dl.c;<br>
=C2=A0 =C2=A0i386_xen_pvh =3D kern/i386/dl.c;<br>
diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c<br>
index 11037dc02..465a8e74e 100644<br>
--- a/grub-core/kern/misc.c<br>
+++ b/grub-core/kern/misc.c<br>
@@ -26,6 +26,7 @@<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
=C2=A0#include &lt;grub/charset.h&gt;<br>
+#include &lt;grub/backtrace.h&gt;<br>
<br>
=C2=A0union printf_arg<br>
=C2=A0{<br>
@@ -1301,6 +1302,11 @@ grub_printf_fmt_check (const char *fmt, const char *=
fmt_expected)<br>
=C2=A0void __attribute__ ((noreturn))<br>
=C2=A0grub_abort (void)<br>
=C2=A0{<br>
+#ifndef GRUB_UTIL<br>
+#if defined(__i386__) || defined(__x86_64__)<br>
+=C2=A0 grub_backtrace();<br>
+#endif<br>
+#endif<br>
=C2=A0 =C2=A0grub_printf (&quot;\nAborted.&quot;);<br>
<br>
=C2=A0#ifndef GRUB_UTIL<br>
diff --git a/grub-core/lib/arm64/backtrace.c b/grub-core/lib/arm64/backtrac=
e.c<br>
new file mode 100644<br>
index 000000000..1079b5380<br>
--- /dev/null<br>
+++ b/grub-core/lib/arm64/backtrace.c<br>
@@ -0,0 +1,62 @@<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2009=C2=A0 Free Software Foundation, Inc.<br>
+ *<br>
+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
+ *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
+ *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
+ *=C2=A0 (at your option) any later version.<br>
+ *<br>
+ *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
+ *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
+ *=C2=A0 GNU General Public License for more details.<br>
+ *<br>
+ *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
+ *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
+ */<br>
+<br>
+#include &lt;grub/misc.h&gt;<br>
+#include &lt;grub/command.h&gt;<br>
+#include &lt;grub/err.h&gt;<br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/mm.h&gt;<br>
+#include &lt;grub/term.h&gt;<br>
+#include &lt;grub/backtrace.h&gt;<br>
+<br>
+#define MAX_STACK_FRAME 102400<br>
+<br>
+void<br>
+grub_backtrace_pointer (int frame)<br>
+{<br>
+=C2=A0 while (1)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 void *lp =3D __builtin_return_address (frame);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!lp)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 lp =3D __builtin_extract_return_addr (lp);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;%p: &quot;, lp);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_backtrace_print_address (lp);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_printf (&quot; (&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; i &lt; 2; i++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf (&quot;%p,&quot;, ((void **)ptr) [i=
 + 2]);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;%p)\n&quot;, ((void **)ptr) [i + 2=
]);<br>
+=C2=A0 =C2=A0 =C2=A0 nptr =3D *(void **)ptr;<br>
+=C2=A0 =C2=A0 =C2=A0 if (nptr &lt; ptr || (void **) nptr - (void **) ptr &=
gt; MAX_STACK_FRAME<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|| nptr =3D=3D ptr)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf (&quot;Invalid stack frame a=
t %p (%p)\n&quot;, ptr, nptr);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 ptr =3D nptr;<br>
+=C2=A0 =C2=A0 }<br>
+}<br>
+<br>
+void<br>
+grub_backtrace (void)<br>
+{<br>
+=C2=A0 grub_backtrace_pointer (1);<br>
+}<br>
+<br>
diff --git a/grub-core/lib/backtrace.c b/grub-core/lib/backtrace.c<br>
index 825a8800e..c0ad6ab8b 100644<br>
--- a/grub-core/lib/backtrace.c<br>
+++ b/grub-core/lib/backtrace.c<br>
@@ -29,6 +29,7 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
=C2=A0void<br>
=C2=A0grub_backtrace_print_address (void *addr)<br>
=C2=A0{<br>
+#ifndef GRUB_UTIL<br>
=C2=A0 =C2=A0grub_dl_t mod;<br>
<br>
=C2=A0 =C2=A0FOR_DL_MODULES (mod)<br>
@@ -44,6 +45,7 @@ grub_backtrace_print_address (void *addr)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0}<br>
<br>
+#endif<br>
=C2=A0 =C2=A0grub_printf (&quot;%p&quot;, addr);<br>
=C2=A0}<br>
<br>
diff --git a/grub-core/lib/i386/backtrace.c b/grub-core/lib/i386/backtrace.=
c<br>
index c3e03c727..c67273db3 100644<br>
--- a/grub-core/lib/i386/backtrace.c<br>
+++ b/grub-core/lib/i386/backtrace.c<br>
@@ -15,11 +15,23 @@<br>
=C2=A0 *=C2=A0 You should have received a copy of the GNU General Public Li=
cense<br>
=C2=A0 *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www=
.gnu.org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://=
www.gnu.org/licenses/</a>&gt;.<br>
=C2=A0 */<br>
+#include &lt;config.h&gt;<br>
+#ifdef GRUB_UTIL<br>
+#define REALLY_GRUB_UTIL GRUB_UTIL<br>
+#undef GRUB_UTIL<br>
+#endif<br>
+<br>
+#include &lt;grub/symbol.h&gt;<br>
+#include &lt;grub/dl.h&gt;<br>
+<br>
+#ifdef REALLY_GRUB_UTIL<br>
+#define GRUB_UTIL REALLY_GRUB_UTIL<br>
+#undef REALLY_GRUB_UTIL<br>
+#endif<br>
<br>
=C2=A0#include &lt;grub/misc.h&gt;<br>
=C2=A0#include &lt;grub/command.h&gt;<br>
=C2=A0#include &lt;grub/err.h&gt;<br>
-#include &lt;grub/dl.h&gt;<br>
=C2=A0#include &lt;grub/mm.h&gt;<br>
=C2=A0#include &lt;grub/term.h&gt;<br>
=C2=A0#include &lt;grub/backtrace.h&gt;<br>
-- <br>
2.46.2<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000005b1ca10623f02d54--


--===============7104211383756229778==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7104211383756229778==--

