Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7C0F5EE49AE
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:51:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZHL-0005Ht-3j; Tue, 22 Aug 2023 17:51:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZHJ-0005Hk-VP
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:51:09 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZHH-0004HX-BF
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:51:09 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-31adc5c899fso4558227f8f.2
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 14:51:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692741065; x=1693345865;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=TjeaOB7pvlkE4RfT4Et9hrGv19tKMsgje3VWKdo15r0=;
 b=GtYFlKwuhR9oufT8DtDGjdEazeyrJLHI3D0gPtUSLulXhfwgliXu4iuTtxTGKkN0gq
 YM/4E+XiERHFgKePepmkUEimYXRchKtix2M43A1cjKeRviChKTIP9RbjKl0eLCTZjDnN
 KZQwxzJrcCoTJvIq5TjjSf2UvjDfIrlVkJm12R843AB7sXb6loP0pCyiDV4DWd1cVFop
 TI83pdWPbu84JtLhkAKU+H+NHg+6cyWA/259n2F+ekWl+L0ipg9E7qsd/Tl5MOgud2j+
 NUkHWvYel3uBIfm/oPK+JwkYY/dbBeoFa9/dmZbjCyk5Bk4eGeFkiy9UY4jF1jy9GzcJ
 fM5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692741065; x=1693345865;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=TjeaOB7pvlkE4RfT4Et9hrGv19tKMsgje3VWKdo15r0=;
 b=gmTfdYdp9eQCBvxtEceZY5Ttfm7W+cZHravTysPBuAYgUKT9V/Qzf0tzxI7q2a4RM/
 /Uh3LazI7Qx+XipyOucAwJ57EMLCoymdzFY2NM95XoxlaP6VcpRzVp8YcRVMZewAVBdt
 3DpSLJZEmKFIde1TSaMAqyPAtPufJl4qtsZri9h7iVMUzdolzxfEcSqZJGSQI2NMvuF/
 uSWQ/fuKUkT2CtkYqqunjymWCen6Ls8DQu1zx3Gkf1t4TNN6F23HT3WRbHZyrv3RkOJe
 8pGIxSd5FPXy7pJfaXZjcJvqY0gKUIedX5iLEe4LxPdNp0MgLVuCueL7h03wR/X+7Vvr
 8bOg==
X-Gm-Message-State: AOJu0YyMqIAAZYVxOW93TxZ003xob4cw5ZWPGg6bXfi5zXexIL44OzLz
 UR+Nbcbi3vquiXivJ/HLBEmmMZp1SgTSgDJVT5pyOKL8m+sjiw==
X-Google-Smtp-Source: AGHT+IHJ5K3cDBN/sGx1Lf9WRO/a0kmVwuu6QrqObdmTGXQ/dyvb2DnYtpGb1WA9teJZ31Y9atghxx5VQAvZFgj+/WA=
X-Received: by 2002:adf:e645:0:b0:31a:d90e:42cd with SMTP id
 b5-20020adfe645000000b0031ad90e42cdmr8611551wrn.35.1692741065048; Tue, 22 Aug
 2023 14:51:05 -0700 (PDT)
MIME-Version: 1.0
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-8-vitaly.kuzmichev@rtsoft.de>
In-Reply-To: <20230822213924.183321-8-vitaly.kuzmichev@rtsoft.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 22 Aug 2023 23:50:53 +0200
Message-ID: <CAEaD8JM4mu1NymkA7hGHfUf7Ct0dn_-0gA+w6WF9jTjUiTjHjg@mail.gmail.com>
Subject: Re: [PATCH v5 07/16] include/grub/charset.h: Add grub_utf16_{strlen,
 strnlen}()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=phcoder@gmail.com; helo=mail-wr1-x430.google.com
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
Content-Type: multipart/mixed; boundary="===============4960079359320543369=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4960079359320543369==
Content-Type: multipart/alternative; boundary="000000000000e10774060389fdfe"

--000000000000e10774060389fdfe
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM

Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft=
.de>
a =C3=A9crit :

> Add two functions to calculate UTF-16 string length. The address to
> UTF-16 string could be unaligned, so use grub_get_unaligned16() to
> iterate over characters.
>
> Signed-off-by: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
> ---
>  include/grub/charset.h | 26 ++++++++++++++++++++++++++
>  1 file changed, 26 insertions(+)
>
> diff --git a/include/grub/charset.h b/include/grub/charset.h
> index 635d6df9e..099f23fbe 100644
> --- a/include/grub/charset.h
> +++ b/include/grub/charset.h
> @@ -278,6 +278,32 @@ grub_utf16_to_utf8 (grub_uint8_t *dest, const
> grub_uint16_t *src,
>    return dest;
>  }
>
> +/* Returns the length of the UTF16 string, excluding \0.  */
> +static inline grub_size_t
> +grub_utf16_strlen (const void *s)
> +{
> +  const grub_uint8_t *p =3D s;
> +  grub_size_t len =3D 0;
> +
> +  while (grub_get_unaligned16 (p + 2 * len))
> +    len++;
> +
> +  return len;
> +}
> +
> +/* Returns the length of the UTF16 string of the fixed size, excluding
> \0.  */
> +static inline grub_size_t
> +grub_utf16_strnlen (const void *s, grub_size_t maxlen)
> +{
> +  const grub_uint8_t *p =3D s;
> +  grub_size_t len =3D 0;
> +
> +  while (grub_get_unaligned16 (p + 2 * len) && len < maxlen)
> +    len++;
> +
> +  return len;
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

--000000000000e10774060389fdfe
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">LGTM</div><br><div class=3D"gmail_quote"><div dir=3D"ltr"=
 class=3D"gmail_attr">Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev &l=
t;<a href=3D"mailto:vitaly.kuzmichev@rtsoft.de">vitaly.kuzmichev@rtsoft.de<=
/a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Add two=
 functions to calculate UTF-16 string length. The address to<br>
UTF-16 string could be unaligned, so use grub_get_unaligned16() to<br>
iterate over characters.<br>
<br>
Signed-off-by: Vitaly Kuzmichev &lt;<a href=3D"mailto:vitaly.kuzmichev@rtso=
ft.de" target=3D"_blank" rel=3D"noreferrer">vitaly.kuzmichev@rtsoft.de</a>&=
gt;<br>
---<br>
=C2=A0include/grub/charset.h | 26 ++++++++++++++++++++++++++<br>
=C2=A01 file changed, 26 insertions(+)<br>
<br>
diff --git a/include/grub/charset.h b/include/grub/charset.h<br>
index 635d6df9e..099f23fbe 100644<br>
--- a/include/grub/charset.h<br>
+++ b/include/grub/charset.h<br>
@@ -278,6 +278,32 @@ grub_utf16_to_utf8 (grub_uint8_t *dest, const grub_uin=
t16_t *src,<br>
=C2=A0 =C2=A0return dest;<br>
=C2=A0}<br>
<br>
+/* Returns the length of the UTF16 string, excluding \0.=C2=A0 */<br>
+static inline grub_size_t<br>
+grub_utf16_strlen (const void *s)<br>
+{<br>
+=C2=A0 const grub_uint8_t *p =3D s;<br>
+=C2=A0 grub_size_t len =3D 0;<br>
+<br>
+=C2=A0 while (grub_get_unaligned16 (p + 2 * len))<br>
+=C2=A0 =C2=A0 len++;<br>
+<br>
+=C2=A0 return len;<br>
+}<br>
+<br>
+/* Returns the length of the UTF16 string of the fixed size, excluding \0.=
=C2=A0 */<br>
+static inline grub_size_t<br>
+grub_utf16_strnlen (const void *s, grub_size_t maxlen)<br>
+{<br>
+=C2=A0 const grub_uint8_t *p =3D s;<br>
+=C2=A0 grub_size_t len =3D 0;<br>
+<br>
+=C2=A0 while (grub_get_unaligned16 (p + 2 * len) &amp;&amp; len &lt; maxle=
n)<br>
+=C2=A0 =C2=A0 len++;<br>
+<br>
+=C2=A0 return len;<br>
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
</blockquote></div>

--000000000000e10774060389fdfe--


--===============4960079359320543369==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4960079359320543369==--

