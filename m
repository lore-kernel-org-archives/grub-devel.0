Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2FC4DC369AB
	for <grub-devel@archiver.kernel.org>; Mon, 21 Apr 2025 16:40:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u6uBY-0008SY-JS; Mon, 21 Apr 2025 12:39:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u6uBV-0008S9-4S
 for grub-devel@gnu.org; Mon, 21 Apr 2025 12:39:53 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u6uBS-0004AF-Fz
 for grub-devel@gnu.org; Mon, 21 Apr 2025 12:39:52 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-30db2c2c609so46642851fa.3
 for <grub-devel@gnu.org>; Mon, 21 Apr 2025 09:39:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745253586; x=1745858386; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=QuHSor0BS01Cu+l5o+/2vqGCiDL3sp+7Ra6k2rM2nDY=;
 b=guXwPS5vmxVI66c951QGjGoD0t/OOtFnH3HbzF194A6mj1wYpkcsXtZllxkT4YQ6mN
 4n5qDuC9BdWMFFWHHoBCDXBiD855Meo6gQ5ejiI71Ejmq/KHoyehnWPqST49i+YGxQ1V
 1cMfCGwfRYj03I45VLr4H+qBsEzD7gSgzjLvt1IwipDSGSd/WOo8S2C6o2+osbUbJTFg
 b9VKDpKh2fbv+adJFoL8qEu6tU8zb4t1l+JKWDF4g0AsWgvjCsnJISuiHbIN47iXftDg
 n5uU7albu+TlT6KmuLpGJhffY7Xj0cEDVF2utuA6Ff/CNtwPcfbsvgRoZDtOiUXZV1Fo
 5JmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745253586; x=1745858386;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=QuHSor0BS01Cu+l5o+/2vqGCiDL3sp+7Ra6k2rM2nDY=;
 b=NDgrm2lFDx/ufxQzaNzglwMMti9VnxIj/myAz5I+So2h3QiXF4nqj/XvT2YOfO3rSU
 QHfrDJnvV3QQ8lCeJ8k0CTLvY8KISX7fIR21bwDP+9W1KWncunPDzk5wmrPnwXNe4cez
 h7Nb2GNUQih30+wzVAabz9pLX4d4D4VGs70USbKcIlJ34d7fnTkXkAGOBa/lQUaPK6Z4
 2FpSOLDMw4Zv1x4+yo5RMwHt9CPmyBJ0CZ+frydUWaEpaYVL08PHmJuRmka1Kqn/izE4
 mZZQRflXCPx0LCDVj3NDO7BCj+Q/adAyiC/mf/pjYu7YWbkKofjCRmUw4HIXEFVqtqJ4
 bV2Q==
X-Gm-Message-State: AOJu0YzyJmgSRk2whxwFS7ZTpblVR1xKqpqGxGvJbMnP9JCHK0WAOFSb
 RFNgYqJFwN1qS8P4WSOXAYwkTVcsJlc6Rl5jB4yICDGUOex1c9HnEkgU5AVrdEDJGfZsjRl2qy8
 p+0yf5/cpfttPr3qFhyBtZsuEQQaZU9Op
X-Gm-Gg: ASbGncuVXnkAdAsAPv4ffGaBx6GgEzKKvXm7zpjB785NZc4rCEdb8ZXEEGvtPyVKfK2
 nXQtNXqUdU3yvIG65kJUa9+UMU6oLNsrD42JJER5V/5Z2ZB89zgJEBhCdbpLovpVBPCBJOh4D/+
 14PnIJYeESrs9XLy8ZE2SvHw==
X-Google-Smtp-Source: AGHT+IHwXbzYxqHShwhC7uiiq8QZUR8BV187bJ7ITuZp8V/XPWtxKbCwBicjqIad7JXpXLX1AkYlfijaaYTxYJyjjfw=
X-Received: by 2002:a05:651c:30d5:b0:30c:50fd:9afe with SMTP id
 38308e7fff4ca-310904db007mr38132781fa.9.1745253585750; Mon, 21 Apr 2025
 09:39:45 -0700 (PDT)
MIME-Version: 1.0
References: <20250421153310.1639775-1-adriano.cordova@canonical.com>
In-Reply-To: <20250421153310.1639775-1-adriano.cordova@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 21 Apr 2025 19:39:35 +0300
X-Gm-Features: ATxdqUFTmQhMRDawl89H8AU_7TORLrnbrTmw1d-5lqo3WPV8zTnue3ROEqq2Gqs
Message-ID: <CAEaD8JNkJrKzTbbOBrsaPSvPSVgeLd2yzHPemNrx4e+bz=xgoA@mail.gmail.com>
Subject: Re: [PATCH 0/2] kern/efi/mm.c: add range check on risc-v
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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
Content-Type: multipart/mixed; boundary="===============3837351282362418881=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3837351282362418881==
Content-Type: multipart/alternative; boundary="0000000000000594a706334c8432"

--0000000000000594a706334c8432
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I believe the problem you describe is fixed by series of patches '[PATCH
0/3] Use -shared compilation instead of -Wl,-r'. Can you try them?

Regards
Vladimir 'phcoder' Serbinenko

Le lun. 21 avr. 2025, 18:56, Adriano Cordova <adrianox@gmail.com> a =C3=A9c=
rit :

> The current grub risc-v ELF loader does not support some of the
> relocations produced by -mcmodel=3Dlarge (e.g. when compiled with
> -mcmodel=3Dlarge grub-mkimage returns 'error: relocation 0x2b is
> not implemented yet.'), so it has to be compiled with
> -mcmodel=3Dmedany, which only works if the grub code fits in 2GiB.
> The following patches add a range check to the grub EFI memory
> allocator to ensure this.
>
> Adriano Cordova (2):
>   kern/efi/mm.c: Add optional range check
>   kern/efi/mm.c: use GRUB_MM_ADD_REGION_IN_RANGE on risc-v
>
>  grub-core/kern/efi/mm.c | 60 ++++++++++++++++++++++++++++++++++++++---
>  include/grub/mm.h       |  1 +
>  2 files changed, 57 insertions(+), 4 deletions(-)
>
> --
> 2.48.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000594a706334c8432
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>I believe the problem you describe is fixed by serie=
s of patches &#39;[PATCH 0/3] Use -shared compilation instead of -Wl,-r&#39=
;. Can you try them?</div><div><br></div><div data-smartmail=3D"gmail_signa=
ture">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div></div><br><=
div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"g=
mail_attr">Le lun. 21 avr. 2025, 18:56, Adriano Cordova &lt;<a href=3D"mail=
to:adrianox@gmail.com">adrianox@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></=
div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">The current grub risc-v ELF loader does =
not support some of the<br>
relocations produced by -mcmodel=3Dlarge (e.g. when compiled with<br>
-mcmodel=3Dlarge grub-mkimage returns &#39;error: relocation 0x2b is<br>
not implemented yet.&#39;), so it has to be compiled with<br>
-mcmodel=3Dmedany, which only works if the grub code fits in 2GiB.<br>
The following patches add a range check to the grub EFI memory<br>
allocator to ensure this.<br>
<br>
Adriano Cordova (2):<br>
=C2=A0 kern/efi/mm.c: Add optional range check<br>
=C2=A0 kern/efi/mm.c: use GRUB_MM_ADD_REGION_IN_RANGE on risc-v<br>
<br>
=C2=A0grub-core/kern/efi/mm.c | 60 ++++++++++++++++++++++++++++++++++++++--=
-<br>
=C2=A0include/grub/mm.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A02 files changed, 57 insertions(+), 4 deletions(-)<br>
<br>
-- <br>
2.48.1<br>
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

--0000000000000594a706334c8432--


--===============3837351282362418881==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3837351282362418881==--

