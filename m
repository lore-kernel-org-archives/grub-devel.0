Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8749FFD8FC2
	for <grub-devel@archiver.kernel.org>; Thu, 26 Feb 2026 14:53:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vvcjz-000621-57; Thu, 26 Feb 2026 09:53:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vvcjy-00061t-Il
 for grub-devel@gnu.org; Thu, 26 Feb 2026 09:53:22 -0500
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vvcjw-0007YP-PA
 for grub-devel@gnu.org; Thu, 26 Feb 2026 09:53:22 -0500
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-59e614b3dbcso1104432e87.2
 for <grub-devel@gnu.org>; Thu, 26 Feb 2026 06:53:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1772117598; cv=none;
 d=google.com; s=arc-20240605;
 b=CIPqL7rd4527g3jBNH8a8bxs9/sEeBJaTVM3N0xLg3cpOEocbwh5VWx/HfAsWe+CPI
 6LI9mgSk9bP4Jn9JFvGfjMMqKyLKPQOJwr/l3OcLeMo8m0Km3TW7peGVHg5UEE6f085o
 RyuTMPaBf6YNoTfHNH/AKZJIali5PbBh395na7SPxyjuIUbYyEMwS2qyzc8Uh2Ov/lcN
 DI4HjS55SklbgYGB++Ttdcn7GK8IPIUd4KmxDPVCWuCpykYfUwcEQotsoZDlzVNYGB9f
 MyUltTSWh2OjLqyrlc8Ti+/V6sBdnq9FihmUrnkMWHiHVS5Kj0CaYDM9A0HDHcpb5nTq
 Pb3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :dkim-signature;
 bh=TQttM4Mif5y6NPNfAOP9GpqG2LSIX79rE4vLJ8ASt9M=;
 fh=pISVtopjlPdgx9oNLoJWnjmq3Pqm8YVUtkp9igxWJFA=;
 b=CWPomkmjEyEk+vcS2m5xJBsyb4ujFBytsWCBdRS4hZ24kk1B9R32+zgPQZv+nUY3yR
 mZA6oNsFB0TTLFTcXj5cVan1eNigH8k9VD67PkAlA3fMVRKCDnkziLfxr1tpzgsL4CTx
 blyHguUz7bnzxq3t47PqPNzuFhzZoYphxql0EBVYZzkpgpbgfrM4iOpLW7mGo4CY9P4b
 eMopr/Q7TAO/Ivn+1SGOQEdjMWdw/CQ03t+PORU5TQCHVHTjdw8osmdXSGXhpDMa8xor
 Nf+O8OVtX6NHqK8m84etchm7V+i/g5eLl8X8qcn2RIqTk+bIfpZnTUvw6HTzUQ+v7xBO
 9S5Q==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772117598; x=1772722398; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=TQttM4Mif5y6NPNfAOP9GpqG2LSIX79rE4vLJ8ASt9M=;
 b=Jis9ztAjTIkOn2AZ5MtYvpG6fq7ImO4eF+HAIQs4CVRpE522IfnxT4Kq+3anUQIgNT
 mkJdT5+eonw0zIr9hPcR7AixRCKNw8Pt3AEHtly8e6+I8o15YOEbOSNNLHR/O3lQyPzn
 Gbdi+Lz80vWu9pEZpt586Ny7zN8TaiOrj1zIntbLo5ljH1SN6j+njmKPbADGRrcxQ9Zl
 XWoRafvR5vKMzcPC7YpunOxXZMjXWNek6atAZ/ZPxNebc8+1P9X8YFZIqfE24eCOrgKr
 eYedJJyEFFO00rt5yH2Gwc4/IeCM5h/utwEyOAjTSjWtrtKO8srdwwncFpdW45ODMp7G
 v4mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772117598; x=1772722398;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=TQttM4Mif5y6NPNfAOP9GpqG2LSIX79rE4vLJ8ASt9M=;
 b=uIfkhfQY027vcM/YxJYDZ+r1lELUzR2JAcg2WmN7O+TrlOfz6XVb7Oz8HsNhPP+gnh
 ZnBlrzBsmyPT5ldwSX4AITVCkl/Y579ro5UmHnYR/ULhMguBTlkQazncOamhk4fWGIkY
 o4vShOBietRsJpNg5R44fCTum+qeqxc3nmY45vyckIRlpx0HmdPer8KhXCpQyVccTpWH
 7J0oczXK+335oJ7RjWoKxHAF8bDyqdSW67KU7wCWN+hADWRDBQhpYwIx+9ve3/2p6h3B
 6/3tqKAue2pNXvDlJR+lw8V3sbvizz3Je0wCBcOAoPgtLh2kRmd/SxIWTlRNCoWB1X5x
 o3nQ==
X-Gm-Message-State: AOJu0YzC9lLh/bxWRhx0XxcZWphoSDW9gkQCXNII37nz2xhCC9sqVTh1
 gwKWuBpLoX67B+a4wcX1Xcn1RdfAaPktZqKupH7tgqVveW7YI3RapRZN0G0OZ1EGxSX3b9XGV57
 JtShRS1Y1L/q46Oq7Jd1B31HH/h9azdZOjp5E
X-Gm-Gg: ATEYQzxoEtl6GS8Rx+6rTovSaWlwcP0l8NPkZxKm6d0SMJZQwbry7e8D2c1cxRr63AY
 sJDrFvKXu+5lqHGBvlCSgM3ZYd5meazx9cQGLYg1fjSUlm5/es7dkeh4ql96EFQrWApjUtvxHT7
 ATiq1mb6OjvwCEyLUE3h4NcRgn1o33aGH7ZArkCsinhQVBVKvCSxCt/5V9TZ1gikaDmBViVXxV7
 jfcLZhkxXDj0PU+NcJSD6zxF1XnDLwwaz9R9Scu54X8/ZBICebGGlzu0aW1GSllXwOZPwJT8Yqx
 SkwtYHfSkx+IiMtbOJdO5VNg+w==
X-Received: by 2002:ac2:4f04:0:b0:5a1:eab:abb9 with SMTP id
 2adb3069b0e04-5a10eabac04mr153677e87.22.1772117597955; Thu, 26 Feb 2026
 06:53:17 -0800 (PST)
MIME-Version: 1.0
References: <20260225130657.397722-1-miklelappo@gmail.com>
In-Reply-To: <20260225130657.397722-1-miklelappo@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 26 Feb 2026 17:53:08 +0300
X-Gm-Features: AaiRm527UK6LRfGxsz_qP9eSoGNYXutSyV_NXAAOJRS-LNVE6i8MnGWz0coo7kg
Message-ID: <CAEaD8JPQc3YqJghpksuMjpM47X0Tp==AXGTrm6LgEzQw1xdH=w@mail.gmail.com>
Subject: Re: [PATCH] loader/efi/fdt: Ensure FDT blob is 8-byte aligned
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::132;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x132.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============1922973451122265194=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1922973451122265194==
Content-Type: multipart/alternative; boundary="000000000000ed2bd8064bbb471a"

--000000000000ed2bd8064bbb471a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Regards
Vladimir 'phcoder' Serbinenko

Le mer. 25 f=C3=A9vr. 2026, 16:48, <miklelappo@gmail.com> a =C3=A9crit :

> From: Mikhail Lappo <miklelappo@gmail.com>
>
> libfdt requires the FDT blob to be 8-byte aligned. The alignment is
> validated in fdt_check_header(), and misaligned blobs may be rejected
> or cause failures on architectures that enforce strict alignment.
>
> Currently the blob is allocated with grub_malloc(), which does not
> guarantee 8-byte alignment.

Actually it does. But I agree that explicit alignment is better. Or did you
experience malloc returning anything less than 16-byte aligned?
Reviewed-By: Vladimir Serbinenko<phcoder@gmail.com>

> Replace it with grub_memalign(8, size)
> to ensure the required alignment.
>
> Signed-off-by: Mikhail Lappo <miklelappo@gmail.com>
> ---
>  grub-core/loader/efi/fdt.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
> index e510b3491..f25d362d3 100644
> --- a/grub-core/loader/efi/fdt.c
> +++ b/grub-core/loader/efi/fdt.c
> @@ -38,6 +38,7 @@ static void *fdt;
>  #define FDT_ADDR_SIZE_EXTRA ((2 * grub_fdt_prop_entry_size
> (sizeof(grub_uint32_t))) + \
>                               sizeof (FDT_ADDR_CELLS_STRING) + \
>                               sizeof (FDT_SIZE_CELLS_STRING))
> +#define FDT_BLOB_ALIGNMENT 8
>
>  static const struct grub_arg_option options_fdtdump[] =3D {
>    {"prop",     'p', 0, N_("Get property."), N_("prop"), ARG_TYPE_STRING}=
,
> @@ -145,7 +146,7 @@ grub_cmd_devicetree (grub_command_t cmd __attribute__
> ((unused)),
>      goto out;
>
>    size =3D grub_file_size (dtb);
> -  blob =3D grub_malloc (size);
> +  blob =3D grub_memalign (FDT_BLOB_ALIGNMENT, size);
>    if (!blob)
>      goto out;
>
> --
> 2.44.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000ed2bd8064bbb471a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><div data-smartmail=3D=
"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div=
><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" clas=
s=3D"gmail_attr">Le mer. 25 f=C3=A9vr. 2026, 16:48,  &lt;<a href=3D"mailto:=
miklelappo@gmail.com">miklelappo@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br><=
/div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex">From: Mikhail Lappo &lt;<a href=3D"mail=
to:miklelappo@gmail.com" target=3D"_blank" rel=3D"noreferrer">miklelappo@gm=
ail.com</a>&gt;<br>
<br>
libfdt requires the FDT blob to be 8-byte aligned. The alignment is<br>
validated in fdt_check_header(), and misaligned blobs may be rejected<br>
or cause failures on architectures that enforce strict alignment.<br>
<br>
Currently the blob is allocated with grub_malloc(), which does not<br>
guarantee 8-byte alignment. </blockquote></div></div><div dir=3D"auto">Actu=
ally it does. But I agree that explicit alignment is better. Or did you exp=
erience malloc returning anything less than 16-byte aligned?</div><div dir=
=3D"auto">Reviewed-By: Vladimir Serbinenko&lt;<a href=3D"mailto:phcoder@gma=
il.com">phcoder@gmail.com</a>&gt;</div><div dir=3D"auto"><div class=3D"gmai=
l_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Replace it wi=
th grub_memalign(8, size)<br>
to ensure the required alignment.<br>
<br>
Signed-off-by: Mikhail Lappo &lt;<a href=3D"mailto:miklelappo@gmail.com" ta=
rget=3D"_blank" rel=3D"noreferrer">miklelappo@gmail.com</a>&gt;<br>
---<br>
=C2=A0grub-core/loader/efi/fdt.c | 3 ++-<br>
=C2=A01 file changed, 2 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c<br>
index e510b3491..f25d362d3 100644<br>
--- a/grub-core/loader/efi/fdt.c<br>
+++ b/grub-core/loader/efi/fdt.c<br>
@@ -38,6 +38,7 @@ static void *fdt;<br>
=C2=A0#define FDT_ADDR_SIZE_EXTRA ((2 * grub_fdt_prop_entry_size (sizeof(gr=
ub_uint32_t))) + \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof (FDT_ADDR_CELLS_STRING) + \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof (FDT_SIZE_CELLS_STRING))<br>
+#define FDT_BLOB_ALIGNMENT 8<br>
<br>
=C2=A0static const struct grub_arg_option options_fdtdump[] =3D {<br>
=C2=A0 =C2=A0{&quot;prop&quot;,=C2=A0 =C2=A0 =C2=A0&#39;p&#39;, 0, N_(&quot=
;Get property.&quot;), N_(&quot;prop&quot;), ARG_TYPE_STRING},<br>
@@ -145,7 +146,7 @@ grub_cmd_devicetree (grub_command_t cmd __attribute__ (=
(unused)),<br>
=C2=A0 =C2=A0 =C2=A0goto out;<br>
<br>
=C2=A0 =C2=A0size =3D grub_file_size (dtb);<br>
-=C2=A0 blob =3D grub_malloc (size);<br>
+=C2=A0 blob =3D grub_memalign (FDT_BLOB_ALIGNMENT, size);<br>
=C2=A0 =C2=A0if (!blob)<br>
=C2=A0 =C2=A0 =C2=A0goto out;<br>
<br>
-- <br>
2.44.0<br>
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

--000000000000ed2bd8064bbb471a--


--===============1922973451122265194==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1922973451122265194==--

