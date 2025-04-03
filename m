Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2B80EC3601A
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 22:05:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0SgZ-00008X-53; Thu, 03 Apr 2025 18:05:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0SgW-0008Oz-Fh
 for grub-devel@gnu.org; Thu, 03 Apr 2025 18:05:16 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0SgT-0003yI-Iy
 for grub-devel@gnu.org; Thu, 03 Apr 2025 18:05:16 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-30bef9b04adso12234801fa.1
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 15:05:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743717911; x=1744322711; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=kRlo5z5wsIEOiQcnK2TYuGkg3ZyWpxIviqfejP5Nqv0=;
 b=gxDGGqfnlhvyR0eUoim01lDwrPrLXkibopKNB0Zgdp/NOKDX9PGu1mN+0ERyjRWWLA
 Q/aAilw1hY471j5XjxuE+cNS4U7Qe1Wq0noYq4Xc9BL7kUBY/vWXOxtQyBqvvjsdrBuk
 TTGDg6o/0uxUDo7ozQLH+jEpkbQ/WAaoTgfRMz2OxvEQrRmjbZY9tbWsoS6i4LKx7k6W
 BJaabpyrR3uHIYjSS+7QlZq4B7DQrKbaWzn7DRbDIrJ2EDGDwG/dQ2BXSEyqY3QwwUds
 20ooiC2/sFoKCVuce1JE9xkJWaM+LMxtGF8zcTjMvel2G5NvF3IHqtrZG7JcKf4V+TOJ
 mGZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743717911; x=1744322711;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=kRlo5z5wsIEOiQcnK2TYuGkg3ZyWpxIviqfejP5Nqv0=;
 b=DNkjgaaruWB46pqHpI0jxe3UWR4lglElKP4cT3igW109B12+vrSh2pT+KVASG8ZNN3
 v3uA/Svw4ew627qZ9zuJYMfDMi6+LsaDJxeS8cwKyjDyDbrSiWMyfHDP3F71cR/6cuhA
 Y9mea9lxZ8xsY6iiQJWZeySXawYStNW9WjHxXOuWkwHokrjwHrlhGrY1/y6YW19OjEZI
 ZOiZsu53JQN7ksv6NV2jSGum4MENEHyJKqL2kgei4uNq0mNfQSSRWymzbOT/XEBvzHIf
 3AFDbyaSMvdod/0Ugjvhy3ct0NfnJI3fcNIva1+QxOqXcM0ERBQAgbx2m7eGfEuoYfFr
 r85Q==
X-Gm-Message-State: AOJu0YxAFkTJ56Mu1s6jZflzIfIs9AbsZwzGd/19opHRtlC1Bpq8AfhH
 9qQOf3IxZGtDS94QIAdzEvwYSJD7uD7LOhdANYIP2SG6XzjiC0S4XCIAWSx5rGInndxvhzCgZ1R
 nfjLpL1QtebV5MUz6YDR77jmZZi+YiD9M
X-Gm-Gg: ASbGncuLxQC1JVHGZ5vy3EPxUoPudvuUT6v79JXuMJyXLG3IQBktkn+WkzdmFf1kQey
 NXTj6ATuGeEbZ1cwMpMByrT3F4EqqMWHpeiOivJCmjf+q0AkUNwGKXLohmNSk2OjFwyNBGwkJku
 xlbQMSAtKja/3ljrU5kwTFn80vdoj329WJdHg=
X-Google-Smtp-Source: AGHT+IE0ylX/aHbW3XYu0VK97a/03hMNGjiGNkQ6AU5WCzvNTEWQHd0LQ3Meqf4RZ8uXb8Wyupxzoe+BUckIniCcmM4=
X-Received: by 2002:a05:651c:506:b0:30b:d543:5a71 with SMTP id
 38308e7fff4ca-30f0a0fdc39mr3059151fa.1.1743717910734; Thu, 03 Apr 2025
 15:05:10 -0700 (PDT)
MIME-Version: 1.0
References: <20250401125921.2794962-1-phcoder@gmail.com>
 <20250403144053.d4bql4ez3r75fjap@tomti.i.net-space.pl>
In-Reply-To: <20250403144053.d4bql4ez3r75fjap@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 4 Apr 2025 01:05:00 +0300
X-Gm-Features: ATxdqUHHWv85zgbMfwKioa1p9TVmYQ7YhGpEAWaiHMoV8nzxjHO4E7WzAVNcFEs
Message-ID: <CAEaD8JMMmba=YabTnb9s1ebRtMji0TDLJAtS2CyhCypCNagskA@mail.gmail.com>
Subject: Re: [PATCH 1/7] Import libgcrypt 1.10.3
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22e.google.com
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
Content-Type: multipart/mixed; boundary="===============0831801267491910372=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0831801267491910372==
Content-Type: multipart/alternative; boundary="000000000000a8712e0631e6f6b7"

--000000000000a8712e0631e6f6b7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 3 avr. 2025, 17:40, Daniel Kiper <dkiper@net-space.pl> a =C3=A9crit=
 :

> On Tue, Apr 01, 2025 at 03:58:52PM +0300, Vladimir Serbinenko wrote:
> > We currently use an old version of libcrypt which
> > results in us having fewer ciphers and missing on many
> > other improvements.
>
> Could you upgrade the libgcrypt to the latest version, i.e. 1.11.0?
>
Done

--000000000000a8712e0631e6f6b7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 3 avr. 2025, 17:40, Dani=
el Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>=
&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Tue, =
Apr 01, 2025 at 03:58:52PM +0300, Vladimir Serbinenko wrote:<br>
&gt; We currently use an old version of libcrypt which<br>
&gt; results in us having fewer ciphers and missing on many<br>
&gt; other improvements.<br>
<br>
Could you upgrade the libgcrypt to the latest version, i.e. 1.11.0?<br></bl=
ockquote></div></div><div dir=3D"auto">Done</div></div>

--000000000000a8712e0631e6f6b7--


--===============0831801267491910372==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0831801267491910372==--

