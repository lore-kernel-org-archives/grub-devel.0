Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D07AC021A4
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 19:30:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tme9w-0003sS-OV; Mon, 24 Feb 2025 14:30:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tme9r-0003q9-B2
 for grub-devel@gnu.org; Mon, 24 Feb 2025 14:30:28 -0500
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tme9n-0001pm-R9
 for grub-devel@gnu.org; Mon, 24 Feb 2025 14:30:27 -0500
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-abb90f68f8cso913928966b.3
 for <grub-devel@gnu.org>; Mon, 24 Feb 2025 11:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1740425419; x=1741030219; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=ev0I7Nf1L3AuKw+yfg9hcL6oqP/6OC+zmLh1OqYoOT4=;
 b=cP13M5Cr1tSLWwz5G4MTngg2je+VzvRx+iSF5r3fsz8DyhdtUunlQVUssWV95nRIOv
 i2QK3PpBV/l5/E3c3gQ/4qc2Aq50pw6lsc2pGQ/JhfzexSK+Seep8mPpKg65DFBW2pQa
 8s4+DpCzRWnyoleyg52dCVoSUnNizz35wfDMegq+7NQt0xaQyfuBIPh+ufQBpUjl1Er9
 d2e0RTofXv7ZQevsT3E+NZi3WiA6BGouap7VfiAMgcIR046mcPPsQ2jhzsePpDqo7vKT
 Jal5OajRiHwwXmjwxcXaXvsVt7iN+vgBElMJdg3fGxHK4xPaZYiWxz/z4evnt7mdGv96
 pQPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740425419; x=1741030219;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ev0I7Nf1L3AuKw+yfg9hcL6oqP/6OC+zmLh1OqYoOT4=;
 b=mwMF+utKwxnt73U86Nl2ifX/Zr1l67MiasMEu71pIQNLrt0H7vLjdLbs8OEEIw8JP5
 0ezVgxIZvgp6+snKpvTlWVsn9A/hf9TcvmdCUjLlSMmJTOtXB10g7moB7Q3wW7Xq+Mb/
 P5Gt0PewL1Z0wvZ0r1mMwRbPXVvAsaVZ/S6PGeiQtj1agSkji7FSpgFP7GWgnTH1xTSF
 KuZyi+ySer8ZLMnWHnlw5yMJYp87PuQGPhqs3MKoDO6NXt7jdPIzR8NSbxYfATsHEL7a
 c8DqjcyCUtpMJFbqZWekej5c/sk2k2CofaxIF2SoYfPBM7vHQwjqHOtz5lDHqo79Z3qt
 JDqQ==
X-Gm-Message-State: AOJu0YxeJF10jbzowlPnj8URusDWcjuWYbTwPOsnvy89u36IVipOhnbO
 06aEe2/0Ypb7Tb3C2yRSlC4WBrV9aNMPhlIiVGHguJiMDQoSO/md409xBVVTn/t5WtmlzOSVaEl
 Hk8k09/QkEwhLuFos4xAg5gKLDz72pA==
X-Gm-Gg: ASbGncvW+Sz+Nbs9u0blsZLrpI3yHHax5zBWQR33nHicT2N+3oe1ZtEGUDho6vk0EkB
 hY3/MS5ncnHaLoDx/5anWlOJ1JLXwMYV8Z3TTRrM03oIAJybFioT+hfZW7eZ5ZThZMMMe9lRDkl
 qpud4gpKEw
X-Google-Smtp-Source: AGHT+IHBfEmg7QwMttC43j5MbP595/gagRLsi9ulj86lbBduvn7XMctDKaiB4lHvwqe4haTSl6CYNMgnAsRbE+xUM6A=
X-Received: by 2002:a17:907:8dcb:b0:ab7:d73b:ae23 with SMTP id
 a640c23a62f3a-abed1082bc1mr42904666b.54.1740425419153; Mon, 24 Feb 2025
 11:30:19 -0800 (PST)
MIME-Version: 1.0
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250218180119.16617-49-daniel.kiper@oracle.com>
 <CA+04=DbijJDef=zo7eo+90b4T2dtQEP3-Hu233OXA-QHA1xiQA@mail.gmail.com>
 <Z7x/tmd0cp9dl4zo@tomti.i.net-space.pl>
In-Reply-To: <Z7x/tmd0cp9dl4zo@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 24 Feb 2025 14:30:07 -0500
X-Gm-Features: AWEUYZl9k5csCWoN9lPts7gjfz3lP12E7lrGyaQDNn1oForTbrsL-d40KrGxQqI
Message-ID: <CA+04=DZpQ2YqvqFGnUe8d-um4D9a+aDdU6+CM0Y11q3+cv8rVQ@mail.gmail.com>
Subject: Re: [SECURITY PATCH 49/73] fs: Disable many filesystems under lockdown
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62e.google.com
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
Content-Type: multipart/mixed; boundary="===============2901425208292563630=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2901425208292563630==
Content-Type: multipart/alternative; boundary="000000000000dde9a2062ee85e54"

--000000000000dde9a2062ee85e54
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks I will submit a GRUB documentation patch when I get back from
vacation.

Thanks!
Andrew
On Mon, Feb 24, 2025 at 9:18=E2=80=AFAM Daniel Kiper <daniel.kiper@oracle.c=
om>
wrote:

> On Wed, Feb 19, 2025 at 09:43:59AM -0600, Andrew Hamilton wrote:
> > It seems this may impact some users attempting to use secure boot, I
> think I
> > understand the reasoning behind this but maybe we should have something
> on the
> > roadmap or issue tracker for what it would take to get these file
> systems more
> > robust (fuzzing and/or test coverage)?
>
> Yep, makes sense for me!
>
> > Also should we update grub.texi to note which file systems are not
> allowed in
> > lockdown and which new commands are restricted in lockdown?
>
> Yes! Could you do that?
>
> > Otherwise great work on finding and fixing all these things!
>
> Thank you!
>
> Daniel
>

--000000000000dde9a2062ee85e54
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Thanks I will submit a GRUB documentation patch when I ge=
t back from vacation.</div><div dir=3D"auto"><br></div><div dir=3D"auto">Th=
anks!</div><div dir=3D"auto">Andrew<br><div class=3D"gmail_quote gmail_quot=
e_container" dir=3D"auto"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Feb=
 24, 2025 at 9:18=E2=80=AFAM Daniel Kiper &lt;<a href=3D"mailto:daniel.kipe=
r@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">On Wed, Feb 19, 2025 at 09:43:59AM -0600, Andrew Hamilton=
 wrote:<br>
&gt; It seems this may impact some users attempting to use secure boot, I t=
hink I<br>
&gt; understand the reasoning behind this but maybe we should have somethin=
g on the<br>
&gt; roadmap or issue tracker for what it would take to get these file syst=
ems more<br>
&gt; robust (fuzzing and/or test coverage)?<br>
<br>
Yep, makes sense for me!<br>
<br>
&gt; Also should we update grub.texi to note which file systems are not all=
owed in<br>
&gt; lockdown and which new commands are restricted in lockdown?<br>
<br>
Yes! Could you do that?<br>
<br>
&gt; Otherwise great work on finding and fixing all these things!<br>
<br>
Thank you!<br>
<br>
Daniel<br>
</blockquote></div></div>

--000000000000dde9a2062ee85e54--


--===============2901425208292563630==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2901425208292563630==--

