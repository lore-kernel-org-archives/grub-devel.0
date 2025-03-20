Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5184AC28B30
	for <grub-devel@archiver.kernel.org>; Thu, 20 Mar 2025 16:54:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvJA0-0005HQ-Gn; Thu, 20 Mar 2025 12:54:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tvJ9y-0005H8-W2
 for grub-devel@gnu.org; Thu, 20 Mar 2025 12:54:23 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tvJ9x-0005DI-6q
 for grub-devel@gnu.org; Thu, 20 Mar 2025 12:54:22 -0400
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-5e8be1bdb7bso1666753a12.0
 for <grub-devel@gnu.org>; Thu, 20 Mar 2025 09:54:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742489659; x=1743094459; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=WkzHkzBjNkidLsMslnc6N7Mq4K1VL60KbJFaQ+aIPDI=;
 b=nSnOrOF54nC0pYjsZziQTxdyXZeTeJMtoUKJvhngQeS6MRYm4Kh9NkqwM77y/681oQ
 6Uo6QP/FzHIFivYVZepMcig9GYsfq2a6x/LZf8px6NeLuoR3wVeoy32MHCnYkC6IakzJ
 m24CjrEloGnpHjJIMhLZYPDvUvBBRN/ZuQCjG9ymTxW32TIQyO3ksWHvjI+I9/XxYqqJ
 IPZP3UylVRISuyl61Vur5bCwLMfSKCBkJ2CeS6vkpsczAX5cxLO8WK8vJ57mDu2j7urS
 cfneZ4JeOe6eB0CGh6HiTALl+OPoPyQ631vef6xoWMqkmjTKFibhO9U2DxD6uoZ53UlP
 wvCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742489659; x=1743094459;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=WkzHkzBjNkidLsMslnc6N7Mq4K1VL60KbJFaQ+aIPDI=;
 b=qk2k6bLI45/Tg1G4Qn4Ht4QnLEr6h5PLSWLjrxf2A9g++t9zqC5MYrp7TN+5L+TFK5
 ja/s2V/E5kAw/ZXUvltvLjSWJHlAy8fqxzz+4v+Ai2zEQH73Ayo/h+WkSoIA8Q+oHqzc
 XHZL9iTuJ28+OsBAUucaVyoqErZDeeHG2qLjy1auJfJNsxDDD0zH6m4oKDaZ7AAQulIi
 OrmMPBMz2dR1RuxHjefxWr6yJo99RnWsiCRU+ABC1X+Sef6/WaIpcXgn051FGy5J6iLu
 gRIuHwz1iwzoyWV+vPFhZ20qnYKMXxtg0Obvl8MM38Szlsjj5TmVCFph55Ld20nIskaC
 f76g==
X-Gm-Message-State: AOJu0YyDsLiUfYN1bw1gLO/0W+ZgbVCDbFnNgzg0gAshMNhqp4QQrl8J
 Xev1LKjVJFPOEZ9hujd7qqSXt8BYIsSZgn3L/nOrk8rqtJdDtLQkZR8sZFFHYaCyKkhGOt4Lk6k
 BKrsXbNifLKneQ6CQeM5X7xsZNcE=
X-Gm-Gg: ASbGnctPh4djAWAbwyEPfjCEXBJZZYJDHRNHcvnaeQNpKSy70CwvCIbKazL5+r5XHfn
 ngynsNd2pqJ3YUEjPq2Ms3MCO92ntcCiQkX5hNo9FhxNdWZEm35BJFMV0VQwnFLLBf3kpWYdopD
 VyTFebec4Bsgw+hGKmy6kgqQi7Eg==
X-Google-Smtp-Source: AGHT+IGbmdIo6edPgqT0UJ+FnB7Lt1Kas0k3D6KIwNADFRHQg43L4YWF3FoRtH7EKLTB4UuEtGnzjFnU9EPRc2hsoH4=
X-Received: by 2002:a17:907:95a4:b0:ac3:ec70:18aa with SMTP id
 a640c23a62f3a-ac3ec704ad4mr96152366b.25.1742489659104; Thu, 20 Mar 2025
 09:54:19 -0700 (PDT)
MIME-Version: 1.0
References: <20250228130739.84606-2-b@horn.uk>
 <CAEaD8JOed3Sr2_MQAhnoWkHLFao-y8UyVBc8WK-WzA1F8Kvpaw@mail.gmail.com>
 <84ec51e6-1bf8-4658-8c40-50d54951af47@horn.uk>
 <CA+04=DaTj5yZ9wD7HY1ac6wtGDobjys1UwLVS9-cmvW3M1QR8A@mail.gmail.com>
 <CA+04=DY_9fPM_qxxK=fu9eFQvJG-wniLBB7A6Z_XbaNxBjSWdg@mail.gmail.com>
 <20250320164553.qgpt3msgworptzz5@tomti.i.net-space.pl>
In-Reply-To: <20250320164553.qgpt3msgworptzz5@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 20 Mar 2025 11:54:07 -0500
X-Gm-Features: AQ5f1JpGYwmyg4LAj3DBqm8t9IUsQ7LQNRu1g_3xTinofGI7AtEuS5uJCo1oWac
Message-ID: <CA+04=DY46cT1Jse4S1Bx6qCOjj8J-BrQvhFvv7zYtCvWFrUBRQ@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs: Check at->attr_cur after calling next_attribute()
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, phcoder@gmail.com
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x534.google.com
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
Content-Type: multipart/mixed; boundary="===============8538800523265166866=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8538800523265166866==
Content-Type: multipart/alternative; boundary="00000000000027e7b50630c8fd28"

--00000000000027e7b50630c8fd28
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Will do! I=E2=80=99ll do this later today after work. I was attempting to c=
hase
down some additional ntfs test failures (around hard links on an ntfs file
system) even with the fix mentioned but maybe to expedite the main issue
people are having I=E2=80=99ll put that on my queue for after this first fi=
x.

Thanks!
Andrew

On Thu, Mar 20, 2025 at 11:45=E2=80=AFAM Daniel Kiper <dkiper@net-space.pl>=
 wrote:

> On Tue, Mar 18, 2025 at 09:22:46AM -0500, Andrew Hamilton wrote:
> > Unless someone else is already working on this, I started working on a
> patch
> > for this as well as fixes to correct the NTFS Grub test failures - I=E2=
=80=99ll
> > hopefully submit something for review in a few days.
> >
> > Once it is available - any additional testing that can be done would be
> > appreciated.
>
> Andrew, please post B Horn's updated patch taking into account Vladimir's
> suggestion. It looks the issue is hitting more and more people.
>
> It would be nice if you CC folks who are involved in the discussion here
> and in another thread [1].
>
> Daniel
>
> [1]
> https://lore.kernel.org/grub-devel/be054d5caca7956d5b352d2526b947b6368cca=
67.camel@z-51.de/T/#mbc3b22d20d31d2765fbc4a2ac205194041dfd6b7
>

--00000000000027e7b50630c8fd28
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Will do! I=E2=80=99ll do this later today after work. I w=
as attempting to chase down some additional ntfs test failures (around hard=
 links on an ntfs file system) even with the fix mentioned but maybe to exp=
edite the main issue people are having I=E2=80=99ll put that on my queue fo=
r after this first fix.=C2=A0</div><div dir=3D"auto"><br></div><div dir=3D"=
auto">Thanks!</div><div dir=3D"auto">Andrew=C2=A0</div><div><br><div class=
=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr=
">On Thu, Mar 20, 2025 at 11:45=E2=80=AFAM Daniel Kiper &lt;<a href=3D"mail=
to:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">On Tue, Mar 18, 2025 at 09:22:46AM -0500, Andrew Ha=
milton wrote:<br>
&gt; Unless someone else is already working on this, I started working on a=
 patch<br>
&gt; for this as well as fixes to correct the NTFS Grub test failures - I=
=E2=80=99ll<br>
&gt; hopefully submit something for review in a few days.<br>
&gt;<br>
&gt; Once it is available - any additional testing that can be done would b=
e<br>
&gt; appreciated.<br>
<br>
Andrew, please post B Horn&#39;s updated patch taking into account Vladimir=
&#39;s<br>
suggestion. It looks the issue is hitting more and more people.<br>
<br>
It would be nice if you CC folks who are involved in the discussion here<br=
>
and in another thread [1].<br>
<br>
Daniel<br>
<br>
[1] <a href=3D"https://lore.kernel.org/grub-devel/be054d5caca7956d5b352d252=
6b947b6368cca67.camel@z-51.de/T/#mbc3b22d20d31d2765fbc4a2ac205194041dfd6b7"=
 rel=3D"noreferrer" target=3D"_blank">https://lore.kernel.org/grub-devel/be=
054d5caca7956d5b352d2526b947b6368cca67.camel@z-51.de/T/#mbc3b22d20d31d2765f=
bc4a2ac205194041dfd6b7</a><br>
</blockquote></div></div>

--00000000000027e7b50630c8fd28--


--===============8538800523265166866==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8538800523265166866==--

