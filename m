Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7768BEE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:55:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZLQ-0006Gv-O2; Tue, 22 Aug 2023 17:55:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZLP-0006Gk-9g
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:55:23 -0400
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZLM-0006Fj-PL
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:55:23 -0400
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-3fe12baec61so49393465e9.2
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 14:55:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692741319; x=1693346119;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=8ToO/5HJBDAjCcN/uZjgDSmrelyI/AnNnNgGLgbZhI0=;
 b=MQGI80xwtA8WSRYGdjV5+d03CoLfgqVghObUXLuQOTRJIWqdATo2ye+w1R5mtjPLcb
 2vIjgffXp7LUA69AGrFAAuXElkkebaAvTm+g0rjGHd0E5mBI8AIgLpr2VfqF3FenwW8B
 jzyLspkPu+kHOmXqGZtrbwPa4y2Xk4xBvXSeIq8yCoZ01u0r+l8K/UG+e0t3DDvyEXV4
 4iWcAUFU+ynO5I10wGjNV1oWn6SPZU5iHgqv9a83vQcijjdswQd7chW3GDGKuxmUhbHM
 hcMMzkN+4XyiogcdQBOsp4PznINsMx2DNu8o3+8WbYCXmV2mKkVBHfkvxL1pUTBBoZdg
 gGjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692741319; x=1693346119;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=8ToO/5HJBDAjCcN/uZjgDSmrelyI/AnNnNgGLgbZhI0=;
 b=haorYnt1LHT6E2fdsf8MldUOf14LvA0X/VbSzqQGQLoT1I9Xv0F3jZmG8Cp7XLwuCk
 gC+B3pEMUz55hbwzWsq/HfNGIJ6nHPFzAycfpwL8O/kGa1k0GSvWB4PXdV1050uMSIVz
 Bc64az6LyK8TZuqB4X9TgUBDe01LLE3mLsUOwfFUAIwhWZtt/kf8HYwx2apYuyq3AvtK
 gTUr/nKgHNa8PXWn9vhf5+O6wuQfVxyBmR5rg7ITqJCayorKPV5vxkf23+iOwNOM1ZQJ
 mkbuqh11MGRVAVdarhCTd1wTJMSBOcr3y8S1/frgOBNNCJUOPyk15HpyO9de7SIIzNtM
 XnTQ==
X-Gm-Message-State: AOJu0YzGtK4FaUKvNqvusk5hx9/Pzvi3h+AJSNwffkLqIkzULuWpRzhd
 UzP0EX5zZQGIxZE89hyG8aIKPqNEYfrsvSycfJKZzVWzIP5kKA==
X-Google-Smtp-Source: AGHT+IHCYgh+EEQ6csDnpaca71AxLItd2HCqvgI4ToB5EE95JP+lOnyFHaHtkojiHdWaKghgIy48KJYOber4l+8U0aQ=
X-Received: by 2002:a7b:cd06:0:b0:3fb:9474:54cd with SMTP id
 f6-20020a7bcd06000000b003fb947454cdmr7952479wmj.19.1692741318561; Tue, 22 Aug
 2023 14:55:18 -0700 (PDT)
MIME-Version: 1.0
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-7-vitaly.kuzmichev@rtsoft.de>
In-Reply-To: <20230822213924.183321-7-vitaly.kuzmichev@rtsoft.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 22 Aug 2023 23:55:06 +0200
Message-ID: <CAEaD8JNGhFrcdifkNy86GQ4gh-6bWhjP0dTHWLW40VhZ2kmTmw@mail.gmail.com>
Subject: Re: [PATCH v5 06/16] include/grub/charset.h: Enhance
 grub_utf16_to_utf8()
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x336.google.com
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
Content-Type: multipart/mixed; boundary="===============6116083784190320049=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6116083784190320049==
Content-Type: multipart/alternative; boundary="000000000000fd54e806038a0c1e"

--000000000000fd54e806038a0c1e
Content-Type: text/plain; charset="UTF-8"

>
>
> diff --git a/include/grub/charset.h b/include/grub/charset.h
> index 31a3b52dd..635d6df9e 100644
> --- a/include/grub/charset.h
> +++ b/include/grub/charset.h
> @@ -49,6 +49,13 @@
>  #define GRUB_UTF16_LOWER_SURROGATE(code) \
>    (0xDC00 | (((code) - GRUB_UCS2_LIMIT) & 0x3ff))
>
> +typedef enum grub_utf16_type
> +  {
> +    UTF16_CPU          = 0,
> +    UTF16_LE           = 1,
> +    UTF16_BE           = 2,
> +  } grub_utf16_type_t;
> +
>

As an alternative UTF16_CPU can be an alias to current UTF16_*E. Also this
needs GRUB_ prefix.

>  /* Process one character from UTF8 sequence.
>     At beginning set *code = 0, *count = 0. Returns 0 on failure and
>     1 on success. *count holds the number of trailing bytes.  */
> @@ -198,13 +205,18 @@ grub_getend (const char *beg, const char *end)
>  /* Convert UTF-16 to UTF-8.  */
>  static inline grub_uint8_t *
>  grub_utf16_to_utf8 (grub_uint8_t *dest, const grub_uint16_t *src,
> -                   grub_size_t size)
> +                   grub_size_t size, grub_utf16_type_t type)
>  {
>    grub_uint32_t code_high = 0;
>
>    while (size--)
>      {
> -      grub_uint32_t code = *src++;
> +      grub_uint32_t code = grub_get_unaligned16 (src);
> +      src++;
> +      if (type == UTF16_LE)
> +       code = grub_le_to_cpu16 (code);
> +      else if (type == UTF16_BE)
> +       code = grub_be_to_cpu16 (code);
>
>        if (code_high)
>         {
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000fd54e806038a0c1e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><div class=3D"gmail_quote"><blockquote class=3D"=
gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex"><br>
<br>
diff --git a/include/grub/charset.h b/include/grub/charset.h<br>
index 31a3b52dd..635d6df9e 100644<br>
--- a/include/grub/charset.h<br>
+++ b/include/grub/charset.h<br>
@@ -49,6 +49,13 @@<br>
=C2=A0#define GRUB_UTF16_LOWER_SURROGATE(code) \<br>
=C2=A0 =C2=A0(0xDC00 | (((code) - GRUB_UCS2_LIMIT) &amp; 0x3ff))<br>
<br>
+typedef enum grub_utf16_type<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 UTF16_CPU=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D 0,<br>
+=C2=A0 =C2=A0 UTF16_LE=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D 1,<br>
+=C2=A0 =C2=A0 UTF16_BE=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D 2,<br>
+=C2=A0 } grub_utf16_type_t;<br>
+<br></blockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto"=
>As an alternative UTF16_CPU can be an alias to current UTF16_*E. Also this=
 needs GRUB_ prefix.</div><div dir=3D"auto"><div class=3D"gmail_quote"><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex">
=C2=A0/* Process one character from UTF8 sequence.<br>
=C2=A0 =C2=A0 At beginning set *code =3D 0, *count =3D 0. Returns 0 on fail=
ure and<br>
=C2=A0 =C2=A0 1 on success. *count holds the number of trailing bytes.=C2=
=A0 */<br>
@@ -198,13 +205,18 @@ grub_getend (const char *beg, const char *end)<br>
=C2=A0/* Convert UTF-16 to UTF-8.=C2=A0 */<br>
=C2=A0static inline grub_uint8_t *<br>
=C2=A0grub_utf16_to_utf8 (grub_uint8_t *dest, const grub_uint16_t *src,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_=
size_t size)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_=
size_t size, grub_utf16_type_t type)<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_uint32_t code_high =3D 0;<br>
<br>
=C2=A0 =C2=A0while (size--)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 grub_uint32_t code =3D *src++;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t code =3D grub_get_unaligned16 (src);<br=
>
+=C2=A0 =C2=A0 =C2=A0 src++;<br>
+=C2=A0 =C2=A0 =C2=A0 if (type =3D=3D UTF16_LE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0code =3D grub_le_to_cpu16 (code);<br>
+=C2=A0 =C2=A0 =C2=A0 else if (type =3D=3D UTF16_BE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0code =3D grub_be_to_cpu16 (code);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (code_high)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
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

--000000000000fd54e806038a0c1e--


--===============6116083784190320049==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6116083784190320049==--

