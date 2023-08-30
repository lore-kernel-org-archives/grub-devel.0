Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0BB38C83F15
	for <grub-devel@archiver.kernel.org>; Wed, 30 Aug 2023 19:08:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbQXy-0001G8-D2; Wed, 30 Aug 2023 15:08:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qbQXo-0000RS-3u
 for grub-devel@gnu.org; Wed, 30 Aug 2023 15:08:02 -0400
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qbQXl-0008SM-OV
 for grub-devel@gnu.org; Wed, 30 Aug 2023 15:07:59 -0400
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-401187f8071so60465e9.0
 for <grub-devel@gnu.org>; Wed, 30 Aug 2023 12:07:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1693422476; x=1694027276; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=TQGVv3jHtZ7Ofp8R8Rwxynpvx1dazL9t54pfDe4IfKs=;
 b=PPchM3noIDbfU9VxneTw4p4jOTv0SkpGA9oOQOG357RMY+V4WqZy7c9QV0RHQWOlhg
 l1GZgBmxFe9UQzcd3Fhx12gWFbSfrXm0SaLR+yXVGYzYg/7Q4Xzbr2DbE6nh3phs8BHb
 ubxvrn5FZHo2KtKtIGOn5gyP4pRR5OiUhljGqGn5U2smHxzgkduV4oU0gDJJj3xQSWm4
 5eaj7uQSXOvXJ592w2wqbNN6oujdu7t1bcYu/Qfpjjo6Jlm8UjmR5XqDT4MD5cCBJvje
 jQaGhbovNAJr3ro3hkuiqUzcrJMogH17f3sSpUkDrWGznyAe5oisQKpI6Gz4uQ7dFY65
 48WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1693422476; x=1694027276;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=TQGVv3jHtZ7Ofp8R8Rwxynpvx1dazL9t54pfDe4IfKs=;
 b=agOI8I30UYzZ1vW3LRQHxuE45kwZjXxVuZlsCP8DQWbSQ8rWqb5hqIDrnpE4Do/8TH
 gVGpIBIhFLL4/DUskYAlbFRd6tMZmEuh4kpxbuERM+K6Njjb8QuwDHja2fuw8TvJhy78
 Y4oz8WPH8UjW4Rrp5xktLF1IQqHhByjO+x+J3wm+xnyETHhW46xNwDzua3F2EP3sNY8m
 BcpvUePeP2Y0Ho8sEYaEtvqzP4Fh4+nkh9mW5LcVaEyo4dpCNFSSoG6Wg0r3+1GMnwse
 ztdILkqa4+oLKyD9yo54V0d7DgSzNyS2Yyj/RQcfw5Slzz1VIL0dcxRYQ1MR1hGK4OKi
 Ffqg==
X-Gm-Message-State: AOJu0YxH5cmcohf647VvLReGqb6zhgaFym1+xDsQPZwIVoeAiAqxf04k
 H8+A/aeJ1cMe9Xl9jWpv+AUjUOG3yP3dbSZWyS0=
X-Google-Smtp-Source: AGHT+IEPaJolWblco8mUBnhiuUUwRichzru1L1Vyv9JZFJAIKznzhRV1+VYpcVkYb/tynNUj4yehAI3Eia2EgfQiAEs=
X-Received: by 2002:a05:600c:1d83:b0:402:b8:d022 with SMTP id
 p3-20020a05600c1d8300b0040200b8d022mr405166wms.16.1693422475339; Wed, 30 Aug
 2023 12:07:55 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
 <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
 <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
 <CAMj1kXFujZ16Yg6iWW6o_nDaP8UMWXphOO-on1ZkAywW-1gbFA@mail.gmail.com>
 <20230830143804.yecbqhusro5xu4er@tomti.i.net-space.pl>
In-Reply-To: <20230830143804.yecbqhusro5xu4er@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 30 Aug 2023 21:07:43 +0200
Message-ID: <CAEaD8JN5Go6zM_ZK-3PyD==MOP74HbEUk6t7QJpkky5AorgZ=w@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Ard Biesheuvel <ardb@kernel.org>, Oliver Steffen <osteffen@redhat.com>, 
 Laszlo Ersek <lersek@redhat.com>, Frank Scheiner <frank.scheiner@web.de>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Pedro Miguel Justo <pmsjt@texair.net>
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x336.google.com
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
Content-Type: multipart/mixed; boundary="===============2549435909306524963=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2549435909306524963==
Content-Type: multipart/alternative; boundary="00000000000018ec6b060428a55c"

--00000000000018ec6b060428a55c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 30 ao=C3=BBt 2023, 16:38, Daniel Kiper <dkiper@net-space.pl> a =C3=
=A9crit :

> On Wed, Aug 30, 2023 at 04:23:36PM +0200, Ard Biesheuvel wrote:
> > On Wed, 30 Aug 2023 at 16:18, Daniel Kiper <dkiper@net-space.pl> wrote:
> > >
> > > On Fri, Aug 25, 2023 at 05:50:58AM -0700, Oliver Steffen wrote:
> > > > Quoting Vladimir 'phcoder' Serbinenko (2023-08-15 18:14:11)
> > >
> > > [...]
> > >
> > > > I am not sure what the best way forward is now, but we at least hav=
e
> the
> > > > patches from Vladimir (thanks!).
> > > >
> > > > Pedro, Adrian, could you - if you get a chance - try them with a 4
> byte
> > > > alignment too?
> > >
> > > Yes, that would be perfect. If Itanium works then I suggest to align
> > > GUIDs to 4 bytes. This alignment is used in the kernel for more than
> > > 4 years and it looks nobody complains...
> > >
> > > Pedro, Adrian, could you change GUIDs alignment in Vladimir's patches
> to
> > > 4 and test them on Itanium?
> > >
> >
> > Note that itanium is a 64-bit architecture, whereas the potential
> > alignment/padding issue I raised only occurs on 32-bit systems.
>
> Yeah, I know. But IIRC your Linux kernel patch aligns GUIDs to 4 bytes
> even on Itanium. So, how does it work on 64-bit architecture and nobody
> complained for more than 4 years... Hmmm...
>

Unaligned access causes an exception. In GRUB it leads to unhandled
exception. Linux catches exception and emulates unaligned access. It's
typical for RISC platforms

--00000000000018ec6b060428a55c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mer. 30 ao=C3=BBt 2023, 16:38, Daniel Kiper &lt;<a =
href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; a =C3=A9cri=
t=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">On Wed, Aug 30, 2023 at 04=
:23:36PM +0200, Ard Biesheuvel wrote:<br>
&gt; On Wed, 30 Aug 2023 at 16:18, Daniel Kiper &lt;<a href=3D"mailto:dkipe=
r@net-space.pl" target=3D"_blank" rel=3D"noreferrer">dkiper@net-space.pl</a=
>&gt; wrote:<br>
&gt; &gt;<br>
&gt; &gt; On Fri, Aug 25, 2023 at 05:50:58AM -0700, Oliver Steffen wrote:<b=
r>
&gt; &gt; &gt; Quoting Vladimir &#39;phcoder&#39; Serbinenko (2023-08-15 18=
:14:11)<br>
&gt; &gt;<br>
&gt; &gt; [...]<br>
&gt; &gt;<br>
&gt; &gt; &gt; I am not sure what the best way forward is now, but we at le=
ast have the<br>
&gt; &gt; &gt; patches from Vladimir (thanks!).<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Pedro, Adrian, could you - if you get a chance - try them wi=
th a 4 byte<br>
&gt; &gt; &gt; alignment too?<br>
&gt; &gt;<br>
&gt; &gt; Yes, that would be perfect. If Itanium works then I suggest to al=
ign<br>
&gt; &gt; GUIDs to 4 bytes. This alignment is used in the kernel for more t=
han<br>
&gt; &gt; 4 years and it looks nobody complains...<br>
&gt; &gt;<br>
&gt; &gt; Pedro, Adrian, could you change GUIDs alignment in Vladimir&#39;s=
 patches to<br>
&gt; &gt; 4 and test them on Itanium?<br>
&gt; &gt;<br>
&gt;<br>
&gt; Note that itanium is a 64-bit architecture, whereas the potential<br>
&gt; alignment/padding issue I raised only occurs on 32-bit systems.<br>
<br>
Yeah, I know. But IIRC your Linux kernel patch aligns GUIDs to 4 bytes<br>
even on Itanium. So, how does it work on 64-bit architecture and nobody<br>
complained for more than 4 years... Hmmm...<br></blockquote></div></div><di=
v dir=3D"auto"><br></div><div dir=3D"auto">Unaligned access causes an excep=
tion. In GRUB it leads to unhandled exception. Linux catches exception and =
emulates unaligned access. It&#39;s typical for RISC platforms=C2=A0</div><=
/div>

--00000000000018ec6b060428a55c--


--===============2549435909306524963==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2549435909306524963==--

