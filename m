Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D22AFEE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:59:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZPV-0007SY-Qk; Tue, 22 Aug 2023 17:59:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZPU-0007SC-3M
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:59:36 -0400
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZPR-0007De-Fr
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:59:35 -0400
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-3fea0640d7aso49598125e9.0
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 14:59:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692741571; x=1693346371;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=gmT/SvaTIiZQS/prTzwFCZmC/H3eL2bryEhayEP98fU=;
 b=CRCPW+ck5xW/CvDnbQJYX5lsbuwpRuWTdk1jGFXIFpTUJCsBruftf8IjLpwJtX/dum
 NO5xYV89C+qutRDVIxwLVrfmUXFbx2iBshMDBoL7X/AHuCI6aipevHoCOqziYTmBh8Ik
 K71xUlJ8KtqJmx/pmNNixVakioe3HYtVDag5KA1xmRtsaqXMMcPT+4U9BJzQniVkyEtA
 K/kOixPmkQ3WTJ6MGbAGuWuXTiPJxXl799aYsq4NL26FjPCAyNMJSyk9E/6nDglpW3Zf
 at+zEa3F+uy5BKhvXZ/cAkHwWg3v/diDWXnczdqVcmUsXapiuUxZkso8u/T5bsT3ucVj
 GJJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692741571; x=1693346371;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=gmT/SvaTIiZQS/prTzwFCZmC/H3eL2bryEhayEP98fU=;
 b=VyotbLgINdVJfn3J8BsAeAuaYBOQXNVrbpZzg7iKcQhy5Wu8KvGauxyjHFdqN7Vlpk
 QTVk4gxvXujAhUnWd4be42aZa6HrEx4JSGftglolgNt5j4qEPm2i24BPT9GKWenP+yNi
 XPJvr5mQ9vzcyxwwjGc4HO7FVd4cpsbKU8FZXVh01JZvpLUmZdDBCpMpONRyJcHMHcgE
 JkR8zhxWGh5CdszPhgnpDTuvX1SAj/pTaNh1m7ufav+AiNFFxs7H2VPqtz4kDBS+8FBz
 km+S6ideI1oIwD1M4u8vN+/0M2ZZi9hqfT/m4SHtoO+RpVN3sg2oXAUyCWJWdHQH3ibp
 jw3g==
X-Gm-Message-State: AOJu0Ywqv08EIoIFedIfEylsEajlRXwN27iZHuUGXIVngxA6+vOPXhzd
 jyKSNQY9uU/r/vRIm+9ZR9ZuYrrIP4tzOmYQ5URnoWeL4qkzUg==
X-Google-Smtp-Source: AGHT+IEQb3eS7v0IXuSs6kK0lE4+dvpDqbx5tRBHhLzTv59LuksB7nfNxLQKZJL8mIVRn6UWYjgJHQQm35lIk1s+7w8=
X-Received: by 2002:a1c:7908:0:b0:3fe:111b:7fc4 with SMTP id
 l8-20020a1c7908000000b003fe111b7fc4mr8155875wme.21.1692741571362; Tue, 22 Aug
 2023 14:59:31 -0700 (PDT)
MIME-Version: 1.0
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-9-vitaly.kuzmichev@rtsoft.de>
In-Reply-To: <20230822213924.183321-9-vitaly.kuzmichev@rtsoft.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 22 Aug 2023 23:59:19 +0200
Message-ID: <CAEaD8JOq04Kn-vdbXa49RwD5hg5FYrR_EaN-tF4z+BiWw1sG_A@mail.gmail.com>
Subject: Re: [PATCH v5 08/16] include/grub/charset.h: Add
 grub_utf16_to_utf8_alloc()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32a.google.com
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
Content-Type: multipart/mixed; boundary="===============1538775052780592491=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1538775052780592491==
Content-Type: multipart/alternative; boundary="0000000000000ec2e806038a1c18"

--0000000000000ec2e806038a1c18
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft=
.de>
a =C3=A9crit :

> This patch adds a wrapper function to perform conversion of UTF-16
> string to UTF-8 string using inline function grub_utf16_to_utf8(), but
> pre-allocating necessary space for the target buffer. This behavior is
> similar to existing inversed function grub_utf8_to_utf16_alloc()
> in kern/misc.c.
>
> Signed-off-by: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
> ---
>  include/grub/charset.h | 28 ++++++++++++++++++++++++++++
>  1 file changed, 28 insertions(+)
>
> diff --git a/include/grub/charset.h b/include/grub/charset.h
> index 099f23fbe..4324fefb8 100644
> --- a/include/grub/charset.h
> +++ b/include/grub/charset.h
> @@ -20,6 +20,9 @@
>  #define GRUB_CHARSET_HEADER    1
>
>  #include <grub/types.h>
> +#include <grub/safemath.h>
> +#include <grub/mm.h>
> +#include <grub/i18n.h>
>
>  #define GRUB_UINT8_1_LEADINGBIT 0x80
>  #define GRUB_UINT8_2_LEADINGBITS 0xc0
> @@ -304,6 +307,31 @@ grub_utf16_strnlen (const void *s, grub_size_t maxle=
n)
>    return len;
>  }
>
> +/* Convert UTF-16 to UTF-8. Allocates buffer of necessary space. */
> +static inline grub_uint8_t *
> +grub_utf16_to_utf8_alloc (const void *utf16, grub_size_t maxlen,
> +                         grub_utf16_type_t type)
> +{
> +  grub_size_t len16, size;
> +  grub_uint8_t *utf8;
> +
> +  len16 =3D grub_utf16_strnlen (utf16, maxlen);
> +
> +  /* Check for integer overflow */
> +  if (grub_mul (len16, GRUB_MAX_UTF8_PER_UTF16, &size) ||
> +      grub_add (size, 1, &size))
> +    {
> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("string too long"));
>

This is too technical error. It shouldn't be marked for translation

+      return NULL;
> +    }
> +
> +  utf8 =3D grub_malloc (size);
> +  if (utf8)
> +    *grub_utf16_to_utf8 (utf8, utf16, len16, type) =3D '\0';
> +
> +  return utf8;
> +}
> +
>  #define GRUB_MAX_UTF8_PER_LATIN1 2
>
>  /* Convert Latin1 to UTF-8.  */
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000ec2e806038a1c18
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev &lt=
;<a href=3D"mailto:vitaly.kuzmichev@rtsoft.de">vitaly.kuzmichev@rtsoft.de</=
a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">This pat=
ch adds a wrapper function to perform conversion of UTF-16<br>
string to UTF-8 string using inline function grub_utf16_to_utf8(), but<br>
pre-allocating necessary space for the target buffer. This behavior is<br>
similar to existing inversed function grub_utf8_to_utf16_alloc()<br>
in kern/misc.c.<br>
<br>
Signed-off-by: Vitaly Kuzmichev &lt;<a href=3D"mailto:vitaly.kuzmichev@rtso=
ft.de" target=3D"_blank" rel=3D"noreferrer">vitaly.kuzmichev@rtsoft.de</a>&=
gt;<br>
---<br>
=C2=A0include/grub/charset.h | 28 ++++++++++++++++++++++++++++<br>
=C2=A01 file changed, 28 insertions(+)<br>
<br>
diff --git a/include/grub/charset.h b/include/grub/charset.h<br>
index 099f23fbe..4324fefb8 100644<br>
--- a/include/grub/charset.h<br>
+++ b/include/grub/charset.h<br>
@@ -20,6 +20,9 @@<br>
=C2=A0#define GRUB_CHARSET_HEADER=C2=A0 =C2=A0 1<br>
<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
+#include &lt;grub/safemath.h&gt;<br>
+#include &lt;grub/mm.h&gt;<br>
+#include &lt;grub/i18n.h&gt;<br>
<br>
=C2=A0#define GRUB_UINT8_1_LEADINGBIT 0x80<br>
=C2=A0#define GRUB_UINT8_2_LEADINGBITS 0xc0<br>
@@ -304,6 +307,31 @@ grub_utf16_strnlen (const void *s, grub_size_t maxlen)=
<br>
=C2=A0 =C2=A0return len;<br>
=C2=A0}<br>
<br>
+/* Convert UTF-16 to UTF-8. Allocates buffer of necessary space. */<br>
+static inline grub_uint8_t *<br>
+grub_utf16_to_utf8_alloc (const void *utf16, grub_size_t maxlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_utf16_type_t type)<br>
+{<br>
+=C2=A0 grub_size_t len16, size;<br>
+=C2=A0 grub_uint8_t *utf8;<br>
+<br>
+=C2=A0 len16 =3D grub_utf16_strnlen (utf16, maxlen);<br>
+<br>
+=C2=A0 /* Check for integer overflow */<br>
+=C2=A0 if (grub_mul (len16, GRUB_MAX_UTF8_PER_UTF16, &amp;size) ||<br>
+=C2=A0 =C2=A0 =C2=A0 grub_add (size, 1, &amp;size))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;string to=
o long&quot;));<br></blockquote></div></div><div dir=3D"auto"><br></div><di=
v dir=3D"auto">This is too technical error. It shouldn&#39;t be marked for =
translation</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=
=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 utf8 =3D grub_malloc (size);<br>
+=C2=A0 if (utf8)<br>
+=C2=A0 =C2=A0 *grub_utf16_to_utf8 (utf8, utf16, len16, type) =3D &#39;\0&#=
39;;<br>
+<br>
+=C2=A0 return utf8;<br>
+}<br>
+<br>
=C2=A0#define GRUB_MAX_UTF8_PER_LATIN1 2<br>
<br>
=C2=A0/* Convert Latin1 to UTF-8.=C2=A0 */<br>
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
</blockquote></div></div></div>

--0000000000000ec2e806038a1c18--


--===============1538775052780592491==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1538775052780592491==--

