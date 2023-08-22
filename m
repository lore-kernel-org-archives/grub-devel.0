Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A9F0EE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:57:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZMm-0006nj-6n; Tue, 22 Aug 2023 17:56:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZMi-0006nH-MD
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:56:45 -0400
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZMf-0006hu-UC
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:56:44 -0400
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-3ff006454fdso2171045e9.1
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 14:56:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692741400; x=1693346200;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=wKwDD+JPmKBat+3QGieVmnNAaVUACH1Es9NPsR7RR6g=;
 b=rodj6lOpDM6crNKIr7hbg88cJXDdPoQTxUNPe5nWG+UP4p8g8gqe5ZT1yWZtv10s7k
 lYpm5/QBzywaqk00r3Vjal3Z8gigMtaKpxy1bwql39bS2y42pRamjttTCG4ig2m6DeoH
 vyEPNfz8Bb0qNpwzyTsk9o/HJ5na2v63g3OHeaPoJIjeomxarz4yT9RjHpQ6Gy6/YMie
 oPp3O7CdYwTa6CEAC1BKR1K+yk/P1NriVRIyNMIGkIbF0SrnHfjX0Md6wTcUYnrU8bbf
 gqOQar1uH68cRdH5UKwSV24THc+8Dxwv2G82QgZbMj11WKCLFB7xBOzfF/3xXR1x8rSH
 gVpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692741400; x=1693346200;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=wKwDD+JPmKBat+3QGieVmnNAaVUACH1Es9NPsR7RR6g=;
 b=GlvMNJ8uZgcaoSLKTbNdVPpoH9+WzC431KpSD2JhNoUw/94U5wANle4G50B/LSa8W8
 rfTSKPmhFig5xlheADq86315kykK68q86Jd1g3z1gBq2J6RpMlKuZiaws+mse3WD5o7+
 kvcCAL9Q1EnvR1XvbVSjm+f91ALw1HsY7GRRXUSSY/+Q3ROOUn/s7IkYA1z/ZtpOt8B9
 KroLffgafoVUjj4dp6YyEE039xBLAZjrPw4J668NRsH/gINIALx7pYpCONiSY6NcKxin
 Q+F2XeGBiC4penln6WJxam+eTS5pwhy8Ow3rczes/cSfbBVuSDYFdCtanYQdgiu1UzBF
 xnqw==
X-Gm-Message-State: AOJu0YzsJ5L+8sLuSJjKdmB8EktPEptVNgB20DDku0ymREl1Vao1m1mA
 t7UxmL6xEFp+JNo9RQ1fUpsK5QnquBtfJGo4ljmLLnWaKT3hng==
X-Google-Smtp-Source: AGHT+IGYbPx9ePo7blvRBPxJSgut4AAcavJC5ni2FtODJuo9dVAGepNVvY2rI1gu+zIwBJMAKQRSr+hgf2wunopNKrU=
X-Received: by 2002:a05:600c:ad6:b0:3fe:fc0f:52e2 with SMTP id
 c22-20020a05600c0ad600b003fefc0f52e2mr1913231wmr.37.1692741399534; Tue, 22
 Aug 2023 14:56:39 -0700 (PDT)
MIME-Version: 1.0
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-14-vitaly.kuzmichev@rtsoft.de>
In-Reply-To: <20230822213924.183321-14-vitaly.kuzmichev@rtsoft.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 22 Aug 2023 23:56:27 +0200
Message-ID: <CAEaD8JPHFukAkHfpy97nEXo_a7FxpLPxtH1of9fJ9UBWd3jMyw@mail.gmail.com>
Subject: Re: [PATCH v5 13/16] fs/f2fs: Simplify to use
 grub_utf16_to_utf8_alloc()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32f.google.com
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
Content-Type: multipart/mixed; boundary="===============3688638188914566814=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3688638188914566814==
Content-Type: multipart/alternative; boundary="000000000000d0e31006038a1189"

--000000000000d0e31006038a1189
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Same as other similar patches: maybe change call sites and remove function
altogether?

Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft=
.de>
a =C3=A9crit :

> Transform grub_f2fs_utf16_to_utf8() function to use
> grub_utf16_to_utf8_alloc() helper function to convert volume label
> from UTF-16 to UTF-8.
>
> Signed-off-by: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
> ---
>  grub-core/fs/f2fs.c | 24 +++++-------------------
>  1 file changed, 5 insertions(+), 19 deletions(-)
>
> diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
> index 429a3db83..827a8c196 100644
> --- a/grub-core/fs/f2fs.c
> +++ b/grub-core/fs/f2fs.c
> @@ -1251,25 +1251,10 @@ grub_f2fs_close (grub_file_t file)
>    return GRUB_ERR_NONE;
>  }
>
> -static grub_uint8_t *
> -grub_f2fs_utf16_to_utf8 (grub_uint16_t *in_buf_le)
> +static char *
> +grub_f2fs_utf16_to_utf8 (grub_uint16_t *in_buf_le, grub_size_t len)
>  {
> -  grub_uint16_t in_buf[MAX_VOLUME_NAME];
> -  grub_uint8_t *out_buf;
> -  int len =3D 0;
> -
> -  out_buf =3D grub_malloc (MAX_VOLUME_NAME * GRUB_MAX_UTF8_PER_UTF16 + 1=
);
> -  if (!out_buf)
> -    return NULL;
> -
> -  while (*in_buf_le !=3D 0 && len < MAX_VOLUME_NAME) {
> -    in_buf[len] =3D grub_le_to_cpu16 (in_buf_le[len]);
> -    len++;
> -  }
> -
> -  *grub_utf16_to_utf8 (out_buf, in_buf, len, UTF16_CPU) =3D '\0';
> -
> -  return out_buf;
> +  return (char *) grub_utf16_to_utf8_alloc (in_buf_le, len, UTF16_LE);
>  }
>
>  #if __GNUC__ >=3D 9
> @@ -1287,7 +1272,8 @@ grub_f2fs_label (grub_device_t device, char **label=
)
>
>    data =3D grub_f2fs_mount (disk);
>    if (data)
> -    *label =3D (char *) grub_f2fs_utf16_to_utf8 (data->sblock.volume_nam=
e);
> +    *label =3D grub_f2fs_utf16_to_utf8 (data->sblock.volume_name,
> +                                     MAX_VOLUME_NAME);
>    else
>      *label =3D NULL;
>
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d0e31006038a1189
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Same as other similar patches: maybe change call sites an=
d remove function altogether?</div><br><div class=3D"gmail_quote"><div dir=
=3D"ltr" class=3D"gmail_attr">Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzm=
ichev &lt;<a href=3D"mailto:vitaly.kuzmichev@rtsoft.de">vitaly.kuzmichev@rt=
soft.de</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>Transform grub_f2fs_utf16_to_utf8() function to use<br>
grub_utf16_to_utf8_alloc() helper function to convert volume label<br>
from UTF-16 to UTF-8.<br>
<br>
Signed-off-by: Vitaly Kuzmichev &lt;<a href=3D"mailto:vitaly.kuzmichev@rtso=
ft.de" target=3D"_blank" rel=3D"noreferrer">vitaly.kuzmichev@rtsoft.de</a>&=
gt;<br>
---<br>
=C2=A0grub-core/fs/f2fs.c | 24 +++++-------------------<br>
=C2=A01 file changed, 5 insertions(+), 19 deletions(-)<br>
<br>
diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c<br>
index 429a3db83..827a8c196 100644<br>
--- a/grub-core/fs/f2fs.c<br>
+++ b/grub-core/fs/f2fs.c<br>
@@ -1251,25 +1251,10 @@ grub_f2fs_close (grub_file_t file)<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0}<br>
<br>
-static grub_uint8_t *<br>
-grub_f2fs_utf16_to_utf8 (grub_uint16_t *in_buf_le)<br>
+static char *<br>
+grub_f2fs_utf16_to_utf8 (grub_uint16_t *in_buf_le, grub_size_t len)<br>
=C2=A0{<br>
-=C2=A0 grub_uint16_t in_buf[MAX_VOLUME_NAME];<br>
-=C2=A0 grub_uint8_t *out_buf;<br>
-=C2=A0 int len =3D 0;<br>
-<br>
-=C2=A0 out_buf =3D grub_malloc (MAX_VOLUME_NAME * GRUB_MAX_UTF8_PER_UTF16 =
+ 1);<br>
-=C2=A0 if (!out_buf)<br>
-=C2=A0 =C2=A0 return NULL;<br>
-<br>
-=C2=A0 while (*in_buf_le !=3D 0 &amp;&amp; len &lt; MAX_VOLUME_NAME) {<br>
-=C2=A0 =C2=A0 in_buf[len] =3D grub_le_to_cpu16 (in_buf_le[len]);<br>
-=C2=A0 =C2=A0 len++;<br>
-=C2=A0 }<br>
-<br>
-=C2=A0 *grub_utf16_to_utf8 (out_buf, in_buf, len, UTF16_CPU) =3D &#39;\0&#=
39;;<br>
-<br>
-=C2=A0 return out_buf;<br>
+=C2=A0 return (char *) grub_utf16_to_utf8_alloc (in_buf_le, len, UTF16_LE)=
;<br>
=C2=A0}<br>
<br>
=C2=A0#if __GNUC__ &gt;=3D 9<br>
@@ -1287,7 +1272,8 @@ grub_f2fs_label (grub_device_t device, char **label)<=
br>
<br>
=C2=A0 =C2=A0data =3D grub_f2fs_mount (disk);<br>
=C2=A0 =C2=A0if (data)<br>
-=C2=A0 =C2=A0 *label =3D (char *) grub_f2fs_utf16_to_utf8 (data-&gt;sblock=
.volume_name);<br>
+=C2=A0 =C2=A0 *label =3D grub_f2fs_utf16_to_utf8 (data-&gt;sblock.volume_n=
ame,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MAX_VOLUME_NAME)=
;<br>
=C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0*label =3D NULL;<br>
<br>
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

--000000000000d0e31006038a1189--


--===============3688638188914566814==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3688638188914566814==--

