Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 033A0CAC5A5
	for <grub-devel@archiver.kernel.org>; Wed, 24 Sep 2025 19:56:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v1Var-0005g7-PL; Wed, 24 Sep 2025 15:56:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1v1Van-0005f8-6h
 for grub-devel@gnu.org; Wed, 24 Sep 2025 15:55:57 -0400
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1v1VaS-0006JN-8x
 for grub-devel@gnu.org; Wed, 24 Sep 2025 15:55:56 -0400
Received: by mail-lf1-x133.google.com with SMTP id
 2adb3069b0e04-57bb7ee3142so174164e87.0
 for <grub-devel@gnu.org>; Wed, 24 Sep 2025 12:55:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1758743723; x=1759348523; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=PwXh8AqbB46WEBMsivEPa1x35YEtaLXUXpc0dc4WNE8=;
 b=TKbS9RDRX34VtJLYCs3FZUlMzfTGT/wRM7UFl+PCg4XbupSQs0vXzGEMg3okWPLFme
 u+iN/MnVL8RKOnl/+LRb1cs/dG0bNFYG1A0GaUlS7psTLhRJwkDdCq2e2/5Y4LRhfKex
 6GIQ5kTl2FxolmO82rWNI0KwQAn1X3NrdaoDp9/FNM0UtBiUTJ3bfA2Y2frFds5J3PA9
 Ts3KxKeDctDZXbRvRMh/AOIEhPIaNl5fh/+uXr+1GaNpdKwnVM/XvvLUIkwuGinXuU8M
 6qltku3z3OFUmmv0JkRe89iAZdsQtHq+1V5SvYNCJSzQ6pbcPAOdhHowks/DwsfZ44rY
 EtMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758743723; x=1759348523;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=PwXh8AqbB46WEBMsivEPa1x35YEtaLXUXpc0dc4WNE8=;
 b=MeBjvArnw0plRrSg4iz+iuLs/wurW51jjOMPrTtcbcnIuoE/HwSsG7GbZTHflYyrsz
 cI1sbPBHq+wzOvScMZLhqzJGftbBAdChNR+2hQK/CoUJHEtIjDacOdmzLigboVlZfeCb
 eXWh2REu5gDLfUZv26oIaoL0tv6uUlp8nou5s3AH6hb8CCpCh2Diy3a261oE2Ccnc+VE
 D9/E2AqxJzgmuFv9309kmbFPnrPb6jso4Gy4bkH+Lg2NOnTieuy+vjxgJIgpfZGcu261
 VBE1meTBK2ov4YfGNHgcTz9Q/xE0aZX+cBcJxT6o1qyjed6L73UJQAJpnsZ4vPSODonw
 u7BA==
X-Gm-Message-State: AOJu0YxSRh3vUVAxL0HUiXuMyd1gSUO9AhV6BaYBeBl5NK+c5flnM8o0
 rMYr0qV2/s66nCDSiSBQ1/qAsgNWcpFLD8JGKS3WgS8mgRmdlz4geLe4a9u55VsFZTR5Xpdkb1I
 x0eesTCgvLjX49PL9pnt0dWQOBIS8RpCyyg==
X-Gm-Gg: ASbGncv4EB1RPEZrNmTEziVnvgu5hwsQjIO03pxMceKfSrL/SD+037EgK/kThiKSqJk
 19aoxRZH76PrTJk/yAeD2Cmx48WhN7cPaBgiZ/XFxjUWKk+pfX+yENlj9ZXiYjpbMj6kdy+vlQN
 9svP8YEpAgj026ARgxf8Gil6dTvPucS8lXUwfWGsg1OEcY1tQs9HXaCiqBlI+di5mXfYrq+yRlz
 G0qL/KjCMH4FWHDpvU=
X-Google-Smtp-Source: AGHT+IGjzXmAoL1DJpxJoplpwWZZC3LvUh8nTZ40m+nxqWtx0RfKnicCdHTEToiCxgUFnuqtIn8lR0FBIoXaffyVD5M=
X-Received: by 2002:a05:651c:1545:b0:36b:ce19:d853 with SMTP id
 38308e7fff4ca-36f7ff20073mr1914431fa.45.1758743722927; Wed, 24 Sep 2025
 12:55:22 -0700 (PDT)
MIME-Version: 1.0
References: <20250923233332.2748851-1-lsandova@redhat.com>
In-Reply-To: <20250923233332.2748851-1-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 24 Sep 2025 22:55:11 +0300
X-Gm-Features: AS18NWBdP_JYUGqyenlkLtrjd1J8fVeUtOrsBX20aB_cN_pjjvWRRajirm2NX_U
Message-ID: <CAEaD8JPUwQq_Cs9R0AmBe2Y-BUdx9wuWRHC87CqJv728HmLQ6Q@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] Make grub_error() more verbose
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::133;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x133.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2184398426914497914=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2184398426914497914==
Content-Type: multipart/alternative; boundary="000000000000db2d1d063f916e17"

--000000000000db2d1d063f916e17
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

What is the influence on core.img size on i386-pc? Are we still within our
promises for supporting 31K gaps with simple config?

Regards
Vladimir 'phcoder' Serbinenko

Le mer. 24 sept. 2025, 02:34, Leo Sandoval via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> From: Peter Jones <pjones@redhat.com>
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> ---
>  grub-core/kern/err.c | 13 +++++++++++--
>  include/grub/err.h   |  8 ++++++--
>  2 files changed, 17 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/kern/err.c b/grub-core/kern/err.c
> index 53c734de70..aebfe0cf83 100644
> --- a/grub-core/kern/err.c
> +++ b/grub-core/kern/err.c
> @@ -33,15 +33,24 @@ static struct grub_error_saved
> grub_error_stack_items[GRUB_ERROR_STACK_SIZE];
>  static int grub_error_stack_pos;
>  static int grub_error_stack_assert;
>
> +#ifdef grub_error
> +#undef grub_error
> +#endif
> +
>  grub_err_t
> -grub_error (grub_err_t n, const char *fmt, ...)
> +grub_error (grub_err_t n, const char *file, const int line, const char
> *fmt, ...)
>  {
>    va_list ap;
> +  int m;
>
>    grub_errno =3D n;
>
> +  m =3D grub_snprintf (grub_errmsg, sizeof (grub_errmsg), "%s:%d:", file=
,
> line);
> +  if (m < 0)
> +    m =3D 0;
> +
>    va_start (ap, fmt);
> -  grub_vsnprintf (grub_errmsg, sizeof (grub_errmsg), _(fmt), ap);
> +  grub_vsnprintf (grub_errmsg + m, sizeof (grub_errmsg) - m, _(fmt), ap)=
;
>    va_end (ap);
>
>    return n;
> diff --git a/include/grub/err.h b/include/grub/err.h
> index 202fa8a7ae..7530f58b29 100644
> --- a/include/grub/err.h
> +++ b/include/grub/err.h
> @@ -88,8 +88,12 @@ struct grub_error_saved
>  extern grub_err_t EXPORT_VAR(grub_errno);
>  extern char EXPORT_VAR(grub_errmsg)[GRUB_MAX_ERRMSG];
>
> -grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *fmt, ...)
> -    __attribute__ ((format (GNU_PRINTF, 2, 3)));
> +grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *file, cons=
t
> int line, const char *fmt, ...)
> +       __attribute__ ((format (GNU_PRINTF, 4, 5)));
> +
> +#define grub_error(n, fmt, ...) grub_error (n, __FILE__, __LINE__, fmt,
> ##__VA_ARGS__)
> +
> +
>  void EXPORT_FUNC(grub_fatal) (const char *fmt, ...) __attribute__
> ((noreturn));
>  void EXPORT_FUNC(grub_error_push) (void);
>  int EXPORT_FUNC(grub_error_pop) (void);
> --
> 2.50.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000db2d1d063f916e17
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>What is the influence on core.img size on i386-pc? A=
re we still within our promises for supporting 31K gaps with simple config?=
</div><div><br></div><div data-smartmail=3D"gmail_signature">Regards<br>Vla=
dimir &#39;phcoder&#39; Serbinenko<br></div></div><br><div class=3D"gmail_q=
uote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 2=
4 sept. 2025, 02:34, Leo Sandoval via Grub-devel &lt;<a href=3D"mailto:grub=
-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">From: Peter Jones &lt;<a href=3D"mailto:pjones@=
redhat.com" target=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<=
br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=
=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/err.c | 13 +++++++++++--<br>
=C2=A0include/grub/err.h=C2=A0 =C2=A0|=C2=A0 8 ++++++--<br>
=C2=A02 files changed, 17 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/kern/err.c b/grub-core/kern/err.c<br>
index 53c734de70..aebfe0cf83 100644<br>
--- a/grub-core/kern/err.c<br>
+++ b/grub-core/kern/err.c<br>
@@ -33,15 +33,24 @@ static struct grub_error_saved grub_error_stack_items[G=
RUB_ERROR_STACK_SIZE];<br>
=C2=A0static int grub_error_stack_pos;<br>
=C2=A0static int grub_error_stack_assert;<br>
<br>
+#ifdef grub_error<br>
+#undef grub_error<br>
+#endif<br>
+<br>
=C2=A0grub_err_t<br>
-grub_error (grub_err_t n, const char *fmt, ...)<br>
+grub_error (grub_err_t n, const char *file, const int line, const char *fm=
t, ...)<br>
=C2=A0{<br>
=C2=A0 =C2=A0va_list ap;<br>
+=C2=A0 int m;<br>
<br>
=C2=A0 =C2=A0grub_errno =3D n;<br>
<br>
+=C2=A0 m =3D grub_snprintf (grub_errmsg, sizeof (grub_errmsg), &quot;%s:%d=
:&quot;, file, line);<br>
+=C2=A0 if (m &lt; 0)<br>
+=C2=A0 =C2=A0 m =3D 0;<br>
+<br>
=C2=A0 =C2=A0va_start (ap, fmt);<br>
-=C2=A0 grub_vsnprintf (grub_errmsg, sizeof (grub_errmsg), _(fmt), ap);<br>
+=C2=A0 grub_vsnprintf (grub_errmsg + m, sizeof (grub_errmsg) - m, _(fmt), =
ap);<br>
=C2=A0 =C2=A0va_end (ap);<br>
<br>
=C2=A0 =C2=A0return n;<br>
diff --git a/include/grub/err.h b/include/grub/err.h<br>
index 202fa8a7ae..7530f58b29 100644<br>
--- a/include/grub/err.h<br>
+++ b/include/grub/err.h<br>
@@ -88,8 +88,12 @@ struct grub_error_saved<br>
=C2=A0extern grub_err_t EXPORT_VAR(grub_errno);<br>
=C2=A0extern char EXPORT_VAR(grub_errmsg)[GRUB_MAX_ERRMSG];<br>
<br>
-grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *fmt, ...)<br=
>
-=C2=A0 =C2=A0 __attribute__ ((format (GNU_PRINTF, 2, 3)));<br>
+grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *file, const =
int line, const char *fmt, ...)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0__attribute__ ((format (GNU_PRINTF, 4, 5)));<br=
>
+<br>
+#define grub_error(n, fmt, ...) grub_error (n, __FILE__, __LINE__, fmt, ##=
__VA_ARGS__)<br>
+<br>
+<br>
=C2=A0void EXPORT_FUNC(grub_fatal) (const char *fmt, ...) __attribute__ ((n=
oreturn));<br>
=C2=A0void EXPORT_FUNC(grub_error_push) (void);<br>
=C2=A0int EXPORT_FUNC(grub_error_pop) (void);<br>
-- <br>
2.50.1<br>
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

--000000000000db2d1d063f916e17--


--===============2184398426914497914==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2184398426914497914==--

