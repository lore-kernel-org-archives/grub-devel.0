Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2EC99C369AB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 15:29:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4iCw-0004g5-Db; Tue, 15 Apr 2025 11:28:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4iCt-0004fl-NJ
 for grub-devel@gnu.org; Tue, 15 Apr 2025 11:28:15 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4iCr-0005jS-JZ
 for grub-devel@gnu.org; Tue, 15 Apr 2025 11:28:15 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-30db2c2c609so61505871fa.3
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 08:28:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744730891; x=1745335691; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=yjHmoUEjfNHhXlk6JXWgot/vF4570Nc9J8G50KZvAeM=;
 b=XV6gnG6u1qdxZJJwPwC0RD/oaKLmfBXulncTNIi9x227flGh2VYFa4XCUOjgtrAm6l
 iuWJGz0mScxOpDzKyXrArqoZgaO8PB8NXto1tB3JAbSq6FL34jTTKBr85Hky8qCAehhF
 mtLX5LGbDtI1gfUYB/HeONlZhgxLdG4SUfi9q+uJqD1FYh3RrXosqc/f7efon0/FR9z6
 W29J4bXz8gE1CNxa0w//lfpWeqNiL8g22yYUvq6XdWWm9wrtAY16cM7RF8Ol8p+hPskY
 9+JATpnfl3lmCeqhJ/vSUY8q71x8MnzSpXpBALhS6RN2UZtpyrFvKsVezUESjuNnfafm
 JAFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744730891; x=1745335691;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=yjHmoUEjfNHhXlk6JXWgot/vF4570Nc9J8G50KZvAeM=;
 b=Z0ny9/g0fX8HwkCz+B4+KDqnfJt3dYGrbxAmwfjn5NPMmswFEoO+2CTV5YQSJ7Kk8D
 DLsreK1dhqPwbHW7moIdbf5WrOQxMnVJTiB7S5bpuRNculStaFelxBa5IV/3esAsS6BZ
 w/oOI8ymHhxoiQTJwGn7qjs62RxYOrHsX1Q7oQ089bG4L+uudMiTQZNf0vih3qg1nzmr
 GSyb9ZvNeYe81aIm1VEQHAciXsVauhNQewpzhHengMWzr8sXWHKF9Gs1lEDP74Ab37hV
 hA54zboMmu1KedzxHl7V2fzpitEBVxb5L6DIfDeM9MkuFNTqX00Tru/LzczuYI40etJi
 NLeA==
X-Gm-Message-State: AOJu0Yxq4s0ge263EryWVfsCbiFcUXaBVf3/MXFuL8pxdrKQWJPEhNsV
 sTuoJxx0hPUHUkD4bCq5yIwx36BfKahOeGAQUC01p5rbEepjruFpdyCUJpgJfTcFJNcKH/fyAgn
 ZVR+IEa3nqQTel89rCAENGzoP0C1CYwpy
X-Gm-Gg: ASbGnctK33zSsdhaJH/OhMYpmo08tl7LZCB+SU/D0lGRZOnDtnIaXCLIjHEbeTx6uD8
 mn85dseTaXT2hYexT5BDrMXZWBZBPCBoR/rdZuvaDl3SAgGJa/rsiymCQdTCjHH/PCkB/TAomUN
 ufm2nTElRVoCohp84rCzw0yLY=
X-Google-Smtp-Source: AGHT+IHvtMEZBeY22GSpRmrLclBTx9t0GKqDfSb8cU3Z7KEZhu/3i5jkPu15ZahfA7TroxihgDoZQuLTpw7ZJ8zKdRo=
X-Received: by 2002:a2e:b88d:0:b0:30b:f775:baf5 with SMTP id
 38308e7fff4ca-3104951e934mr53771271fa.0.1744730890349; Tue, 15 Apr 2025
 08:28:10 -0700 (PDT)
MIME-Version: 1.0
References: <20250411220105.311277-1-lsandova@redhat.com>
In-Reply-To: <20250411220105.311277-1-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 15 Apr 2025 18:27:59 +0300
X-Gm-Features: ATxdqUEz283ogfiNW2aHsfX-ufY5Lzk_YXChZSqMBAAcGxKBiWchj2lNned4YMI
Message-ID: <CAEaD8JOm542Uf=XsZsgN2YabL2nD+i3CHoDpgaBCeKZ7m-O6Lg@mail.gmail.com>
Subject: Re: [PATCH 1/2] Include function name on debug traces
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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
Content-Type: multipart/mixed; boundary="===============6694333975067696740=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6694333975067696740==
Content-Type: multipart/alternative; boundary="000000000000f2b3470632d2d021"

--000000000000f2b3470632d2d021
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

What is the code size increase on i386-pc? Did you test it? This is likely
to result in a big one

Regards
Vladimir 'phcoder' Serbinenko

Le sam. 12 avr. 2025, 01:03, Leo Sandoval via Grub-devel <grub-devel@gnu.or=
g>
a =C3=A9crit :

> Together with the line number, the debug trace with the function name
> provides a bit more context and could be useful when inspecting log.
>
> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
> ---
>  grub-core/kern/misc.c | 4 ++--
>  include/grub/misc.h   | 5 +++--
>  2 files changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index 2b79223935..90c71d7cea 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -231,14 +231,14 @@ grub_debug_enabled (const char * condition)
>  }
>
>  void
> -grub_real_dprintf (const char *file, const int line, const char
> *condition,
> +grub_real_dprintf (const char *file, const char *function, const int
> line, const char *condition,
>                    const char *fmt, ...)
>  {
>    va_list args;
>
>    if (grub_debug_enabled (condition))
>      {
> -      grub_printf ("%s:%d:%s: ", file, line, condition);
> +      grub_printf ("%s:%s:%d:%s: ", file, function, line, condition);
>        va_start (args, fmt);
>        grub_vprintf (fmt, args);
>        va_end (args);
> diff --git a/include/grub/misc.h b/include/grub/misc.h
> index e087e7b3e8..881af5ca98 100644
> --- a/include/grub/misc.h
> +++ b/include/grub/misc.h
> @@ -35,7 +35,7 @@
>  #define ARRAY_SIZE(array) (sizeof (array) / sizeof (array[0]))
>  #define COMPILE_TIME_ASSERT(cond) switch (0) { case 1: case !(cond): ; }
>
> -#define grub_dprintf(condition, ...) grub_real_dprintf(GRUB_FILE,
> __LINE__, condition, __VA_ARGS__)
> +#define grub_dprintf(condition, ...) grub_real_dprintf(GRUB_FILE,
> __FUNCTION__, __LINE__, condition, __VA_ARGS__)
>
>  void *EXPORT_FUNC(grub_memmove) (void *dest, const void *src, grub_size_=
t
> n);
>  char *EXPORT_FUNC(grub_strcpy) (char *dest, const char *src);
> @@ -410,9 +410,10 @@ grub_puts (const char *s)
>  int EXPORT_FUNC(grub_puts_) (const char *s);
>  int EXPORT_FUNC(grub_debug_enabled) (const char *condition);
>  void EXPORT_FUNC(grub_real_dprintf) (const char *file,
> +                                     const int function,
>                                       const int line,
>                                       const char *condition,
> -                                     const char *fmt, ...) __attribute__
> ((format (GNU_PRINTF, 4, 5)));
> +                                     const char *fmt, ...) __attribute__
> ((format (GNU_PRINTF, 5, 6)));
>  int EXPORT_FUNC(grub_printf) (const char *fmt, ...) __attribute__
> ((format (GNU_PRINTF, 1, 2)));
>  int EXPORT_FUNC(grub_printf_) (const char *fmt, ...) __attribute__
> ((format (GNU_PRINTF, 1, 2)));
>  int EXPORT_FUNC(grub_vprintf) (const char *fmt, va_list args);
> --
> 2.48.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000f2b3470632d2d021
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>What is the code size increase on i386-pc? Did you t=
est it? This is likely to result in a big one</div><div><br></div><div data=
-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbin=
enko<br></div></div><br><div class=3D"gmail_quote gmail_quote_container"><d=
iv dir=3D"ltr" class=3D"gmail_attr">Le sam. 12 avr. 2025, 01:03, Leo Sandov=
al via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.=
org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Tog=
ether with the line number, the debug trace with the function name<br>
provides a bit more context and could be useful when inspecting log.<br>
<br>
Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" targ=
et=3D"_blank" rel=3D"noreferrer">lsandova@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/misc.c | 4 ++--<br>
=C2=A0include/grub/misc.h=C2=A0 =C2=A0| 5 +++--<br>
=C2=A02 files changed, 5 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c<br>
index 2b79223935..90c71d7cea 100644<br>
--- a/grub-core/kern/misc.c<br>
+++ b/grub-core/kern/misc.c<br>
@@ -231,14 +231,14 @@ grub_debug_enabled (const char * condition)<br>
=C2=A0}<br>
<br>
=C2=A0void<br>
-grub_real_dprintf (const char *file, const int line, const char *condition=
,<br>
+grub_real_dprintf (const char *file, const char *function, const int line,=
 const char *condition,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const =
char *fmt, ...)<br>
=C2=A0{<br>
=C2=A0 =C2=A0va_list args;<br>
<br>
=C2=A0 =C2=A0if (grub_debug_enabled (condition))<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;%s:%d:%s: &quot;, file, line, cond=
ition);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;%s:%s:%d:%s: &quot;, file, functio=
n, line, condition);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0va_start (args, fmt);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_vprintf (fmt, args);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0va_end (args);<br>
diff --git a/include/grub/misc.h b/include/grub/misc.h<br>
index e087e7b3e8..881af5ca98 100644<br>
--- a/include/grub/misc.h<br>
+++ b/include/grub/misc.h<br>
@@ -35,7 +35,7 @@<br>
=C2=A0#define ARRAY_SIZE(array) (sizeof (array) / sizeof (array[0]))<br>
=C2=A0#define COMPILE_TIME_ASSERT(cond) switch (0) { case 1: case !(cond): =
; }<br>
<br>
-#define grub_dprintf(condition, ...) grub_real_dprintf(GRUB_FILE, __LINE__=
, condition, __VA_ARGS__)<br>
+#define grub_dprintf(condition, ...) grub_real_dprintf(GRUB_FILE, __FUNCTI=
ON__, __LINE__, condition, __VA_ARGS__)<br>
<br>
=C2=A0void *EXPORT_FUNC(grub_memmove) (void *dest, const void *src, grub_si=
ze_t n);<br>
=C2=A0char *EXPORT_FUNC(grub_strcpy) (char *dest, const char *src);<br>
@@ -410,9 +410,10 @@ grub_puts (const char *s)<br>
=C2=A0int EXPORT_FUNC(grub_puts_) (const char *s);<br>
=C2=A0int EXPORT_FUNC(grub_debug_enabled) (const char *condition);<br>
=C2=A0void EXPORT_FUNC(grub_real_dprintf) (const char *file,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const int functi=
on,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const int line,=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *con=
dition,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *fmt,=
 ...) __attribute__ ((format (GNU_PRINTF, 4, 5)));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *fmt,=
 ...) __attribute__ ((format (GNU_PRINTF, 5, 6)));<br>
=C2=A0int EXPORT_FUNC(grub_printf) (const char *fmt, ...) __attribute__ ((f=
ormat (GNU_PRINTF, 1, 2)));<br>
=C2=A0int EXPORT_FUNC(grub_printf_) (const char *fmt, ...) __attribute__ ((=
format (GNU_PRINTF, 1, 2)));<br>
=C2=A0int EXPORT_FUNC(grub_vprintf) (const char *fmt, va_list args);<br>
-- <br>
2.48.1<br>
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

--000000000000f2b3470632d2d021--


--===============6694333975067696740==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6694333975067696740==--

