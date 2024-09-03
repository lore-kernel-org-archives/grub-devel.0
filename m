Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3AE7CCD343B
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 14:33:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slUKU-0002Vz-Fz; Tue, 03 Sep 2024 10:16:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slUKK-00020w-91
 for grub-devel@gnu.org; Tue, 03 Sep 2024 10:16:13 -0400
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slUKH-000175-SC
 for grub-devel@gnu.org; Tue, 03 Sep 2024 10:16:11 -0400
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-a7a81bd549eso465910066b.3
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 07:16:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725372967; x=1725977767; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=oE+1TPKfiPlOCOljNJ1VpXkIPo12BYPc3DgsgbFGQp0=;
 b=arrqDMtlGa4VNaXFxZZqEiMQOC5G1zWdHmcf6jsDAWOiW2l45NA08MYLZNGLu7ddMq
 kRn3KCM9nO6FKoPI1MrwsMivMKZEnAva3BUHScoyRGlk1YIi8ZxUVqesWm3cGVk1vyiB
 XIHkrsPBNWc8YQAIDQUYA9ZNg95Sah83pI2heiVw5bMD9pUQV4taxuqbhYtN0JMKPSNk
 +DxIbRLtxP7tDZ1K1SO5pbCNb7Zfo5nbUA03YfP9l0gLAmR+U7Clx9Q/OgTL5Hu6z0v6
 kTLxsP1PFOEzy3BR2beiBGyb8aqiOTdMYAc0fIylrSsrxvqzne91NHmNHj+h4NE4QrN0
 SgCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725372967; x=1725977767;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=oE+1TPKfiPlOCOljNJ1VpXkIPo12BYPc3DgsgbFGQp0=;
 b=vE/S9NGx7GS6vKhAC1V8Wao3ZO8ZS3WS0OczNk+xAd3gx50isc6R4agEucDTfe3/vT
 ceC6sYMcQ1OEO/M/Jft5QG1OQB4bdbsLrEF1m9AdOIR0DhsESZ41hVlym/8yJXBra3vw
 nZQBcYhnJpxq7QSnd9CCYuXir4lSVHW5yNcGPs6JI7OcqbaqPa+1NJcb98X1Qi4kpRvg
 La77Ppf4VFutHXBtjrw0/sbi2eqUgc1Gcd3UTkj/mUwsGVkGi0bmdVT/y4rQ2x1Sr7gx
 gyHC5ykEd+1qlfOLv4HcyTHr8L+3mpp3AL2i/OOQSUqYAxihMNU5XMOsrdrsd0YR3Kac
 uTvg==
X-Gm-Message-State: AOJu0Yy2IYk3GJh2Thh/X2rcKMDy2oGcrPfhlnkpUbDGC+Hw8PVQrpND
 lk0kdlO3qofdJnoxw8ETUBgOvnc374THLjp9z984k4UTt2mGwFPCpU8pX7/2AvHPXs0GwsIxec8
 cIdH+R+5IyrNEd8qd9HECIvop3kuDnDhW
X-Google-Smtp-Source: AGHT+IGVRg1gySOwuJ+EjMcMfYzahMlOl24sZUaNhaseW5h/vKpVs7TwcTt+U28qJhKPy2rZdK3NRDfjtGVTouebVY4=
X-Received: by 2002:a2e:a548:0:b0:2f3:f339:e68d with SMTP id
 38308e7fff4ca-2f64440e5a9mr25652751fa.15.1725371111616; Tue, 03 Sep 2024
 06:45:11 -0700 (PDT)
MIME-Version: 1.0
References: <20240903080033.2047077-1-frediano.ziglio@cloud.com>
In-Reply-To: <20240903080033.2047077-1-frediano.ziglio@cloud.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 3 Sep 2024 16:45:00 +0300
Message-ID: <CAEaD8JNYie76K6kCftONKvPe=et=jHYXBV7fPyocqENBkmZW+w@mail.gmail.com>
Subject: Re: [PATCH] loader/efi: Update comment
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x62f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============4429232015809308442=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4429232015809308442==
Content-Type: multipart/alternative; boundary="00000000000036bad20621374440"

--00000000000036bad20621374440
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: phcoder@gmail.com

Le mar. 3 sept. 2024, 11:02, Frediano Ziglio via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> The function called is grub_utf8_to_utf16.
>
> Signed-off-by: Frediano Ziglio <frediano.ziglio@cloud.com>
> ---
>  grub-core/loader/efi/linux.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
> index bfbd95aee..803d2541d 100644
> --- a/grub-core/loader/efi/linux.c
> +++ b/grub-core/loader/efi/linux.c
> @@ -216,7 +216,7 @@ grub_arch_efi_linux_boot_image (grub_addr_t addr,
> grub_size_t size, char *args)
>
>    grub_dprintf ("linux", "linux command line: '%s'\n", args);
>
> -  /* Convert command line to UCS-2 */
> +  /* Convert command line to UTF-16 */
>    loaded_image =3D grub_efi_get_loaded_image (image_handle);
>    if (loaded_image =3D=3D NULL)
>      {
> --
> 2.46.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000036bad20621374440
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-by: <a href=3D"mailto:phcoder@gmail.com">phcoder=
@gmail.com</a></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">Le mar. 3 sept. 2024, 11:02, Frediano Ziglio via Grub-devel=
 &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=
=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">The function called =
is grub_utf8_to_utf16.<br>
<br>
Signed-off-by: Frediano Ziglio &lt;<a href=3D"mailto:frediano.ziglio@cloud.=
com" target=3D"_blank" rel=3D"noreferrer">frediano.ziglio@cloud.com</a>&gt;=
<br>
---<br>
=C2=A0grub-core/loader/efi/linux.c | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c<br=
>
index bfbd95aee..803d2541d 100644<br>
--- a/grub-core/loader/efi/linux.c<br>
+++ b/grub-core/loader/efi/linux.c<br>
@@ -216,7 +216,7 @@ grub_arch_efi_linux_boot_image (grub_addr_t addr, grub_=
size_t size, char *args)<br>
<br>
=C2=A0 =C2=A0grub_dprintf (&quot;linux&quot;, &quot;linux command line: &#3=
9;%s&#39;\n&quot;, args);<br>
<br>
-=C2=A0 /* Convert command line to UCS-2 */<br>
+=C2=A0 /* Convert command line to UTF-16 */<br>
=C2=A0 =C2=A0loaded_image =3D grub_efi_get_loaded_image (image_handle);<br>
=C2=A0 =C2=A0if (loaded_image =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-- <br>
2.46.0<br>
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

--00000000000036bad20621374440--


--===============4429232015809308442==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4429232015809308442==--

