Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CAE7CEE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:49:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZFh-0004tY-Ny; Tue, 22 Aug 2023 17:49:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZFg-0004tN-Ja
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:49:28 -0400
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZFe-0003bt-2g
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:49:28 -0400
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-3fed963273cso24919795e9.1
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 14:49:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692740964; x=1693345764;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=x1c4ZDZPR8ObVM5fUYNm3rSPEWV05Y5NKpavJ7N5xMQ=;
 b=Nen6KcUMsPgBnuYTnVuJOQZabbC5MTh7rYGy4x/XEXsxUiZZur6elJJcx4U/1f1Nvb
 9SlvvA9IVEcWoDH5U+YENwLB009hm+ZUb5Gk3uBQwGW6qRxmurrJa6PXnmDxEusnQJeU
 ksIqdit6GA463NAW/GiLL91hKK4jwylYmO9rk/PqkIktwHDiudmupFGspJiOhpl2xgOe
 KAa+45m3UMM8HiyDpWvlJaukeXoyOHTTSF2ML9HJAOf2j4g7B+QMXMsn/7ky2ZZwboJ3
 tgMXvYcHnbNNW9aZfN+3YzzbSACCtZ+W895DHiamZsr445mnKAH5IJEHibExctpEbaFE
 CjKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692740964; x=1693345764;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=x1c4ZDZPR8ObVM5fUYNm3rSPEWV05Y5NKpavJ7N5xMQ=;
 b=fXbcbbqAsAW7/8i+Z0DJBaCK+5QZlo9IsWz1RPwb53yo/UMBHg529pEgalF4BJE3TV
 NltPsDhJa3TxPOchc0310vXjV2LptxGm2u7dwZJmZRpeBirNv8W9zP6cqAdygsmyLwUx
 9Zxm6U/m8tfFKRFf42br2KdVUZ+sF3NEYtRRZFKkfuvFnz6qTjzosz+fmQ/j9RB5DTYb
 PvplBUQmivBDTLEK7h9w5JkZ/yI8YcJ3ciAjd1Ya/Tno8BbTeU/fmh2JBTZI6mw68vER
 dd4YyIgoeA8jnmyPfXnh1DBt/7QmzxI0wVAhI+3fIthlJ5awNKpSafdutaS/NbRjD89K
 dANw==
X-Gm-Message-State: AOJu0YzTD716rjBNAscQIaq3ciesx/+ODcHzk99/99mkZno/3iFI1Ad+
 FS9LCDWp+qQxKMktxqz55dT3VFLJENw1M5ijop+Zn3NBSKrHqA==
X-Google-Smtp-Source: AGHT+IGRVYGy81xiAYx/Zt5HFIGDhSINdm+4OBPJ/0CW4Y5080jnEp5XVo8y/cwXXOPZ4ns/F6DQ16bkCzaDjTqoc3U=
X-Received: by 2002:a7b:c4c9:0:b0:3fb:416d:7324 with SMTP id
 g9-20020a7bc4c9000000b003fb416d7324mr8648207wmk.6.1692740963777; Tue, 22 Aug
 2023 14:49:23 -0700 (PDT)
MIME-Version: 1.0
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-16-vitaly.kuzmichev@rtsoft.de>
In-Reply-To: <20230822213924.183321-16-vitaly.kuzmichev@rtsoft.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 22 Aug 2023 23:49:04 +0200
Message-ID: <CAEaD8JNc+ijcXPhqrUFMjpm971yXZRwCP-Ygvgh7H8EjkBxZkQ@mail.gmail.com>
Subject: Re: [PATCH v5 15/16] fs/iso9660: Simplify to use
 grub_utf16_to_utf8_alloc()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32d.google.com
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
Content-Type: multipart/mixed; boundary="===============5759926288670529592=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5759926288670529592==
Content-Type: multipart/alternative; boundary="000000000000d7c185060389f76a"

--000000000000d7c185060389f76a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Maybe change all call sites and eliminate this function altogether?

Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft=
.de>
a =C3=A9crit :

> Transform grub_iso9660_convert_string() function to use
> grub_utf16_to_utf8_alloc() helper function to convert file names and
> volume name from UTF-16 to UTF-8.
>
> Signed-off-by: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
> ---
>  grub-core/fs/iso9660.c | 15 +--------------
>  1 file changed, 1 insertion(+), 14 deletions(-)
>
> diff --git a/grub-core/fs/iso9660.c b/grub-core/fs/iso9660.c
> index 5eb6c1a0a..d2ea397ee 100644
> --- a/grub-core/fs/iso9660.c
> +++ b/grub-core/fs/iso9660.c
> @@ -376,20 +376,7 @@ grub_iso9660_susp_iterate (grub_fshelp_node_t node,
> grub_off_t off,
>  static char *
>  grub_iso9660_convert_string (grub_uint8_t *us, int len)
>  {
> -  char *p;
> -  int i;
> -  grub_uint16_t t[MAX_NAMELEN / 2 + 1];
> -
> -  p =3D grub_calloc (len, GRUB_MAX_UTF8_PER_UTF16 + 1);
> -  if (! p)
> -    return NULL;
> -
> -  for (i=3D0; i<len; i++)
> -    t[i] =3D grub_be_to_cpu16 (grub_get_unaligned16 (us + 2 * i));
> -
> -  *grub_utf16_to_utf8 ((grub_uint8_t *) p, t, len, UTF16_CPU) =3D '\0';
> -
> -  return p;
> +  return (char *) grub_utf16_to_utf8_alloc (us, len, UTF16_BE);
>  }
>
>  static grub_err_t
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d7c185060389f76a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Maybe change all call sites and eliminate this function a=
ltogether?</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gm=
ail_attr">Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev &lt;<a href=3D=
"mailto:vitaly.kuzmichev@rtsoft.de">vitaly.kuzmichev@rtsoft.de</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Transform grub_is=
o9660_convert_string() function to use<br>
grub_utf16_to_utf8_alloc() helper function to convert file names and<br>
volume name from UTF-16 to UTF-8.<br>
<br>
Signed-off-by: Vitaly Kuzmichev &lt;<a href=3D"mailto:vitaly.kuzmichev@rtso=
ft.de" target=3D"_blank" rel=3D"noreferrer">vitaly.kuzmichev@rtsoft.de</a>&=
gt;<br>
---<br>
=C2=A0grub-core/fs/iso9660.c | 15 +--------------<br>
=C2=A01 file changed, 1 insertion(+), 14 deletions(-)<br>
<br>
diff --git a/grub-core/fs/iso9660.c b/grub-core/fs/iso9660.c<br>
index 5eb6c1a0a..d2ea397ee 100644<br>
--- a/grub-core/fs/iso9660.c<br>
+++ b/grub-core/fs/iso9660.c<br>
@@ -376,20 +376,7 @@ grub_iso9660_susp_iterate (grub_fshelp_node_t node, gr=
ub_off_t off,<br>
=C2=A0static char *<br>
=C2=A0grub_iso9660_convert_string (grub_uint8_t *us, int len)<br>
=C2=A0{<br>
-=C2=A0 char *p;<br>
-=C2=A0 int i;<br>
-=C2=A0 grub_uint16_t t[MAX_NAMELEN / 2 + 1];<br>
-<br>
-=C2=A0 p =3D grub_calloc (len, GRUB_MAX_UTF8_PER_UTF16 + 1);<br>
-=C2=A0 if (! p)<br>
-=C2=A0 =C2=A0 return NULL;<br>
-<br>
-=C2=A0 for (i=3D0; i&lt;len; i++)<br>
-=C2=A0 =C2=A0 t[i] =3D grub_be_to_cpu16 (grub_get_unaligned16 (us + 2 * i)=
);<br>
-<br>
-=C2=A0 *grub_utf16_to_utf8 ((grub_uint8_t *) p, t, len, UTF16_CPU) =3D &#3=
9;\0&#39;;<br>
-<br>
-=C2=A0 return p;<br>
+=C2=A0 return (char *) grub_utf16_to_utf8_alloc (us, len, UTF16_BE);<br>
=C2=A0}<br>
<br>
=C2=A0static grub_err_t<br>
-- <br>
2.34.1<br>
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

--000000000000d7c185060389f76a--


--===============5759926288670529592==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5759926288670529592==--

