Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 081ECD1AD2C
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 08:39:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0zYW-00034e-Bu; Wed, 16 Oct 2024 04:38:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t0zYU-00034T-RS
 for grub-devel@gnu.org; Wed, 16 Oct 2024 04:38:54 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t0zYS-0005P9-FP
 for grub-devel@gnu.org; Wed, 16 Oct 2024 04:38:54 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2fb58980711so25788621fa.0
 for <grub-devel@gnu.org>; Wed, 16 Oct 2024 01:38:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729067930; x=1729672730; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=w0PCbOKU2kqLKDE29hZtWfIt8UnxTtOxZlXCwxywTok=;
 b=I0lc9D7zCMMfp7VQGlYMTd/pKw8PkZfl9LWeckAKxtCMdcOSt12mcfmjC1YylTn5i6
 jEzwDl5Q/AfAjTCisp+11CysnpZTtJY9uKyTFTSb4NwLG9HHQsD7AaDBsc3fV5JQLIQ1
 hficpuI83Uqsa6ySCOdtM/vT17Sqfw9EqN87btmrqpOCJ9WkNczSzrAHk2w3v7Q45N+9
 JVT+H+3WevuZFl8dTss2yD670p8Td0LjrMOJc4hYOhkcjrwXmLF7qhB04CUJM3WWaVgn
 MiVd0GhFvxY7k0si8bZ0HD9VOceEpHDCAo0lUT+HeazusTZBI9ceWg7gdIhGAyoucXU5
 mFig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729067930; x=1729672730;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=w0PCbOKU2kqLKDE29hZtWfIt8UnxTtOxZlXCwxywTok=;
 b=DdtyARugflAt9iaxKNFmR+/YTThZEfqZvt70Ug/toNRo1yLzAhabq1UlaPZGLDpv19
 i88rqImjttg93J7ISBuiSAfeL3Ad6K50Us59e/ZwprTcHiodHZEsddi27xOvgSnRZ+bJ
 e0AFP5INttN+IpDjeIkcKE1j9jJd5/Lxk1CkTESjTcxc3VA3XZe3FRkFptZGtHtrzCGM
 pWEvBSrl3uV7Qb00sBJ+KRNmB9pdBEn0tW+Xdfv131QB5mOjlun47LVDcyrS7TvgF5+G
 Z/rFjfzmsah5Mys809HB5aDF/R1KW4cbXpYyJSZE8HfEOTouWipHx9gR5Jps0jkZVXij
 LMfA==
X-Gm-Message-State: AOJu0YyIOiwtFPWWEjFehRo8FFPWvh2a8+OJ11nB0P7E9NcN5g5vzAe5
 VCyjcoJHCN/Qlrf9wa3tjwPMLwIze0SUOxeaqG+wyCCzerlgyuRhGN1kgNFci9UOnSdDi5FKWMz
 OPYjE6Q29aFVc14DhlSlogwVUyTiAbhec
X-Google-Smtp-Source: AGHT+IF3QmBxBNpxsejk2Ff6rWWWhTU4IK8U+6zjJ8HFAtOuaqXXhN5NQILO3xB1tTyP7wsBmrzWfrS5BsyTmHo4oGg=
X-Received: by 2002:a05:651c:1989:b0:2fb:55f0:2f7b with SMTP id
 38308e7fff4ca-2fb61bbd2bfmr22645561fa.35.1729067930081; Wed, 16 Oct 2024
 01:38:50 -0700 (PDT)
MIME-Version: 1.0
References: <294f651987887311ce4632ab3a5ec43cb00aaf74.camel@kernel.crashing.org>
In-Reply-To: <294f651987887311ce4632ab3a5ec43cb00aaf74.camel@kernel.crashing.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 16 Oct 2024 11:38:38 +0300
Message-ID: <CAEaD8JNSCwnRyS_0BTY2CLff22AfHhHkJR3bmXkwASZJVLQx4w@mail.gmail.com>
Subject: Re: [PATCH] acpi: Fix out of bounds access in
 grub_acpi_xsdt_find_table()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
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
Content-Type: multipart/mixed; boundary="===============0319472829308472203=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0319472829308472203==
Content-Type: multipart/alternative; boundary="000000000000c3e13a062493ff02"

--000000000000c3e13a062493ff02
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-By: Vladimir Serbinenko phcoder@gmail.com

Le mer. 16 oct. 2024, 08:22, Benjamin Herrenschmidt <
benh@kernel.crashing.org> a =C3=A9crit :

> The calculation of the size of the table was incorrect (copy/pasta from
> grub_acpi_rsdt_find_table() I assume...). The entries are 64-bit long.
>
> This causes us to access beyond the end of the table which is causing
> crashes during boot on some systems. Typically this is causing a crash
> on VMWare when using UEFI and enabling serial autodetection, as
>
> grub_acpi_find_table (GRUB_ACPI_SPCR_SIGNATURE);
>
> Will goes past the end of the table (the SPCR table doesn't exits)
>
> Signed-off-by: Benjamin Herrenschmidt <benh@kernel.crashing.org>
> ---
>  grub-core/kern/acpi.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/acpi.c b/grub-core/kern/acpi.c
> index 48ded4e2e..8ff0835d5 100644
> --- a/grub-core/kern/acpi.c
> +++ b/grub-core/kern/acpi.c
> @@ -75,7 +75,7 @@ grub_acpi_xsdt_find_table (struct
> grub_acpi_table_header *xsdt, const char *sig)
>      return 0;
>
>    ptr =3D (grub_unaligned_uint64_t *) (xsdt + 1);
> -  s =3D (xsdt->length - sizeof (*xsdt)) / sizeof (grub_uint32_t);
> +  s =3D (xsdt->length - sizeof (*xsdt)) / sizeof (grub_uint64_t);
>    for (; s; s--, ptr++)
>      {
>        struct grub_acpi_table_header *tbl;
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000c3e13a062493ff02
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-By: Vladimir Serbinenko <a href=3D"mailto:phcode=
r@gmail.com">phcoder@gmail.com</a></div><br><div class=3D"gmail_quote"><div=
 dir=3D"ltr" class=3D"gmail_attr">Le mer. 16 oct. 2024, 08:22, Benjamin Her=
renschmidt &lt;<a href=3D"mailto:benh@kernel.crashing.org">benh@kernel.cras=
hing.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">The calculation of the size of the table was incorrect (copy/pasta from<b=
r>
grub_acpi_rsdt_find_table() I assume...). The entries are 64-bit long.<br>
<br>
This causes us to access beyond the end of the table which is causing<br>
crashes during boot on some systems. Typically this is causing a crash<br>
on VMWare when using UEFI and enabling serial autodetection, as<br>
<br>
grub_acpi_find_table (GRUB_ACPI_SPCR_SIGNATURE);<br>
<br>
Will goes past the end of the table (the SPCR table doesn&#39;t exits)<br>
<br>
Signed-off-by: Benjamin Herrenschmidt &lt;<a href=3D"mailto:benh@kernel.cra=
shing.org" target=3D"_blank" rel=3D"noreferrer">benh@kernel.crashing.org</a=
>&gt;<br>
---<br>
=C2=A0grub-core/kern/acpi.c | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/kern/acpi.c b/grub-core/kern/acpi.c<br>
index 48ded4e2e..8ff0835d5 100644<br>
--- a/grub-core/kern/acpi.c<br>
+++ b/grub-core/kern/acpi.c<br>
@@ -75,7 +75,7 @@ grub_acpi_xsdt_find_table (struct<br>
grub_acpi_table_header *xsdt, const char *sig)<br>
=C2=A0 =C2=A0 =C2=A0return 0;<br>
<br>
=C2=A0 =C2=A0ptr =3D (grub_unaligned_uint64_t *) (xsdt + 1);<br>
-=C2=A0 s =3D (xsdt-&gt;length - sizeof (*xsdt)) / sizeof (grub_uint32_t);<=
br>
+=C2=A0 s =3D (xsdt-&gt;length - sizeof (*xsdt)) / sizeof (grub_uint64_t);<=
br>
=C2=A0 =C2=A0for (; s; s--, ptr++)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_acpi_table_header *tbl;<br>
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

--000000000000c3e13a062493ff02--


--===============0319472829308472203==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0319472829308472203==--

