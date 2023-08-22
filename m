Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD99EEE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:48:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZEg-0004Mh-OC; Tue, 22 Aug 2023 17:48:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZEf-0004MO-RU
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:48:25 -0400
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZEd-00037V-7a
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:48:25 -0400
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-3fee5ddc23eso35135115e9.1
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 14:48:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692740901; x=1693345701;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=vLrW5mXLY4iKgQp+c1EurKRWAmG2izhb3CHseHtgf+w=;
 b=J9dwQPhHjy8otDBfKD3hX8awhrmitBH6DaH//sG/KsPdEf/hY9k6WODz/zaEQz21NX
 /TFX3LUyrFn4bCgf9NANlPRPrJE2dgTcH738F11B/2YMiUj69NNGYhUVkYUwEHOUaGz/
 bnUYMOFGnDLhDpKrafleKQhuj4QO/6MJbUnURE4aTtx5LSx0meyYOnjLdotN/Ecfbg0D
 ceflm/A7BYueCWX68yUnE+atU9d9fKw7p8/8YcYuMZmooqYDKLo9ymhv9rqwRCP4a3z0
 1BQZyyb9Q8MOU3AlHzECeB6TpAGFu7Lg2kPU3GMG9rxczb5XwqQScYmSsTmS0GXFPhtB
 Om8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692740901; x=1693345701;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=vLrW5mXLY4iKgQp+c1EurKRWAmG2izhb3CHseHtgf+w=;
 b=ELrBZt9jHPItTTUCgLQ8lQzlcFYowXdvpT5G8w6XTCM8ElFDFdEZeJUpngm4ltZ2+Y
 pnikOPtI+p497PNgRSfCdnEcJlRrHFpoqpx0cJrOkdKOIHz6pUhs/bf/efxKjLUv2lMU
 03shzeRxXTvpbQltxqQVGfaxvM/C8JwuUotU+swz9RJoeGjafvhmtH4L4Tas+XlfKMm+
 hmZ8fkAqxNiA/EnjL+OWgEL+/s/vY0BGjimb8eB7uVorFL7pdxOHnbXxdun8HGmBmrhl
 HojtOQ+g6svbIV8d0nZiEm6j6dJ8DoBAOB4tY55bm5rIscQEfCvwbwQSOZdUCO0tzGv6
 TWrA==
X-Gm-Message-State: AOJu0Ywsr+nwhW0G2yIEY3PeRd+siRgQowBuqGYKbWbUalMptd5r54wa
 phPw7J1JdZRAzlD1NwEQd2quoeLt85JGcxEsVEb+UqehDFxTNw==
X-Google-Smtp-Source: AGHT+IG14lZAoYcAgoDlqahYbePwaA7Yzft64UV7RfVgghKWOPWWLdKlGWh70nuKKya1HUAz+IOmyfjl3DRaCMtnqm4=
X-Received: by 2002:a7b:ce91:0:b0:3fa:991c:2af9 with SMTP id
 q17-20020a7bce91000000b003fa991c2af9mr7988974wmj.16.1692740900787; Tue, 22
 Aug 2023 14:48:20 -0700 (PDT)
MIME-Version: 1.0
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-17-vitaly.kuzmichev@rtsoft.de>
In-Reply-To: <20230822213924.183321-17-vitaly.kuzmichev@rtsoft.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 22 Aug 2023 23:48:08 +0200
Message-ID: <CAEaD8JO+DgyjvCv_LWv-6VN=GoE3my=OtM6SW47hUsMFUhL-Sw@mail.gmail.com>
Subject: Re: [PATCH v5 16/16] fs/ntfs: Simplify to use
 grub_utf16_to_utf8_alloc()
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32b.google.com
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
Content-Type: multipart/mixed; boundary="===============6519006580934721947=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6519006580934721947==
Content-Type: multipart/alternative; boundary="000000000000169b60060389f415"

--000000000000169b60060389f415
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Would it be easier to change all call sites to use utf16_to_utf8_alloc?

Le mar. 22 ao=C3=BBt 2023, 23:40, Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft=
.de>
a =C3=A9crit :

> Transform get_utf8() function to use grub_utf16_to_utf8_alloc()
> helper function to convert strings from UTF-16 to UTF-8.
>
> Signed-off-by: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
> ---
>  grub-core/fs/ntfs.c | 18 +-----------------
>  1 file changed, 1 insertion(+), 17 deletions(-)
>
> diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> index 1bee35e87..9258ea835 100644
> --- a/grub-core/fs/ntfs.c
> +++ b/grub-core/fs/ntfs.c
> @@ -552,23 +552,7 @@ free_file (struct grub_ntfs_file *mft)
>  static char *
>  get_utf8 (grub_uint8_t *in, grub_size_t len)
>  {
> -  grub_uint8_t *buf;
> -  grub_uint16_t *tmp;
> -  grub_size_t i;
> -
> -  buf =3D grub_calloc (len, GRUB_MAX_UTF8_PER_UTF16 + 1);
> -  tmp =3D grub_calloc (len, sizeof (tmp[0]));
> -  if (!buf || !tmp)
> -    {
> -      grub_free (buf);
> -      grub_free (tmp);
> -      return NULL;
> -    }
> -  for (i =3D 0; i < len; i++)
> -    tmp[i] =3D grub_le_to_cpu16 (grub_get_unaligned16 (in + 2 * i));
> -  *grub_utf16_to_utf8 (buf, tmp, len, UTF16_CPU) =3D '\0';
> -  grub_free (tmp);
> -  return (char *) buf;
> +  return (char *) grub_utf16_to_utf8_alloc (in, len, UTF16_LE);
>  }
>
>  static int
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000169b60060389f415
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Would it be easier to change all call sites to use u=
tf16_to_utf8_alloc?<br><br><div class=3D"gmail_quote"><div dir=3D"ltr" clas=
s=3D"gmail_attr">Le mar. 22 ao=C3=BBt 2023, 23:40, Vitaly Kuzmichev &lt;<a =
href=3D"mailto:vitaly.kuzmichev@rtsoft.de">vitaly.kuzmichev@rtsoft.de</a>&g=
t; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Transform ge=
t_utf8() function to use grub_utf16_to_utf8_alloc()<br>
helper function to convert strings from UTF-16 to UTF-8.<br>
<br>
Signed-off-by: Vitaly Kuzmichev &lt;<a href=3D"mailto:vitaly.kuzmichev@rtso=
ft.de" target=3D"_blank" rel=3D"noreferrer">vitaly.kuzmichev@rtsoft.de</a>&=
gt;<br>
---<br>
=C2=A0grub-core/fs/ntfs.c | 18 +-----------------<br>
=C2=A01 file changed, 1 insertion(+), 17 deletions(-)<br>
<br>
diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c<br>
index 1bee35e87..9258ea835 100644<br>
--- a/grub-core/fs/ntfs.c<br>
+++ b/grub-core/fs/ntfs.c<br>
@@ -552,23 +552,7 @@ free_file (struct grub_ntfs_file *mft)<br>
=C2=A0static char *<br>
=C2=A0get_utf8 (grub_uint8_t *in, grub_size_t len)<br>
=C2=A0{<br>
-=C2=A0 grub_uint8_t *buf;<br>
-=C2=A0 grub_uint16_t *tmp;<br>
-=C2=A0 grub_size_t i;<br>
-<br>
-=C2=A0 buf =3D grub_calloc (len, GRUB_MAX_UTF8_PER_UTF16 + 1);<br>
-=C2=A0 tmp =3D grub_calloc (len, sizeof (tmp[0]));<br>
-=C2=A0 if (!buf || !tmp)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_free (buf);<br>
-=C2=A0 =C2=A0 =C2=A0 grub_free (tmp);<br>
-=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
-=C2=A0 =C2=A0 }<br>
-=C2=A0 for (i =3D 0; i &lt; len; i++)<br>
-=C2=A0 =C2=A0 tmp[i] =3D grub_le_to_cpu16 (grub_get_unaligned16 (in + 2 * =
i));<br>
-=C2=A0 *grub_utf16_to_utf8 (buf, tmp, len, UTF16_CPU) =3D &#39;\0&#39;;<br=
>
-=C2=A0 grub_free (tmp);<br>
-=C2=A0 return (char *) buf;<br>
+=C2=A0 return (char *) grub_utf16_to_utf8_alloc (in, len, UTF16_LE);<br>
=C2=A0}<br>
<br>
=C2=A0static int<br>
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

--000000000000169b60060389f415--


--===============6519006580934721947==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6519006580934721947==--

