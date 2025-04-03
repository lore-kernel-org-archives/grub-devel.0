Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 135F3C3600C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 22:56:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0TTT-0002we-AJ; Thu, 03 Apr 2025 18:55:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0TTR-0002wR-KX
 for grub-devel@gnu.org; Thu, 03 Apr 2025 18:55:50 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0TTP-0001Xp-Di
 for grub-devel@gnu.org; Thu, 03 Apr 2025 18:55:49 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-30613802a59so14549381fa.0
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 15:55:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743720945; x=1744325745; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=8LPWuVf0UoPBxtDlS5I0uzbqHrLRcngL7ezkUbEnqC0=;
 b=e9t62NLa+kOFT+XqGOml6iS0WUNBcjtGEyd1Wi4vWHmxjmq36xDVznW9NDA5NbQ0ne
 +sclTWwrzxPwZYtPNBbw4KUjTkp//IXOyLJqVEw1jJPWS8QZ5k23azY7cjKqyJCVufE9
 ButLyS5jL+tSF20UnLy/woHO+1curbzaXeiOT1RtJK121eAv9D42pwqjXPEpzcG9YDSz
 FcWvaEEst0mQqoT6XARsX2W5jnkQRg9c54SyjJ9WVQvtBHwTx7ZGTVDFvMXDeflHEgIm
 BxBsjihoCAWbIUGSXC8BsQdOc+8TyGH/F+dV3jp4hAblybjhlrBc5J6Pf2e+kBBjTey1
 bA5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743720945; x=1744325745;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=8LPWuVf0UoPBxtDlS5I0uzbqHrLRcngL7ezkUbEnqC0=;
 b=fwDJH6itQtDDrhVbXP9wnFSPK9xRW3SlQ6wpv/bLcRkqmMuXjpFRfrhVXb68cKspOV
 FMAz503slQFY1DbdlDlTrhiIVnICyQsCO2vE78D1LZdWy8GbjLKlz69+l8iLzVYXh65q
 5YnI5z8xuRkldKW9ci7zB7sUwpj8zkYNEpTRnXyLz7+j2XV1k5XTAAN7hNyx4G7p+a5V
 AO5ZRNX2Mvl3ojs2q996Mj+IGtQ1U3RddGKl9u2k8g4jNxhigmfqAmpA5LNkTVxsaX2I
 A4KvyJnmWXsa91orO1VV4AxBrxNUDdm3t4/hgd5u4252WR7qWR584oXuBT/5CNjnQxVq
 HtBg==
X-Gm-Message-State: AOJu0YwebL5LBoQXIX34Ccc3jO3lbHolFqtekEnpZHfaFbiRmmBXUBUE
 qnFXZfaHChcbfSosOZiYq52O4TmdTggG92edsz5G5G+JK8Wo/wHrNmtkYEZ/RhgCdzk/TjgcaZ7
 rG9gEt7HsoJY/Qq6/xdob8omCAUU=
X-Gm-Gg: ASbGncvEs26DDs9DaHuVB6OhvjfAFcSem4z0tQDyUQJE4m/v/Ukg2W18vG4wk6K37d/
 3eyjL7T2DNVluMzcjIndnE93BZZ6wR7/hURHRZQMRhdJImMsu/YT5Lx6JfQQd1iPi5ToDFW1ueA
 s4dfV5xQzk9+ctYr/ndbwz7tis
X-Google-Smtp-Source: AGHT+IHWCOXj9daGd9paX5Y8isTvTfsqg0zJaQOabJgmOp/R3/xSeyOs8q5ExZgcdvuDX05aPcWqWGFOzrsRKjdtvpo=
X-Received: by 2002:a05:651c:1464:b0:30b:ee78:79d2 with SMTP id
 38308e7fff4ca-30f0c061b2bmr1346081fa.36.1743720945223; Thu, 03 Apr 2025
 15:55:45 -0700 (PDT)
MIME-Version: 1.0
References: <20250401125921.2794962-1-phcoder@gmail.com>
 <20250401125921.2794962-6-phcoder@gmail.com>
 <20250403151906.ki66arncpv2chtgq@tomti.i.net-space.pl>
In-Reply-To: <20250403151906.ki66arncpv2chtgq@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 4 Apr 2025 01:55:35 +0300
X-Gm-Features: ATxdqUF6Dqv3cSuskhlx0nZZ-_s3BADwfTZNIFleDcP2y8U_1Xgl6iOJ2FOLxAQ
Message-ID: <CAEaD8JP+OxntYE5c5iGejriT4BZmsgbdNNY0r27kDT6u58Ab4w@mail.gmail.com>
Subject: Re: [PATCH 6/7] libgcrypt: Fix coverity warnings
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
Content-Type: multipart/mixed; boundary="===============5451507612639425830=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5451507612639425830==
Content-Type: multipart/alternative; boundary="0000000000008710960631e7ab9b"

--0000000000008710960631e7ab9b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 3 avr. 2025, 18:19, Daniel Kiper <dkiper@net-space.pl> a =C3=A9crit=
 :

> On Tue, Apr 01, 2025 at 03:58:57PM +0300, Vladimir Serbinenko wrote:
>
> Please split this patch into (probably) three and add CID to each one.
> Good example is in commit 4dc616657 (loader/i386/bsd: Use safe math to
> avoid underflow). Of course patches should land in
> grub-core/lib/libgcrypt-patches.
>
Done

>
> Did you report these issues to libgcrypt maintainers?
>
Not yet

>
> And...
>
>   Applying: libgcrypt: Fix coverity warnings
>   .git/rebase-apply/patch:17: space before tab in indent.
>           int n =3D (a->sign+7)/8;
>   .git/rebase-apply/patch:18: space before tab in indent.
>           void *p =3D _gcry_is_secure(a->d)? xtrymalloc_secure (n)
>   .git/rebase-apply/patch:23: space before tab in indent.
>           memcpy( p, a->d, n );
>   .git/rebase-apply/patch:24: space before tab in indent.
>           b =3D mpi_set_opaque( NULL, p, a->sign );
>   .git/rebase-apply/patch:33: trailing whitespace.
>
>   warning: squelched 2 whitespace errors
>   warning: 7 lines add whitespace errors.
>
> By the way, when I run bootstrap I can these warnings:
>
>   Importing libgcrypt...
>   WARNING: C file isn't a module: blake2.c
>   WARNING: C file isn't a module: ecc-curves.c
>   WARNING: C file isn't a module: ecc-ecdh.c
>   WARNING: C file isn't a module: ecc-ecdsa.c
>   WARNING: C file isn't a module: ecc-eddsa.c
>   WARNING: C file isn't a module: ecc-gost.c
>   WARNING: C file isn't a module: ecc-misc.c
>   WARNING: C file isn't a module: ecc-sm2.c
>   WARNING: C file isn't a module: gost-s-box.c
>   WARNING: C file isn't a module: poly1305.c
>   WARNING: C file isn't a module: primegen.c
>
> Daniel
>

--0000000000008710960631e7ab9b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 3 avr. 2025, 18:19, Dani=
el Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>=
&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Tue, =
Apr 01, 2025 at 03:58:57PM +0300, Vladimir Serbinenko wrote:<br>
<br>
Please split this patch into (probably) three and add CID to each one.<br>
Good example is in commit 4dc616657 (loader/i386/bsd: Use safe math to<br>
avoid underflow). Of course patches should land in<br>
grub-core/lib/libgcrypt-patches.<br></blockquote></div></div><div dir=3D"au=
to">Done</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_conta=
iner"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">
<br>
Did you report these issues to libgcrypt maintainers?<br></blockquote></div=
></div><div dir=3D"auto">Not yet</div><div dir=3D"auto"><div class=3D"gmail=
_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
And...<br>
<br>
=C2=A0 Applying: libgcrypt: Fix coverity warnings<br>
=C2=A0 .git/rebase-apply/patch:17: space before tab in indent.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int n =3D (a-&gt;sign+7)/8;<br>
=C2=A0 .git/rebase-apply/patch:18: space before tab in indent.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 void *p =3D _gcry_is_secure(a-&gt;d)? xt=
rymalloc_secure (n)<br>
=C2=A0 .git/rebase-apply/patch:23: space before tab in indent.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy( p, a-&gt;d, n );<br>
=C2=A0 .git/rebase-apply/patch:24: space before tab in indent.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 b =3D mpi_set_opaque( NULL, p, a-&gt;sig=
n );<br>
=C2=A0 .git/rebase-apply/patch:33: trailing whitespace.<br>
<br>
=C2=A0 warning: squelched 2 whitespace errors<br>
=C2=A0 warning: 7 lines add whitespace errors.<br>
<br>
By the way, when I run bootstrap I can these warnings:<br>
<br>
=C2=A0 Importing libgcrypt...<br>
=C2=A0 WARNING: C file isn&#39;t a module: blake2.c<br>
=C2=A0 WARNING: C file isn&#39;t a module: ecc-curves.c<br>
=C2=A0 WARNING: C file isn&#39;t a module: ecc-ecdh.c<br>
=C2=A0 WARNING: C file isn&#39;t a module: ecc-ecdsa.c<br>
=C2=A0 WARNING: C file isn&#39;t a module: ecc-eddsa.c<br>
=C2=A0 WARNING: C file isn&#39;t a module: ecc-gost.c<br>
=C2=A0 WARNING: C file isn&#39;t a module: ecc-misc.c<br>
=C2=A0 WARNING: C file isn&#39;t a module: ecc-sm2.c<br>
=C2=A0 WARNING: C file isn&#39;t a module: gost-s-box.c<br>
=C2=A0 WARNING: C file isn&#39;t a module: poly1305.c<br>
=C2=A0 WARNING: C file isn&#39;t a module: primegen.c<br>
<br>
Daniel<br>
</blockquote></div></div></div>

--0000000000008710960631e7ab9b--


--===============5451507612639425830==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5451507612639425830==--

