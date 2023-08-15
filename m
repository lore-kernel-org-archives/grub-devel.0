Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 66B89C0015E
	for <grub-devel@archiver.kernel.org>; Tue, 15 Aug 2023 16:14:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVwgd-0003eN-Rz; Tue, 15 Aug 2023 12:14:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qVwgc-0003dq-3D
 for grub-devel@gnu.org; Tue, 15 Aug 2023 12:14:26 -0400
Received: from mail-vk1-xa2e.google.com ([2607:f8b0:4864:20::a2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qVwga-00075f-57
 for grub-devel@gnu.org; Tue, 15 Aug 2023 12:14:25 -0400
Received: by mail-vk1-xa2e.google.com with SMTP id
 71dfb90a1353d-4871f9928edso2732357e0c.1
 for <grub-devel@gnu.org>; Tue, 15 Aug 2023 09:14:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692116061; x=1692720861;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=cX3lul8kNCuqBknnEcCqq+3btqWBOLkvaTURrkiFmvM=;
 b=Vqp4wQYYj5gC2xZh2clHY0BwU8jZdKamWP2ZX79ecSUCTAC+AU8EiflpSaFo8LhFK5
 IAIfx4q0m+ymxbJIZ9lmV91WgMk3I9E9NX9pONHXs1CEFj763o6k1YEcg8RACtApoSRD
 n9MSLL7ybgFdtrb+bs6t+OVZzIVQCAwn0cIkMvugA7f2TqMtbNXGXzIRFqwBjYLSZ7zX
 otjXtak1LAHVncaKSOtqBLAJ+qv7Z2+iBI+FXui9zHmEPPVXBiexHZFkk42TwsG8QhoN
 vIvLdacdTshWIxD3i+YKpa5+G/+1fCQtaYLUV+HteI+0C5pXYfOXz8wcDhTpNxooIuwU
 cEYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692116061; x=1692720861;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=cX3lul8kNCuqBknnEcCqq+3btqWBOLkvaTURrkiFmvM=;
 b=XLwdv12Uf3IApfSt0q8jZCs5bhUSa87cGWnGpSD60nRjjItYol0QQMqMotcsMR6IRq
 MIZ/s/WPlHZRIKJbGcWR6puuRMOLbfT6+YEkTYUCI+rj7YpL/pIrSi5B3jU7KvT3Tvlu
 hR9OQdvP61BKxHOYP/7Es5es7pvJRKn7eFCp7iVqDw4Az4OmROzOpbnGw2SvdP/Y8mQ9
 bb+LCnQPW7Ikqdg8frYcO40Bxfz11sLXK+KUm0+nluXn+JSd1TSxALvd5ib+WO0Lsqbv
 EqUa6ONQWJlR1F+kp83q6bxNTG49i7CUatirMfKW1oqpJAy4mhhS3H10yb2lhBTYas8L
 SpZA==
X-Gm-Message-State: AOJu0YyoqcZ1M0NSymfZYf2Hap8gyY2J95E8ZMd5zFoyz6V/efdk/aX4
 F6LbydwoBUwiY9szwLnl37RrvAnOSqGWL4IkVl0=
X-Google-Smtp-Source: AGHT+IGRNk0PbouILS/Th8VXTOsHXeRhadwWgQYziUAI9dP5JglTWhOdhQrVUNlT1KNXniSM55jGIfTossBuMzMH9eg=
X-Received: by 2002:a1f:bf50:0:b0:486:4b43:b94a with SMTP id
 p77-20020a1fbf50000000b004864b43b94amr16005544vkf.6.1692116061480; Tue, 15
 Aug 2023 09:14:21 -0700 (PDT)
MIME-Version: 1.0
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
In-Reply-To: <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 15 Aug 2023 18:14:11 +0200
Message-ID: <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: Laszlo Ersek <lersek@redhat.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, Frank Scheiner <frank.scheiner@web.de>, 
 Oliver Steffen <osteffen@redhat.com>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Pedro Miguel Justo <pmsjt@texair.net>
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2e;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa2e.google.com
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
Content-Type: multipart/mixed; boundary="===============1150618200478334236=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1150618200478334236==
Content-Type: multipart/alternative; boundary="000000000000c369e30602f8783f"

--000000000000c369e30602f8783f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 15 ao=C3=BBt 2023, 14:00, Laszlo Ersek <lersek@redhat.com> a =C3=A9=
crit :

> On 8/15/23 10:17, Ard Biesheuvel wrote:
> > On Tue, 15 Aug 2023 at 05:42, Vladimir 'phcoder' Serbinenko
> > <phcoder@gmail.com> wrote:
> >>>
> >>> .
> >>>
> >>> Ard thinks that a 64 bit alignment for EFI GUIDs is a mistake - see [=
1]
> >>> and [2]. Hence Linux uses `__aligned(__alignof__(u32))` for
> "efi_guid_t"
> >>> since 2019.
> >>
> >>
> >> My patch presents a reliability paradigm: accept all inputs, produce
> outputs that are always aligned to 8-byte. It can make sense even though =
I
> agree that requiring 8-byte alignment for UUID is weird. Yet it's difficu=
lt
> to know if some obscure firmware does rely on it in some one in a thousan=
d
> edge case
> >
> > +1
> >
> > The Linux side change ensures that the OS does not present misaligned
> > GUIDs to the firmware.
> >
> > The problem with 8-byte alignment is that it deviates from EDK2, and
> > could result in struct layout changes due to padding.

See my audit in previous message
> > Given that EDK2

> > uses 32-bit alignment only, some of the struct types it defines might
> > suddenly need the __packed attribute on 32-bit builds if the alignment
> > of the GUID type is increased to 64 bits.
> >
> > E.g.,
> >
> > struct {
> >   void *
> >   guid
> > }
> >
> > will have no padding in 32-bit EDK2 based firmware builds, even if the
> > spec claims that GUIDs are 64-bit aligned.
> >

Yes, this is weird but in case of reference implementation contradicting
spec, then reference implementation takes priority in practice.

>
> > So the lowest risk change for Linux was to increase to 32-bit
> > alignment, as it fixes any potential issues with misaligned
> > load-multiple instructions on ARM, and other architectures don't care
> > that much about alignment anyway.
> >
>
> This is terrible.
>
> First, the Itanium firmware in question clearly enforces the 8-byte
> alignment. (BTW, have we checked Itanium with a 4-byte but not 8-byte
> alignment?)

No, we didn't  AFAIK

> specifies a binding for Itanium. And, we're having this discussion in
> the first place because of Itanium. So we need to make up our minds
> about adhering to the 8-byte alignment or not.
>
I'm biased towards allocating at 8-byte alignment but accepting any
alignment

>
> Second, the fact that edk2 does not align EFI_GUID to 8 bytes, contrary
> to the spec, is absolutely terrible. I don't understand then how it
> worked on Itanium before Itanium support was killed.
>
No members in guid have uint64_t type so most likely only 32-bit alignment
was used in most cases. 64-bit alignment allows accessing guid as 2
uint64_t's but I doubt it was ever widely used. A rare use might still
happen though.

>
> What I can imagine is the following situation:
> - the UEFI spec does not match reality (the reference implementation),
> and the actually required alignment is 4 bytes only
> - Itanium is happy with the 4 bytes alignment too (IIUC grub's malloc
> aligns at 1 byte by default, so the 4-byte alignment could still be
> violated in practice)
>
grub-malloc is 16-byte aligned.
The problem is that stack and static allocations are aligned only to type
alignment.

--000000000000c369e30602f8783f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mar. 15 ao=C3=BBt 2023, 14:00, Laszlo Ersek &lt;<a =
href=3D"mailto:lersek@redhat.com">lersek@redhat.com</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">On 8/15/23 10:17, Ard Biesheuv=
el wrote:<br>
&gt; On Tue, 15 Aug 2023 at 05:42, Vladimir &#39;phcoder&#39; Serbinenko<br=
>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank" rel=3D"nore=
ferrer">phcoder@gmail.com</a>&gt; wrote:<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; .<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Ard thinks that a 64 bit alignment for EFI GUIDs is a mistake =
- see [1]<br>
&gt;&gt;&gt; and [2]. Hence Linux uses `__aligned(__alignof__(u32))` for &q=
uot;efi_guid_t&quot;<br>
&gt;&gt;&gt; since 2019.<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; My patch presents a reliability paradigm: accept all inputs, produ=
ce outputs that are always aligned to 8-byte. It can make sense even though=
 I agree that requiring 8-byte alignment for UUID is weird. Yet it&#39;s di=
fficult to know if some obscure firmware does rely on it in some one in a t=
housand edge case<br>
&gt; <br>
&gt; +1<br>
&gt; <br>
&gt; The Linux side change ensures that the OS does not present misaligned<=
br>
&gt; GUIDs to the firmware.<br>
&gt; <br>
&gt; The problem with 8-byte alignment is that it deviates from EDK2, and<b=
r>
&gt; could result in struct layout changes due to padding.</blockquote></di=
v></div><div dir=3D"auto">See my audit in previous message</div><div dir=3D=
"auto">&gt; &gt; Given that EDK2</div><div dir=3D"auto"><div class=3D"gmail=
_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">
&gt; uses 32-bit alignment only, some of the struct types it defines might<=
br>
&gt; suddenly need the __packed attribute on 32-bit builds if the alignment=
<br>
&gt; of the GUID type is increased to 64 bits.<br>
&gt; <br>
&gt; E.g.,<br>
&gt; <br>
&gt; struct {<br>
&gt;=C2=A0 =C2=A0void *<br>
&gt;=C2=A0 =C2=A0guid<br>
&gt; }<br>
&gt; <br>
&gt; will have no padding in 32-bit EDK2 based firmware builds, even if the=
<br>
&gt; spec claims that GUIDs are 64-bit aligned.<br>
&gt;</blockquote></div></div><div dir=3D"auto">Yes, this is weird but in ca=
se of reference implementation contradicting spec, then reference implement=
ation takes priority in practice.</div><div dir=3D"auto"><div class=3D"gmai=
l_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex"> <br>
&gt; So the lowest risk change for Linux was to increase to 32-bit<br>
&gt; alignment, as it fixes any potential issues with misaligned<br>
&gt; load-multiple instructions on ARM, and other architectures don&#39;t c=
are<br>
&gt; that much about alignment anyway.<br>
&gt; <br>
<br>
This is terrible.<br>
<br>
First, the Itanium firmware in question clearly enforces the 8-byte<br>
alignment. (BTW, have we checked Itanium with a 4-byte but not 8-byte<br>
alignment?)</blockquote></div></div><div dir=3D"auto">No, we didn&#39;t=C2=
=A0 AFAIK</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">
specifies a binding for Itanium. And, we&#39;re having this discussion in<b=
r>
the first place because of Itanium. So we need to make up our minds<br>
about adhering to the 8-byte alignment or not.<br></blockquote></div></div>=
<div dir=3D"auto">I&#39;m biased towards allocating at 8-byte alignment but=
 accepting any alignment=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_q=
uote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">
<br>
Second, the fact that edk2 does not align EFI_GUID to 8 bytes, contrary<br>
to the spec, is absolutely terrible. I don&#39;t understand then how it<br>
worked on Itanium before Itanium support was killed.<br></blockquote></div>=
</div><div dir=3D"auto">No members in guid have uint64_t type so most likel=
y only 32-bit alignment was used in most cases. 64-bit alignment allows acc=
essing guid as 2 uint64_t&#39;s but I doubt it was ever widely used. A rare=
 use might still happen though.</div><div dir=3D"auto"><div class=3D"gmail_=
quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-=
left:1px #ccc solid;padding-left:1ex">
<br>
What I can imagine is the following situation:<br>
- the UEFI spec does not match reality (the reference implementation),<br>
and the actually required alignment is 4 bytes only<br>
- Itanium is happy with the 4 bytes alignment too (IIUC grub&#39;s malloc<b=
r>
aligns at 1 byte by default, so the 4-byte alignment could still be<br>
violated in practice)<br></blockquote></div></div><div dir=3D"auto">grub-ma=
lloc is 16-byte aligned.</div><div dir=3D"auto">The problem is that stack a=
nd static allocations are aligned only to type alignment.</div></div>

--000000000000c369e30602f8783f--


--===============1150618200478334236==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1150618200478334236==--

