Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9F902C25B78
	for <grub-devel@archiver.kernel.org>; Tue, 28 May 2024 08:16:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sBrzd-0003hg-UP; Tue, 28 May 2024 04:15:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sBrzc-0003gz-5S
 for grub-devel@gnu.org; Tue, 28 May 2024 04:15:36 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sBrza-0000pW-8F
 for grub-devel@gnu.org; Tue, 28 May 2024 04:15:35 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2e974862b00so5073861fa.0
 for <grub-devel@gnu.org>; Tue, 28 May 2024 01:15:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716884132; x=1717488932; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=xg2RaAgdY1M3YNr5mR4H7vDV54TDcIqPk3xJYSlwqlQ=;
 b=J/cZbqxIg6UgnChKqWUxrMXMPORbfKHWJ5X/Z1Hfi6cTNQpgzvRWXr+lJSF4qhmxhr
 LZxGWtvvy1cK25M2VTbtQCQuHZrpsYfZY22X9i0OAcGAKE7d4Q0g9vmry6+otGbc2cQR
 ehDnuyd0FeAdpWUZsiUY0oJm6YeXGIUpBNZ5ApBrTPIh9FKXrsEuYkuI5xXKvSGD3Vw8
 CD/0TYzsooR1wm1rQqBq4iLKFbgoxucfN7BacVokDYKoymfAqhfJVeKAga8q7+A+48Q2
 hFFpbaLCywKFo1t1ZxqPoZctBstGncg5dT8WgqU65vxIOCVi/hhkX8QqWsJZxrf/Tgsh
 RGDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716884132; x=1717488932;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=xg2RaAgdY1M3YNr5mR4H7vDV54TDcIqPk3xJYSlwqlQ=;
 b=orWo1BGwyrAJzRrpzTLZNMMYcpiMfHgtiIaTucAQaqJzloXrS0Ib/ILGhgQE2QWCF8
 G/ABRcAYzCilIr+l86MtQZMgcgZdu819P0oY454f8CeMCQkR8VW/yXZH6FCYIe6JkHh6
 eYZcVtFCdducy2t9h3vQxOT90xx6+8B/HnbVyEfcFDx1iqo3ifFvPtsv8j5cZN+mkdb8
 Nqlp53MLbVKbDHBbVgi6qZA10TkYz7t5yFEVqCa+/6VG8bhXNSMXQc/Y42SNQamgfDYU
 vl/sJSWYZCNEslQuMAD0fMZgkZ/J3YuKVWcAmQfIPAB1Ixs+u/5j1tXso6DwYfAiDz7G
 ceWg==
X-Gm-Message-State: AOJu0YyXKQgzvxpZIhMk8FipSvS+0LSisWnTTL9qg3DKa60qMDi4kZem
 1KyubfFGNhVZ2KIVMGHWQLWihJ/FO0cV2oGopUa3Zd9dCdeepeZgK3foO0o1Akuu1u2sXFUEVv3
 LuVhtn7whVy4iTSP3DowNmaHh7D7Ys2UKYq8=
X-Google-Smtp-Source: AGHT+IEhUoLIFjIVgYVDH3q0rkhajHGDn8XLhNCHvzQh+LhPNqAebNiFxXHmlaxbwWfKJqX/ank/L9rJKa3RBVGrEBE=
X-Received: by 2002:a2e:a16a:0:b0:2e1:f5d3:a6a4 with SMTP id
 38308e7fff4ca-2e95b0c9a2dmr84145861fa.23.1716884131741; Tue, 28 May 2024
 01:15:31 -0700 (PDT)
MIME-Version: 1.0
References: <20240524173007.988-1-phcoder@gmail.com>
 <20240524173007.988-5-phcoder@gmail.com>
 <20240528054919.zqnotxac7h3zncke@GaryLaptop>
In-Reply-To: <20240528054919.zqnotxac7h3zncke@GaryLaptop>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 28 May 2024 11:15:20 +0300
Message-ID: <CAEaD8JOi4X416j1CqKq7ph9yp+NovLiNZFgGKAYjUkj-m0iUEg@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] keccak: Disable acceleration with SSE asm
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x234.google.com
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
Content-Type: multipart/mixed; boundary="===============6799909250521123316=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6799909250521123316==
Content-Type: multipart/alternative; boundary="000000000000cb06bf06197f3c02"

--000000000000cb06bf06197f3c02
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry, sent wrong commit. Will resend in next version

Le mar. 28 mai 2024, 08:49, Gary Lin <glin@suse.com> a =C3=A9crit :

> On Fri, May 24, 2024 at 08:30:06PM +0300, Vladimir Serbinenko wrote:
> > ---
> >  .../lib/libgcrypt-patches/02_keccak_sse.diff  | 19 +++++++++++++++++++
> >  1 file changed, 19 insertions(+)
> >  create mode 100644 grub-core/lib/libgcrypt-patches/02_keccak_sse.diff
> >
> > diff --git a/grub-core/lib/libgcrypt-patches/02_keccak_sse.diff
> b/grub-core/lib/libgcrypt-patches/02_keccak_sse.diff
> > new file mode 100644
> > index 000000000..980ebb2b7
> > --- /dev/null
> > +++ b/grub-core/lib/libgcrypt-patches/02_keccak_sse.diff
> > @@ -0,0 +1,19 @@
> > +commit b0cf06271da5fe20360953a53a47c69da89669cd
> > +Author: Vladimir Serbinenko <phcoder@gmail.com>
> > +Date:   Sun Apr 7 06:33:11 2024 +0300
> > +
> > +    keccak: Disable acceleration with SSE asm
> > +
> > +diff --git a/grub-core/lib/libgcrypt/cipher/keccak.c
> b/grub-core/lib/libgcrypt/cipher/keccak.c
> Since this patch file is applied after importing libgcrypt to
> libgcrypt-grub,
> the target file has to be libgcrypt-grub/cipher/keccak.c.
>
> Gary Lin
>
> > +index 11e64b3e7..8b570263b 100644
> > +--- a/grub-core/lib/libgcrypt/cipher/keccak.c
> > ++++ b/grub-core/lib/libgcrypt/cipher/keccak.c
> > +@@ -251,7 +251,7 @@ keccak_absorb_lane32bi(u32 *lane, u32 x0, u32 x1)
> > + /* Construct generic 64-bit implementation. */
> > + #ifdef USE_64BIT
> > +
> > +-#if __GNUC__ >=3D 4 && defined(__x86_64__)
> > ++#if __GNUC__ >=3D 4 && defined(__x86_64__) && 0
> > +
> > + static inline void absorb_lanes64_8(u64 *dst, const byte *in)
> > + {
> > --
> > 2.39.2
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000cb06bf06197f3c02
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Sorry, sent wrong commit. Will resend in next versio=
n=C2=A0<br><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_a=
ttr">Le mar. 28 mai 2024, 08:49, Gary Lin &lt;<a href=3D"mailto:glin@suse.c=
om">glin@suse.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">On Fri, May 24, 2024 at 08:30:06PM +0300, Vladimir Serbinenko wr=
ote:<br>
&gt; ---<br>
&gt;=C2=A0 .../lib/libgcrypt-patches/02_keccak_sse.diff=C2=A0 | 19 ++++++++=
+++++++++++<br>
&gt;=C2=A0 1 file changed, 19 insertions(+)<br>
&gt;=C2=A0 create mode 100644 grub-core/lib/libgcrypt-patches/02_keccak_sse=
.diff<br>
&gt; <br>
&gt; diff --git a/grub-core/lib/libgcrypt-patches/02_keccak_sse.diff b/grub=
-core/lib/libgcrypt-patches/02_keccak_sse.diff<br>
&gt; new file mode 100644<br>
&gt; index 000000000..980ebb2b7<br>
&gt; --- /dev/null<br>
&gt; +++ b/grub-core/lib/libgcrypt-patches/02_keccak_sse.diff<br>
&gt; @@ -0,0 +1,19 @@<br>
&gt; +commit b0cf06271da5fe20360953a53a47c69da89669cd<br>
&gt; +Author: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" =
target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt;<br>
&gt; +Date:=C2=A0 =C2=A0Sun Apr 7 06:33:11 2024 +0300<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 keccak: Disable acceleration with SSE asm<br>
&gt; +<br>
&gt; +diff --git a/grub-core/lib/libgcrypt/cipher/keccak.c b/grub-core/lib/=
libgcrypt/cipher/keccak.c<br>
Since this patch file is applied after importing libgcrypt to libgcrypt-gru=
b,<br>
the target file has to be libgcrypt-grub/cipher/keccak.c.<br>
<br>
Gary Lin<br>
<br>
&gt; +index 11e64b3e7..8b570263b 100644<br>
&gt; +--- a/grub-core/lib/libgcrypt/cipher/keccak.c<br>
&gt; ++++ b/grub-core/lib/libgcrypt/cipher/keccak.c<br>
&gt; +@@ -251,7 +251,7 @@ keccak_absorb_lane32bi(u32 *lane, u32 x0, u32 x1)=
<br>
&gt; + /* Construct generic 64-bit implementation. */<br>
&gt; + #ifdef USE_64BIT<br>
&gt; + <br>
&gt; +-#if __GNUC__ &gt;=3D 4 &amp;&amp; defined(__x86_64__)<br>
&gt; ++#if __GNUC__ &gt;=3D 4 &amp;&amp; defined(__x86_64__) &amp;&amp; 0<b=
r>
&gt; + <br>
&gt; + static inline void absorb_lanes64_8(u64 *dst, const byte *in)<br>
&gt; + {<br>
&gt; -- <br>
&gt; 2.39.2<br>
&gt; <br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
</blockquote></div></div></div>

--000000000000cb06bf06197f3c02--


--===============6799909250521123316==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6799909250521123316==--

