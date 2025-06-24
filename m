Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D4DE6C77B7F
	for <grub-devel@archiver.kernel.org>; Tue, 24 Jun 2025 17:37:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uU7a2-000710-Dn; Tue, 24 Jun 2025 13:37:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uU7Zz-00070T-Ou
 for grub-devel@gnu.org; Tue, 24 Jun 2025 13:37:07 -0400
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uU7Zw-0000Zd-Gf
 for grub-devel@gnu.org; Tue, 24 Jun 2025 13:37:06 -0400
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-ae0bc7aa21bso42977866b.2
 for <grub-devel@gnu.org>; Tue, 24 Jun 2025 10:37:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1750786622; x=1751391422; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=n3oC7ahTE114PA7vzX0YpOB0BEVLWq4ru/WZw6MCum4=;
 b=WCTDB/qNwwbx/HQ8MGUh4noKJbpAgaUzfI5OH6oej2aOiuxe7ZMsgF2/JznU/jzfHC
 P1S0QD6AaTg0+Bjl/YtiZC4+ya9B6yWUPKCcuPouKL4IVAA01AQ517RHpVUD5l/xDKzk
 EE5+YrI9SCK6mmHhywx97wA2aLt/KC5b4YT0na4hBVGQlwOh0nSZT+ZP/+7PzWDRwLSP
 GJuVtE55MbzxbM3abeI0oKbV3K+Dp2bENIl57R1Ykh9m4DAFz7dfYTk7nTJKx/wwQm4S
 plyAqd8AHkXA3EfpiCyQjwALt5Rd9xZqrLhPyjfTEvPkB0lRRvu37+BW+a/yJDTQFCzm
 MWPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750786622; x=1751391422;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=n3oC7ahTE114PA7vzX0YpOB0BEVLWq4ru/WZw6MCum4=;
 b=qjNWi0wdmrEUo76/MZ9jqQo0mY/mM/nOMnb5yi3xXmRi8gVRBUVOhPDXN+PzobpH1b
 zJaR9ZrCkdZm9hR4qroL5Wb5WdSvzGN1dp9Tlv2vzGvZCiNvLCcpcxHX5gezgkB3U8l3
 6SbUxpk8j55ewx8cda8M0rVcMKJvTTLjVr9XrxvkaQFsSqSs+MROaBZxhVCu8ZBgbFJc
 eUPjkFaTFCdrPWukrEiXjybuCSnegx/vvwSEIuL1reR6fzwJzbzC7WVYp+2UEO+NSZKL
 uGe5LxagAfCOSqaoe7Vof3JYYyPR2KD1ZiBTWKt4Z8HwaPNTJbK/sRBkpsZYUjwPLFqc
 /Yrw==
X-Gm-Message-State: AOJu0YwAOlew6ba7vmg0HEOnyZfsCzJ+Yp6W7CTjYnlyAAi4PSYAUyje
 uNFdspmpZx3bDmB9hclS46hm2UTOVmU5DGN/++X2V+x+vCarM6vsjwD2Xni2ygPgBc7bdAMMTK1
 kXLmQLSfvjUcVVWWvKFVYInRInden+g4=
X-Gm-Gg: ASbGncuWJvPWJ46651A5B83KjSpv5Jct1LWbxhPTtmFszhaYRFwajiGehxbLud4nICz
 7BpQUuTMFEKQBvjdp8OByIol7FpgjewpYvLsGkYjBr631qPoe4Y4P9x369KEa86tof4g8a3i2Mn
 Uu8zdOm3xg4MjOYH8Em4z2c+h4BkQAjNbHLrDnM7Pos8o=
X-Google-Smtp-Source: AGHT+IEIP0m1hX9HigZ2weKt4wcHjsuB18XuFR1fv2wpoMJmpwY2qRo9nrbmDN4rb1TiccFzuAdlIDRFPQAK7VnXVBg=
X-Received: by 2002:a17:906:d89:b0:ade:44f8:569 with SMTP id
 a640c23a62f3a-ae0bee01c9dmr11562766b.42.1750786621701; Tue, 24 Jun 2025
 10:37:01 -0700 (PDT)
MIME-Version: 1.0
References: <20250611031546.450792-1-adhamilt@gmail.com>
 <CAJ0EP41QPy19E8K1b1_y5m7Mwt9C7fZQ9w-jDmMYBAq4kRwrcQ@mail.gmail.com>
In-Reply-To: <CAJ0EP41QPy19E8K1b1_y5m7Mwt9C7fZQ9w-jDmMYBAq4kRwrcQ@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Tue, 24 Jun 2025 12:36:49 -0500
X-Gm-Features: AX0GCFuGjC-NFlR3a6qFNomA3J9Pr9h8-MN2w3TkthdX_0OpVuwyvxngAgttX3Y
Message-ID: <CA+04=DYhQ=BkgG0gDH_0tKfO=Gx=_RAcK=e8uYBKRmEhr1ZDtA@mail.gmail.com>
Subject: Re: [PATCH 0/2] build: Fixes to Building from dist Archive
To: Mike Gilbert <floppym@gentoo.org>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x632.google.com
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
Content-Type: multipart/mixed; boundary="===============6061034046210111119=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6061034046210111119==
Content-Type: multipart/alternative; boundary="000000000000aa06c7063854c6f9"

--000000000000aa06c7063854c6f9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Apologies, my mistake.

Thanks,
Andrew

On Tue, Jun 24, 2025 at 12:27=E2=80=AFPM Mike Gilbert <floppym@gentoo.org> =
wrote:

> On Tue, Jun 10, 2025 at 11:15=E2=80=AFPM Andrew Hamilton <adhamilt@gmail.=
com>
> wrote:
> >
> > Fix several issues with attempting to create and build from the
> > GRUB 'dist' archive.
> >
> > 1. extra_deps.lst is now automatically generated so remove this
> > from the archive to avoid a dependency on running make first.
> >
> > 2. Add additional header files to the dist archive.
> >
> > The first patch is a resend of Mike Gilbert's from:
> > https://mail.gnu.org/archive/html/grub-devel/2025-03/msg00223.html
>
> Thanks for getting this merged; I am at a loss as to why my patch was
> ignored for months.
>
> In the future, please maintain the Author when resending patches from
> other people.
>

--000000000000aa06c7063854c6f9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Apologies, my mistake.</div><div dir=3D"auto"><br></div><=
div dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew</div><div><br><div c=
lass=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_=
attr">On Tue, Jun 24, 2025 at 12:27=E2=80=AFPM Mike Gilbert &lt;<a href=3D"=
mailto:floppym@gentoo.org">floppym@gentoo.org</a>&gt; wrote:<br></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">On Tue, Jun 10, 2025 at 11:15=E2=80=AFPM Andrew H=
amilton &lt;<a href=3D"mailto:adhamilt@gmail.com" target=3D"_blank">adhamil=
t@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Fix several issues with attempting to create and build from the<br>
&gt; GRUB &#39;dist&#39; archive.<br>
&gt;<br>
&gt; 1. extra_deps.lst is now automatically generated so remove this<br>
&gt; from the archive to avoid a dependency on running make first.<br>
&gt;<br>
&gt; 2. Add additional header files to the dist archive.<br>
&gt;<br>
&gt; The first patch is a resend of Mike Gilbert&#39;s from:<br>
&gt; <a href=3D"https://mail.gnu.org/archive/html/grub-devel/2025-03/msg002=
23.html" rel=3D"noreferrer" target=3D"_blank">https://mail.gnu.org/archive/=
html/grub-devel/2025-03/msg00223.html</a><br>
<br>
Thanks for getting this merged; I am at a loss as to why my patch was<br>
ignored for months.<br>
<br>
In the future, please maintain the Author when resending patches from<br>
other people.<br>
</blockquote></div></div>

--000000000000aa06c7063854c6f9--


--===============6061034046210111119==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6061034046210111119==--

