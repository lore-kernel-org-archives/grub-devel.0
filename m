Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 25622C87FD2
	for <grub-devel@archiver.kernel.org>; Mon, 11 Aug 2025 14:15:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulTIB-0006WW-1f; Mon, 11 Aug 2025 10:14:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ulTI4-0006V3-J5
 for grub-devel@gnu.org; Mon, 11 Aug 2025 10:14:20 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ulTI0-0004OR-Fy
 for grub-devel@gnu.org; Mon, 11 Aug 2025 10:14:19 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-33211f7f06eso49211601fa.2
 for <grub-devel@gnu.org>; Mon, 11 Aug 2025 07:13:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1754921627; x=1755526427; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=Ki4Egx+G2Vv0J+o8A/yxrjOWRhXeCw8cRqRfHKYwegc=;
 b=lUUfrV24ilo1WfgyAppBL/PkCrpyklu8fQZL9xadwvRHK97CziwTdGfYFePaRd5oND
 uIbIAaocHKJUbO3M+kEcS7C7yDNMQ6L8Q9tLwWGwLLUWqRSqkMjDbQeg7pgQ7FhAa2qT
 6S7hVH4yfO46N0/WdYq1gnPzG6gA+yrg2Sg46gGDXhp1tiLPNyGM/T1Gjktm2u1hazGv
 IwWGIiMWZD5amYM0WJ4cVXvJ6cCjImPPtAMlmthAqcD0h2aSYvYdF/fDD/MKsEglj5I0
 URreojqBFYegN/ihdX6M756OM7FVmQdg0nLO6pb+WHLslrsnsMgxsc8x+2y1p+OfIiwi
 bfuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754921627; x=1755526427;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Ki4Egx+G2Vv0J+o8A/yxrjOWRhXeCw8cRqRfHKYwegc=;
 b=bKCO+kRZTFh5c2fIpP2Bp0Gq/Cf70gXbwCNDf5PEu3grzmhy3ISpBRJyjaJwH2RrzO
 mxbw8P3QnKfM66cUV41cLsCssTEeCAFd+yU7sSqr55mPLcajXBzJDhxwFkI+9Pmitdhb
 WNHli24fR8737d+7Q08A5nC/bbZ/C5gTNq47fk8XPvW80wQjQaUUKcGWocg4msd9a1y3
 d142nVeONGs9APMQekkYFG5/9cC87oyeHPv4KXHO6W17W1HJKcQDEQ0jqWHHkTGg7Vw2
 NkEdEPLLAef90qB74nHlrUL7FYSk0+oE4weY95QMC4am+yLFOn0OVFeg4qh0oAmvQVTV
 uBCg==
X-Gm-Message-State: AOJu0YzQXbWa1XcDZ6qO4S7uGQl6mccsdYnANpZPpaBDaVpfXhKP9IMw
 TyiSaMw5D1sFPm5ATg46D1T/U8NBabVOC1oVSz71gN7wdzEx0BZft+/jx1y7Fm0NDqoKfYVe0ui
 uV+YoyBw2+uorrzAXuvWkAWBohsnXo6I=
X-Gm-Gg: ASbGnctwxicjjExQWQBMX71+fOWVgLcYQHWnH8l0Pdjrh/559SJkIxG4amb5sLZyKqX
 8vd6hk1UZTnBBE1PX6Q39IYWdRXpILrOsCtOIbDU+38/KG0fGceCrINE2BobX/BsTgF4PdA/mJj
 nHw9FX0dbbQPpK572nulzs1XwlpCUWqH03OzKm4Mp9RdacrmsI3psG4nI/4mx34ZhBmaBYvZK5X
 hecWoqA2p4S2q8MPA==
X-Google-Smtp-Source: AGHT+IHqjLavpHwOnOb3T9E7MNlmF+kV5epssjFoaV6XeYRjZS2Y/pocPtxOHia6lM6KI2p9CPTBFznm/01IHL7tiX0=
X-Received: by 2002:a05:651c:2120:b0:332:4e49:cfcf with SMTP id
 38308e7fff4ca-333b8969a12mr18344491fa.19.1754921626449; Mon, 11 Aug 2025
 07:13:46 -0700 (PDT)
MIME-Version: 1.0
References: <20250801143052.251913-1-phcoder@gmail.com>
 <20250801143052.251913-3-phcoder@gmail.com>
 <CAEg-Je8MNyon0Yb2JdfTg9FtK_cg-7RGknhf92DVd=kchfG59g@mail.gmail.com>
In-Reply-To: <CAEg-Je8MNyon0Yb2JdfTg9FtK_cg-7RGknhf92DVd=kchfG59g@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Aug 2025 17:13:35 +0300
X-Gm-Features: Ac12FXx2K3JyIqt2yM1McJEZso0TsES-ot-tJmo_bsqL6CngXOmPH9mnZKNFzFM
Message-ID: <CAEaD8JMu1PFi=4XkKsfCExFJi3xT6uo_o0MYp+Wc6b-w-7QMFQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] zfs: Support datto encryption
To: Neal Gompa <ngompa13@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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
Content-Type: multipart/mixed; boundary="===============5623388173300146313=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5623388173300146313==
Content-Type: multipart/alternative; boundary="000000000000273fa9063c1788c2"

--000000000000273fa9063c1788c2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 11 ao=C3=BBt 2025, 16:49, Neal Gompa <ngompa13@gmail.com> a =C3=A9c=
rit :

> On Fri, Aug 1, 2025 at 7:41=E2=80=AFAM Vladimir Serbinenko <phcoder@gmail=
.com>
> wrote:
> >
> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
> > ---
> >  grub-core/fs/zfs/zfs.c      | 502 ++++++++++++++++++++++++++++++++----
> >  grub-core/fs/zfs/zfscrypt.c | 335 +++++++++++++++++++++---
> >  include/grub/zfs/zfs.h      |  54 +++-
> >  3 files changed, 793 insertions(+), 98 deletions(-)
> >
> > diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
> > index b88a2b032..da1661680 100644
> > --- a/grub-core/fs/zfs/zfs.c
> > +++ b/grub-core/fs/zfs/zfs.c
> > @@ -227,6 +227,10 @@ struct subvolume
> >      grub_uint64_t txg;
> >      grub_uint64_t algo;
> >    } *keyring;
> > +
> > +  struct grub_zfs_datto_key key_datto;
> > +
> > +  int is_datto_encrypted;
> >  };
>
> Do we really need to call this "datto ZFS encryption"? It's been a
> while since I was engaged in OpenZFS development, but I'm pretty sure
> it's still the standard ZFS native encryption for OpenZFS.
>
We need to call it something. There are 2 ways of encrypting: Oracle and
Datto. And we need to distinguish then somehow. Given that "datto" is part
of its feature name I thought it's a good possibility for naming it in this
patch.

>
>
> --
> =E7=9C=9F=E5=AE=9F=E3=81=AF=E3=81=84=E3=81=A4=E3=82=82=E4=B8=80=E3=81=A4=
=EF=BC=81/ Always, there's only one truth!
>

--000000000000273fa9063c1788c2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><br><div class=3D"gmail_quote gmail_q=
uote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 11 ao=C3=BBt =
2025, 16:49, Neal Gompa &lt;<a href=3D"mailto:ngompa13@gmail.com">ngompa13@=
gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">On Fri, Aug 1, 2025 at 7:41=E2=80=AFAM Vladimir Serbinenko &lt;<a href=
=3D"mailto:phcoder@gmail.com" target=3D"_blank" rel=3D"noreferrer">phcoder@=
gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Signed-off-by: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail=
.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/fs/zfs/zfs.c=C2=A0 =C2=A0 =C2=A0 | 502 +++++++++++++++=
+++++++++++++++++----<br>
&gt;=C2=A0 grub-core/fs/zfs/zfscrypt.c | 335 +++++++++++++++++++++---<br>
&gt;=C2=A0 include/grub/zfs/zfs.h=C2=A0 =C2=A0 =C2=A0 |=C2=A0 54 +++-<br>
&gt;=C2=A0 3 files changed, 793 insertions(+), 98 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c<br>
&gt; index b88a2b032..da1661680 100644<br>
&gt; --- a/grub-core/fs/zfs/zfs.c<br>
&gt; +++ b/grub-core/fs/zfs/zfs.c<br>
&gt; @@ -227,6 +227,10 @@ struct subvolume<br>
&gt;=C2=A0 =C2=A0 =C2=A0 grub_uint64_t txg;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 grub_uint64_t algo;<br>
&gt;=C2=A0 =C2=A0 } *keyring;<br>
&gt; +<br>
&gt; +=C2=A0 struct grub_zfs_datto_key key_datto;<br>
&gt; +<br>
&gt; +=C2=A0 int is_datto_encrypted;<br>
&gt;=C2=A0 };<br>
<br>
Do we really need to call this &quot;datto ZFS encryption&quot;? It&#39;s b=
een a<br>
while since I was engaged in OpenZFS development, but I&#39;m pretty sure<b=
r>
it&#39;s still the standard ZFS native encryption for OpenZFS.<br></blockqu=
ote></div></div><div dir=3D"auto">We need to call it something. There are 2=
 ways of encrypting: Oracle and Datto. And we need to distinguish then some=
how. Given that &quot;datto&quot; is part of its feature name I thought it&=
#39;s a good possibility for naming it in this patch.</div><div dir=3D"auto=
"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">
<br>
<br>
-- <br>
=E7=9C=9F=E5=AE=9F=E3=81=AF=E3=81=84=E3=81=A4=E3=82=82=E4=B8=80=E3=81=A4=EF=
=BC=81/ Always, there&#39;s only one truth!<br>
</blockquote></div></div></div>

--000000000000273fa9063c1788c2--


--===============5623388173300146313==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5623388173300146313==--

