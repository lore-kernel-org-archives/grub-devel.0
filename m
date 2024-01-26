Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 20005C47422
	for <grub-devel@archiver.kernel.org>; Fri, 26 Jan 2024 20:32:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rTSrw-0001xx-96; Fri, 26 Jan 2024 15:32:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rTSrq-0001sv-KF
 for grub-devel@gnu.org; Fri, 26 Jan 2024 15:32:04 -0500
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rTSro-0006cd-OX
 for grub-devel@gnu.org; Fri, 26 Jan 2024 15:32:02 -0500
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-5100cb238bcso1418228e87.3
 for <grub-devel@gnu.org>; Fri, 26 Jan 2024 12:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1706301119; x=1706905919; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=hsoMFOwVb8keiHPV2HeGjtG7GnIxMbLsgrsPpRLC0qU=;
 b=HEuMSw80otkZY6UiOHCXNG7fNmGrSe0QIT9pH7VVv+Nl5weR6YjS3K56TDTNXyrLBg
 mBISYFsz/s5VzWIncA2S17xhMFyPyh7t65jGyJMb3ZUESFaw0F33CKxCuLLe4OM571OK
 e7XtsvI8IZBaOKuL93V7EyYWAZ8r4WAuRN3OOXi9uJ6qCbrFVHjj1pTDOfo3BqYkuLDm
 vGAybZnL1eEipJVTYffn47ujPyS/mllhaZf0KK2telG9CCA7sG5bL7X3HRdNGHY/bQ5F
 sFfpbtJT4K9vGz9MNJzSANA/6ZkKYPuEtqYNt5uj1O8CLoKjVvOg1QrpMvHoQp1oQ5Hb
 3+Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706301119; x=1706905919;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=hsoMFOwVb8keiHPV2HeGjtG7GnIxMbLsgrsPpRLC0qU=;
 b=PIpxw1Z/jlaPMl6I9pdKW+YYQfAPF8Pw8q5jeVCUfEsqpHLYKgx5pFpU/WEXmF+FHI
 xkpB6q00LK2Lw/88jl+zUzzb96LpwgM71jLR2fy78bSYV2botC0ftQqVwkTKBkQI/E0M
 qqy3zTLTYA0Lts33tSe5hLHsdgpqCV/0/N1TP7sa+t6ms3UfMzo+WTghPJ4iD21VNkvu
 qkfJq/eo/g+6pbdNuLs07x1vnMiaBwxKEHuUE7Pt1y4NwdobdewzvLqjE/6hmCbu2xAI
 F8hKjKKlIFsu0MdmC9SVdvXNnneqeegccSdLbUSSlyRIdBA9HLoR4N5AnaLU3G9YB2Jw
 SXNA==
X-Gm-Message-State: AOJu0Yx/U3dNTD7B7hkt3B8vfTdheJjOd1AwLt4R9UQzzmPQRi82/PSV
 oDvxSMhGCMxSwn2PQDO/8e3aFEWljQWw1+8S0mV2//+2Nb/Dou8OBucoMNRRhIuNLxtccBEARfM
 y9xteG7IqeYlmBDF9qIA78aZEphM=
X-Google-Smtp-Source: AGHT+IGpR7vNwIovOq53XESgRSLhd7mrwJVwBZzYV+jHjG2lIgaGCT+U3Wr1nI3RH3AqGTuD6GaO/rzQzecsVHrnT98=
X-Received: by 2002:a2e:a693:0:b0:2cf:784:d3c4 with SMTP id
 q19-20020a2ea693000000b002cf0784d3c4mr195272lje.35.1706301118376; Fri, 26 Jan
 2024 12:31:58 -0800 (PST)
MIME-Version: 1.0
References: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
 <ZYZXZ5QHcEoEGCKK@dj3ntoo> <ZZMXBae7ZDiHwcN6@framework>
 <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
 <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
 <CAAQmekfskS-EbfN9oSapk3eqxVC4zn3DNW0bmzd4KSLCnFYOMg@mail.gmail.com>
 <CAAQmekf+BXHXpAgNaGKPNv2e1uyjizts0GzzGq-pxeH6a-hh+w@mail.gmail.com>
 <CAAQmekfLpgjhqphpW6mZ-YrS1qeAMBsz5oGRTHrDVvKPZEP_Qw@mail.gmail.com>
 <20240125181501.ucw4kxn6g4bx7y2l@tomti.i.net-space.pl>
 <CAAQmekcwvndw_4R19kwZ76agQp+48dweuYMSYos9B-rytw4==w@mail.gmail.com>
 <20240126175008.7nocafpri4ryrcnl@tomti.i.net-space.pl>
In-Reply-To: <20240126175008.7nocafpri4ryrcnl@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 26 Jan 2024 23:31:46 +0300
Message-ID: <CAEaD8JMC4fkiN6ep1aoSGC=RfrV6Fg59vKd20B8gwRD=AGvYeQ@mail.gmail.com>
Subject: Re: State of Argon2 support
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>,
 Patrick Steinhardt <ps@pks.im>, 
 The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::129;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x129.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============5204816219022237406=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5204816219022237406==
Content-Type: multipart/alternative; boundary="0000000000000a7223060fdf30ea"

--0000000000000a7223060fdf30ea
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 26 janv. 2024, 20:50, Daniel Kiper <dkiper@net-space.pl> a =C3=A9cr=
it :

> On Fri, Jan 26, 2024 at 03:18:57AM -0500, Nikolaos Chatzikonstantinou
> wrote:
> > On Thu, Jan 25, 2024 at 1:15=E2=80=AFPM Daniel Kiper <dkiper@net-space.=
pl>
> wrote:
> > >
> > > Adding Vladimir who knows GRUB history better than I...
> > >
> > > On Wed, Jan 24, 2024 at 01:23:55AM -0500, Nikolaos Chatzikonstantinou
> wrote:
> > >
> > > [...]
> > >
> > > > My apologies for the repeated messages, but I came up with just one
> > > > more question that I'm curious about. To summarize my questions:
> > > >
> > > > 1. Where is the libgcrypt bundle from grub from? I think my
> > > > investigation has led me around version 1.7.0 of libgcrypt, but if =
I
> > > > can get a precise commit or version, that would be useful.
> > > >
> > > > ... and now to my new question:
> > >
> > > Vladimir, could you help with that?
> > >
> > > > 2. What is the reason libgcrypt is bundled as opposed to a regular
> dependency?
> > >
> > > I am not entirely sure I understand the question. Could you elaborate=
?
> >
> > By bundling, I mean that someone copied libgcrypt files into the GRUB
> project.
> >
> > To elaborate further, regular programs (not like GRUB which is a
> > bootloader) can link statically or dynamically to libraries; but also,
> > there's a third option, to dump the source code of a library directly
> > into the source tree of the project. To my understanding this third
> > option (which is not really a third linker option as it is not related
> > to the linker) is chosen when the project needs to include its own
> > patch set to the library. I am curious if GRUB has patched libgcrypt
> > for some reason, and is that why libgcrypt is bundled with GRUB?
>
> I think Vladimir could tell us more here...
>
> Anyway, I think we should avoid patching libgcrypt, or any given library
> merged with GRUB source, as much as possible.
>
This was my goal as well. Almost all the changes are difficult to avoid.
But at least they are automated in most cases. See import_gcry script. I'm
not on my computer now. I hope to find a time to have a look until the end
of next week.

>
> Daniel
>

--0000000000000a7223060fdf30ea
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 26 janv. 2024, 20:50, Daniel Kiper &lt;<a href=
=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">On Fri, Jan 26, 2024 at 03:18:=
57AM -0500, Nikolaos Chatzikonstantinou wrote:<br>
&gt; On Thu, Jan 25, 2024 at 1:15=E2=80=AFPM Daniel Kiper &lt;<a href=3D"ma=
ilto:dkiper@net-space.pl" target=3D"_blank" rel=3D"noreferrer">dkiper@net-s=
pace.pl</a>&gt; wrote:<br>
&gt; &gt;<br>
&gt; &gt; Adding Vladimir who knows GRUB history better than I...<br>
&gt; &gt;<br>
&gt; &gt; On Wed, Jan 24, 2024 at 01:23:55AM -0500, Nikolaos Chatzikonstant=
inou wrote:<br>
&gt; &gt;<br>
&gt; &gt; [...]<br>
&gt; &gt;<br>
&gt; &gt; &gt; My apologies for the repeated messages, but I came up with j=
ust one<br>
&gt; &gt; &gt; more question that I&#39;m curious about. To summarize my qu=
estions:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; 1. Where is the libgcrypt bundle from grub from? I think my<=
br>
&gt; &gt; &gt; investigation has led me around version 1.7.0 of libgcrypt, =
but if I<br>
&gt; &gt; &gt; can get a precise commit or version, that would be useful.<b=
r>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; ... and now to my new question:<br>
&gt; &gt;<br>
&gt; &gt; Vladimir, could you help with that?<br>
&gt; &gt;<br>
&gt; &gt; &gt; 2. What is the reason libgcrypt is bundled as opposed to a r=
egular dependency?<br>
&gt; &gt;<br>
&gt; &gt; I am not entirely sure I understand the question. Could you elabo=
rate?<br>
&gt;<br>
&gt; By bundling, I mean that someone copied libgcrypt files into the GRUB =
project.<br>
&gt;<br>
&gt; To elaborate further, regular programs (not like GRUB which is a<br>
&gt; bootloader) can link statically or dynamically to libraries; but also,=
<br>
&gt; there&#39;s a third option, to dump the source code of a library direc=
tly<br>
&gt; into the source tree of the project. To my understanding this third<br=
>
&gt; option (which is not really a third linker option as it is not related=
<br>
&gt; to the linker) is chosen when the project needs to include its own<br>
&gt; patch set to the library. I am curious if GRUB has patched libgcrypt<b=
r>
&gt; for some reason, and is that why libgcrypt is bundled with GRUB?<br>
<br>
I think Vladimir could tell us more here...<br>
<br>
Anyway, I think we should avoid patching libgcrypt, or any given library<br=
>
merged with GRUB source, as much as possible.<br></blockquote></div></div><=
div dir=3D"auto">This was my goal as well. Almost all the changes are diffi=
cult to avoid. But at least they are automated in most cases. See import_gc=
ry script. I&#39;m not on my computer now. I hope to find a time to have a =
look until the end of next week.</div><div dir=3D"auto"><div class=3D"gmail=
_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">
<br>
Daniel<br>
</blockquote></div></div></div>

--0000000000000a7223060fdf30ea--


--===============5204816219022237406==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5204816219022237406==--

