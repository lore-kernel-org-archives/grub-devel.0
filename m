Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D189C369C2
	for <grub-devel@archiver.kernel.org>; Tue, 22 Apr 2025 21:47:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7LRv-00080J-0n; Tue, 22 Apr 2025 17:46:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u7LRt-000800-Ov
 for grub-devel@gnu.org; Tue, 22 Apr 2025 17:46:37 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u7LRr-00055L-J4
 for grub-devel@gnu.org; Tue, 22 Apr 2025 17:46:37 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-30bfc79ad97so3316721fa.1
 for <grub-devel@gnu.org>; Tue, 22 Apr 2025 14:46:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745358393; x=1745963193; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=7sV5bYIyvfSdks/6zsdiiydsRwWpTQy2lusYrANiWgA=;
 b=IDn3Cze2dRtIGrLG5bV3PMWe+gHmdh5r+TBWdVwahnxPWnnq9vkY7zNQGIoNYxCfmo
 TUfj6xnlK1p/hnb5erY9rT4B86MdSrMgZFBXCfsRvzYd2CZeADPkXqAfLXYKPYWrSml2
 tSAOngVPOFmTg4o5E6bREVGUOj5krZEjxtTpkl8PTDk+LtluirGYnCPC9dnPGUthgxZL
 lqPlChlstRWh4XVJ5JiGnO6M9mklGhYZjpnSlGJzDBeFAZK4Q+ArY4rmZsIlp4x/Gl6W
 qVVHdcP/9JA0vqqtYTnCR2rqzWVA5iELeHkkUzOrM4tA9vz5gEarX0HXfZWlGPDbO4s0
 AKFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745358393; x=1745963193;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=7sV5bYIyvfSdks/6zsdiiydsRwWpTQy2lusYrANiWgA=;
 b=TRoCn4spGrE/epvyoilATue+thCtV/asEyJOFhdkHbBvE/DHTinzveSR5uclwyws2k
 tk/dWbCwnWxbOqzplNvv6UWQG+NBoBC5FqqQL3SUJmaBUGPFrRLZVKSovAJpVmKI/+mD
 dfpDIT29cY49XcUvEaBrNKXXjUlk3lkDIANVM60X0AkLi4xPQYbRkTgP0IdN5dhwfcs7
 UZRrK+uuWzs2I1G7yrh9aVfu2LaQps3mBgAS8vLn+OfP6UTuK/DSASW267hjGkqg5BCP
 A7LuRgBUf0Rf4vO9YKph6v/dFVqHGV+kJRCBKpq9oLkAR59OwS4H19nDZuiJqxEZ2Aw6
 utng==
X-Gm-Message-State: AOJu0YytWCn4v/eMqVbdpj4LjqjZZ+goHP299nFhbMnny/3/sXZ3UCOd
 64PMRi4nwJLlsG7RrJ2qwUbsGo7MkKC/gxEQ481YBKI+z1Igs5FUbKZiNLi5+2Zyw4GNphYxXSy
 sWXvMX4/qRzSMn+SOp+1ncLv7hS4BCm4M
X-Gm-Gg: ASbGncuONQuMpWNDd5B+7QzOykpopo42TsyyKsXuyXl6BSo4H/MPlRcNs+qRcKZ+bgE
 ksdBIvlnqzJsL40ggp+AtITYlQ8Z3ptlNNFL6OLbeI+/iW9JDzSK6auqVuMHvduGK8DCzg5Y6XC
 hu9U4zhzVuCS5+twWTQDmsj0s=
X-Google-Smtp-Source: AGHT+IFMBqBob+N8gQXB6e/YpF2HLMXFu+vd2ZojlfiIETm+Oajwrr5+/mfvoyghZRqjqid47o4sZJcR8hkEGp3By0I=
X-Received: by 2002:a2e:ad13:0:b0:30c:432c:5f36 with SMTP id
 38308e7fff4ca-3166e52bdb7mr1743661fa.5.1745358392755; Tue, 22 Apr 2025
 14:46:32 -0700 (PDT)
MIME-Version: 1.0
References: <20250422203331.947496-1-paymon@encs.concordia.ca>
 <20250422203331.947496-2-paymon@encs.concordia.ca>
In-Reply-To: <20250422203331.947496-2-paymon@encs.concordia.ca>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 23 Apr 2025 00:46:21 +0300
X-Gm-Features: ATxdqUGDU0ohoHVVsvc6yjxYfiHs6fozWr8ooG8Jm5VJHZjinsGWve15rMq3DkE
Message-ID: <CAEaD8JMaOYviYH47h+UOwDkhC=TNrh+oaT+3VN8en107WnPteg@mail.gmail.com>
Subject: Re: [PATCH 2/2] kern/efi/mm: ask for more that 4GB if we need it
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Paymon MARANDI <paymon@encs.concordia.ca>
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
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
Content-Type: multipart/mixed; boundary="===============8726138989917465943=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8726138989917465943==
Content-Type: multipart/alternative; boundary="000000000000018c75063364eb06"

--000000000000018c75063364eb06
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Above 4 GiB is never suitable for 32-bit platforms. 64-bit platforms need
tests and/or analysis. I prefer increasing max address rather than having a
fallback to any_pages. In parallel threads there is already a discussion of
memory allocations on riscv64 and aarch64.

The summary:
i386_efi, arm_efi, riscv32_efi: max address is set to 4GiB-1 and can't be
increased. Any pages is not suitable.
x86_64_efi: currently either 2GiB-1 or 4GiB-1. To increase it we need to
both force mcmodel=3Dlarge and solve mapping problem
ia64_efi: currently set at 4GiB-1. Probably can be increased
arm64_efi: currently at 256TiB-1. Without D128 it's the highest mappable
address on arm64. There is a report that this value causes problem on some
Lenovo systems.
riscv64_efi: value is the same as arm64. I didn't check how MMU works on
riscv64 so can't say if this matches the real limitation or just a
copy-paste mistake. In either case this value already causes some problems
and we need to force mcmodel=3Dlarge first.
loongarch64_efi: 16TiB-1. No idea why. No complaints for it either.

In an ideal world we should use any_pages on all 64-bit systems but as you
can see compiler aspects, MMU limits and firmware bugs limit its usefulness

Regards

Le mar. 22 avr. 2025, 23:34, Paymon MARANDI <paymon@encs.concordia.ca> a
=C3=A9crit :

> earlier version of this didn't count for other archs and actually
> mapping the unmapped memory above 4GB.
>
> this builds on top of the previous patch (by phcoder) in the series and
> hopefully will do all of the above.
>
> Signed-off-by: Paymon MARANDI <paymon@encs.concordia.ca>
> ---
>  grub-core/kern/efi/mm.c | 15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index 60ac7ed00..34615826d 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -178,9 +178,18 @@ grub_efi_allocate_pages_real
> (grub_efi_physical_address_t address,
>  void *
>  grub_efi_allocate_any_pages (grub_efi_uintn_t pages)
>  {
> -  return grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS,
> -                                      pages,
> GRUB_EFI_ALLOCATE_MAX_ADDRESS,
> -                                      GRUB_EFI_LOADER_DATA);
> +  void *ret;
> +  ret =3D grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS, pag=
es,
> +                                      GRUB_EFI_ALLOCATE_MAX_ADDRESS,
> +                                      GRUB_EFI_LOADER_DATA);
> +  if (ret =3D=3D NULL)
> +    {
> +      grub_errno =3D GRUB_ERR_NONE;
> +      ret =3D grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS,
> +                                         pages,
> GRUB_EFI_ALLOCATE_ANY_PAGES,
> +                                         GRUB_EFI_LOADER_DATA);
> +    }
> +  return ret;
>  }
>
>  void *
> --
> 2.49.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000018c75063364eb06
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto"><div>Above 4 GiB is never suitable for =
32-bit platforms. 64-bit platforms need tests and/or analysis. I prefer inc=
reasing max address rather than having a fallback to any_pages. In parallel=
 threads there is already a discussion of memory allocations on riscv64 and=
 aarch64.=C2=A0</div><div dir=3D"auto"><br></div><div dir=3D"auto">The summ=
ary:=C2=A0</div><div dir=3D"auto">i386_efi, arm_efi, riscv32_efi: max addre=
ss is set to 4GiB-1 and can&#39;t be increased. Any pages is not suitable.<=
/div><div dir=3D"auto">x86_64_efi: currently either 2GiB-1 or 4GiB-1. To in=
crease it we need to both force mcmodel=3Dlarge and solve mapping problem</=
div><div dir=3D"auto">ia64_efi: currently set at 4GiB-1. Probably can be in=
creased</div><div dir=3D"auto">arm64_efi: currently at 256TiB-1. Without D1=
28 it&#39;s the highest mappable address on arm64. There is a report that t=
his value causes problem on some Lenovo systems.=C2=A0</div><div dir=3D"aut=
o">riscv64_efi: value is the same as arm64. I didn&#39;t check how MMU work=
s on riscv64 so can&#39;t say if this matches the real limitation or just a=
 copy-paste mistake. In either case this value already causes some problems=
 and we need to force mcmodel=3Dlarge first.</div><div dir=3D"auto">loongar=
ch64_efi: 16TiB-1. No idea why. No complaints for it either.</div><div dir=
=3D"auto"><br></div><div dir=3D"auto">In an ideal world we should use any_p=
ages on all 64-bit systems but as you can see compiler aspects, MMU limits =
and firmware bugs limit its usefulness</div><div><br></div><div data-smartm=
ail=3D"gmail_signature">Regards</div></div><br><div class=3D"gmail_quote"><=
div dir=3D"ltr" class=3D"gmail_attr">Le mar. 22 avr. 2025, 23:34, Paymon MA=
RANDI &lt;<a href=3D"mailto:paymon@encs.concordia.ca" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">paymon@encs.concordia.ca</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">earlier version of this didn&#=
39;t count for other archs and actually<br>
mapping the unmapped memory above 4GB.<br>
<br>
this builds on top of the previous patch (by phcoder) in the series and<br>
hopefully will do all of the above.<br>
<br>
Signed-off-by: Paymon MARANDI &lt;<a href=3D"mailto:paymon@encs.concordia.c=
a" rel=3D"noreferrer noreferrer noreferrer" target=3D"_blank">paymon@encs.c=
oncordia.ca</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/efi/mm.c | 15 ++++++++++++---<br>
=C2=A01 file changed, 12 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index 60ac7ed00..34615826d 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -178,9 +178,18 @@ grub_efi_allocate_pages_real (grub_efi_physical_addres=
s_t address,<br>
=C2=A0void *<br>
=C2=A0grub_efi_allocate_any_pages (grub_efi_uintn_t pages)<br>
=C2=A0{<br>
-=C2=A0 return grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS,<b=
r>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pages, GRUB_EFI=
_ALLOCATE_MAX_ADDRESS,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_EFI_LOADER=
_DATA);<br>
+=C2=A0 void *ret;<br>
+=C2=A0 ret =3D grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS, =
pages,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_EFI_ALLOCA=
TE_MAX_ADDRESS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_EFI_LOADER=
_DATA);<br>
+=C2=A0 if (ret =3D=3D NULL)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 =C2=A0 ret =3D grub_efi_allocate_pages_real (GRUB_EFI_MAX_US=
ABLE_ADDRESS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pa=
ges, GRUB_EFI_ALLOCATE_ANY_PAGES,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GR=
UB_EFI_LOADER_DATA);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 return ret;<br>
=C2=A0}<br>
<br>
=C2=A0void *<br>
-- <br>
2.49.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer noreferr=
er" target=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.=
org/mailman/listinfo/grub-devel</a><br>
</blockquote></div></div>

--000000000000018c75063364eb06--


--===============8726138989917465943==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8726138989917465943==--

