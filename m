Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98B2EC36010
	for <grub-devel@archiver.kernel.org>; Fri, 11 Apr 2025 11:02:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u3C97-0005FZ-3M; Fri, 11 Apr 2025 07:02:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u3C91-0005E3-GG
 for grub-devel@gnu.org; Fri, 11 Apr 2025 07:02:01 -0400
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u3C8w-0002Qe-9M
 for grub-devel@gnu.org; Fri, 11 Apr 2025 07:01:59 -0400
Received: by mail-lf1-x12f.google.com with SMTP id
 2adb3069b0e04-54993c68ba0so2424289e87.2
 for <grub-devel@gnu.org>; Fri, 11 Apr 2025 04:01:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744369308; x=1744974108; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=hxJP+TBYkNf57XTbvaaikZMwlUG6HqbBG9pMQ/cHLXM=;
 b=F9RQCg9JNM39ijI6GRhOKLJhkmZ4wdouvakxxh4KShgLsk0uswUy5tSIpPUngMAFFx
 aR8HumXPVAS1f2l0E+SKrmh7XVs4EGK2P10lagsnJ4ljiOyIMV/98Ei2UU+GMUABk+zn
 hRGPw19iQbLfqBvVtxy2yRP1HNMsnXEAXJ5sr3Uw9dazb7MTCBezhSiEwl6vHzr43ho0
 RGmCNuPo0SxPPWRQ8wPOfvEy6rKfd4TYkeIerQZazqDsh2rj1hwT43wvvm6EJTtJOf0I
 Pk2tl6a7Ns9TWZk59vDgzNdkU31Ifd832ON8bJDMi3RB4NqJNDR8hns9De0BZtIBO+dD
 gSwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744369308; x=1744974108;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=hxJP+TBYkNf57XTbvaaikZMwlUG6HqbBG9pMQ/cHLXM=;
 b=GPwIz7VF7Y9Ht+V544k89CgHqytPC/J2PMUebIoMnOIBMHrKR8aDdG+0R8xxZeQowJ
 VKUfpAxseY1qiHRDvIrCEGref7pk7+xoc+biH24a6lasg6fpXdEAB0kAm5HkPg/hAsCt
 6rhCW93kStvi28ey5n92tk9aeW3pI25l+czKhoTzq6ZFQHlsQxs5JJjsej0dsttdtn4r
 dpWtSwryjMPPqofGCYOSXoeZqA5+47XOo6Zq0f7Ls30yi7DP7N3l4TSZzOJZXWbqV7yM
 SmP2Ee8zF69gdGwDRNExodql9xsZcwXRUvhkWrINp8KjgHIa9G8rvb9xbRdIEu8lU6Sd
 sgPQ==
X-Gm-Message-State: AOJu0YxyoH9bsyOjFJz4842d2KqctDyTUI/RxnmCmADT/chNJXoRQsJ8
 rf2bF/aRylMGJyU+8PS15p57EHlQkWyJHWJUVmxIgEK7sNmY2PHlhAbbLfyDwORlk0cRkzHVrR6
 YBXfCcxtQQbS1qcWNfp+afHSmY8c=
X-Gm-Gg: ASbGncvlUArNNSFzbVCwcbH1wk8KHOtju03ZqmdaNyEZJdqHmnB2frYHWwziT9jZBRD
 7KO2a6p73fgNgIoVMmoG80QKMVEh3j7o8dDpoJCLHTn4d49StQ36ycIk7rj44LjgEb4uMHlgd81
 m347zVNzt4C0R6AT4sq+c=
X-Google-Smtp-Source: AGHT+IESobHY2p5qHFfQNMYhVPseRodP+KRd2u2skSa1/KGQeSlisUW5MPQ9iRm+DF7NWb+/YmQc9LbNq2kGggOz0RM=
X-Received: by 2002:a05:6512:2253:b0:545:cd5:84d9 with SMTP id
 2adb3069b0e04-54d45289b1dmr833101e87.12.1744369307020; Fri, 11 Apr 2025
 04:01:47 -0700 (PDT)
MIME-Version: 1.0
References: <20250411103820.108548-1-tobias.heider@canonical.com>
In-Reply-To: <20250411103820.108548-1-tobias.heider@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 11 Apr 2025 14:01:34 +0300
X-Gm-Features: ATxdqUF8604F0Fz7Vb2i7ylwg926UtLC8mZOAoThb6A-FZI8Xzv1NAZLgZOnTM8
Message-ID: <CAEaD8JMqxzDSRh4tuM7xCP-gLsWU5bPt_QTPdvRnW429DeCVvA@mail.gmail.com>
Subject: Re: [PATCH] kern/efi/mm: try allocating in the lower 4GB first
To: Tobias Heider <tobias.heider@canonical.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>, steev@kali.org
Received-SPF: pass client-ip=2a00:1450:4864:20::12f;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12f.google.com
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
Content-Type: multipart/mixed; boundary="===============3252785360050408085=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3252785360050408085==
Content-Type: multipart/alternative; boundary="000000000000e6fc5e06327ea0be"

--000000000000e6fc5e06327ea0be
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

How early is this bug? Do you see "Welcome to GRUB"? Does recompiling with
fPIC help? Do you have memory map dump and paging table dump?

Regards
Vladimir 'phcoder' Serbinenko

Le ven. 11 avr. 2025, 13:39, Tobias Heider <tobias.heider@canonical.com> a
=C3=A9crit :

> On arm64 we can't restrict memory usage below 0xffffffff as we do
> on x86 because there is no guarantee memory in that range exists
> at all (an example is Apple Silicon).
> Instead, try to allocate in the lower 4GB range first and fall
> back to the entire available address space if that did not work.
>
> This fixes a bug on Snapdragon X Elite devices such as the Lenovo
> Thinkpad T14s which crashes when accessing memory above 0xffffffff.
>
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---
>
>  For previous discussion see
>  https://lists.gnu.org/archive/html/grub-devel/2025-04/msg00072.html
>
>  In contrast to the previous patch this one affects all archs.
>  It seems generally safe not to limit it to arm64 with the fallback
>  to the old behaviour but I'd be interested to hear if there are any
>  concerns.
>  Tested on a Snapdragon X Elite and Macbook M2 Air.
>
>  grub-core/kern/efi/mm.c | 16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index df238b165..029d975dd 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -168,9 +168,19 @@ grub_efi_allocate_pages_real
> (grub_efi_physical_address_t address,
>  void *
>  grub_efi_allocate_any_pages (grub_efi_uintn_t pages)
>  {
> -  return grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS,
> -                                      pages,
> GRUB_EFI_ALLOCATE_MAX_ADDRESS,
> -                                      GRUB_EFI_LOADER_DATA);
> +  void *ret;
> +
> +  ret =3D grub_efi_allocate_pages_real (0xffffffff,
> +                                     pages, GRUB_EFI_ALLOCATE_MAX_ADDRES=
S,
> +                                     GRUB_EFI_LOADER_DATA);
> +  if (ret =3D=3D NULL)
> +    {
> +      grub_errno =3D GRUB_ERR_NONE;
> +      ret =3D grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS,
> +                                         pages,
> GRUB_EFI_ALLOCATE_MAX_ADDRESS,
> +                                         GRUB_EFI_LOADER_DATA);
> +    }
> +  return ret;
>  }
>
>  void *
> --
> 2.48.1
>
>

--000000000000e6fc5e06327ea0be
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>How early is this bug? Do you see &quot;Welcome to G=
RUB&quot;? Does recompiling with fPIC help? Do you have memory map dump and=
 paging table dump?</div><div><br></div><div data-smartmail=3D"gmail_signat=
ure">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div></div><br><d=
iv class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gm=
ail_attr">Le ven. 11 avr. 2025, 13:39, Tobias Heider &lt;<a href=3D"mailto:=
tobias.heider@canonical.com">tobias.heider@canonical.com</a>&gt; a =C3=A9cr=
it=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">On arm64 we can&#39;t res=
trict memory usage below 0xffffffff as we do<br>
on x86 because there is no guarantee memory in that range exists<br>
at all (an example is Apple Silicon).<br>
Instead, try to allocate in the lower 4GB range first and fall<br>
back to the entire available address space if that did not work.<br>
<br>
This fixes a bug on Snapdragon X Elite devices such as the Lenovo<br>
Thinkpad T14s which crashes when accessing memory above 0xffffffff.<br>
<br>
Signed-off-by: Tobias Heider &lt;<a href=3D"mailto:tobias.heider@canonical.=
com" target=3D"_blank" rel=3D"noreferrer">tobias.heider@canonical.com</a>&g=
t;<br>
---<br>
<br>
=C2=A0For previous discussion see<br>
=C2=A0<a href=3D"https://lists.gnu.org/archive/html/grub-devel/2025-04/msg0=
0072.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gn=
u.org/archive/html/grub-devel/2025-04/msg00072.html</a><br>
<br>
=C2=A0In contrast to the previous patch this one affects all archs.<br>
=C2=A0It seems generally safe not to limit it to arm64 with the fallback<br=
>
=C2=A0to the old behaviour but I&#39;d be interested to hear if there are a=
ny<br>
=C2=A0concerns.<br>
=C2=A0Tested on a Snapdragon X Elite and Macbook M2 Air.<br>
<br>
=C2=A0grub-core/kern/efi/mm.c | 16 +++++++++++++---<br>
=C2=A01 file changed, 13 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index df238b165..029d975dd 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -168,9 +168,19 @@ grub_efi_allocate_pages_real (grub_efi_physical_addres=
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
+<br>
+=C2=A0 ret =3D grub_efi_allocate_pages_real (0xffffffff,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pages, GRUB_EFI_=
ALLOCATE_MAX_ADDRESS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_LOADER_=
DATA);<br>
+=C2=A0 if (ret =3D=3D NULL)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 =C2=A0 ret =3D grub_efi_allocate_pages_real (GRUB_EFI_MAX_US=
ABLE_ADDRESS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pa=
ges, GRUB_EFI_ALLOCATE_MAX_ADDRESS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GR=
UB_EFI_LOADER_DATA);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 return ret;<br>
=C2=A0}<br>
<br>
=C2=A0void *<br>
-- <br>
2.48.1<br>
<br>
</blockquote></div>

--000000000000e6fc5e06327ea0be--


--===============3252785360050408085==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3252785360050408085==--

