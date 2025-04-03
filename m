Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4C36AC3600C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 22:38:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0TCq-0000of-TL; Thu, 03 Apr 2025 18:38:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0TCo-0000mO-VB
 for grub-devel@gnu.org; Thu, 03 Apr 2025 18:38:38 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0TCm-00082d-U5
 for grub-devel@gnu.org; Thu, 03 Apr 2025 18:38:38 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-30bee1cb370so12177561fa.1
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 15:38:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743719914; x=1744324714; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=vflD8Q3g9ZlnbGaNtIPRGE7c/vJ8QHiba0MmBhnzykg=;
 b=brSueX6eULchthE4Ct9uCYvUHtwqAEAI0zXwafhmycpi3Yn2SFfx09+jQCFUHy1pxH
 bCOa687ovynfxagCQG13kY51vGGjyEqZRlmPIS2PUth061dUSNBK6sRs8hc/6nimC2FR
 Gby64i4a1X+fOY3cp2D3P0BwdLy2j5GWpLsT+OX/i8+msmzKcT5plY6XIQKJ7BVgZ+ZW
 PSl4c8CQRFz+NEYFHYAnYhhm2AbRS92Fo4bDdPm8A4+ua2XmQovb/UG2DSoanrdd/zw7
 Ea6Q7IO7LhNguoNrFMjpJbYzHZjId60rNLU1DDZrnizkZKclUbvWKDqppkwvM+ospPIv
 qRLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743719914; x=1744324714;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=vflD8Q3g9ZlnbGaNtIPRGE7c/vJ8QHiba0MmBhnzykg=;
 b=F2pFPDp+mAJblS7sogNtVGo7GaSaYCNcEPURZV1bg0OtG8mPqYxqbRGpY+oXWplAfT
 Pj/O2sGvrH2DZ98/gj6JHJvojj7z3KprccdFE6G8L6A0XZzCTlQ4JLTOWrFk0oXIsPv/
 +vQGLMS//NiMe/PB0zGYxG3lO+myULg9h6RFEWNQ1qFHKDA9/yWeK2M+y5i9ZDc5JhFz
 pKnxQKM1eCz8DGfo7pYtQnR16aGFa3nFxq10Vfj+F4MXLmhiTzfqXCTVFpO3Q95fmwBd
 fuQTeLrLq6CyJTOBeSI0NaLWD1teQ8bS9xnbYW1wip8hnyvNQEvO+Z9vSA7BUZ+EjByS
 F4hw==
X-Gm-Message-State: AOJu0Yy2Zd4jLjZPww9EeCQd5zAK12A7XC0iddSUsmJTE5i0YJcuV+lI
 XwgdRh/FrVT6n3XHJEBqwMj34fz0nPoLKBDX4E4iDtpqvTMM6iVtHm6r+Dg3bjUY6+1hFWFvXYZ
 qonmhk3QoMVpJPpjK3g1j1jpVF8FpZiTU
X-Gm-Gg: ASbGnct/O7QalxU6gSt8WX3r3ugrs0JADMo4Z3Tq8jsIIRwoEYzpP6FduEA5jZzHvLc
 9HAmMrVqBw4GXZm0bxp3DntWKzDKul024dN3GTOJoQXLZveU42bhCt6HSyvqZnRl/9hT1SiciQ7
 Ws61Uo7sEYgjaMVHtWcrzN2WPd
X-Google-Smtp-Source: AGHT+IFjn8wqk3pFyrlGD1t4MKh3JB9sLzEplbPPIKzDQ5X+72nfrGGCT99ylwRiyCUbj/83xRuc8lKtIW2tg2flib4=
X-Received: by 2002:a05:651c:1464:b0:30b:ee78:79d2 with SMTP id
 38308e7fff4ca-30f0c061b2bmr1227521fa.36.1743719913839; Thu, 03 Apr 2025
 15:38:33 -0700 (PDT)
MIME-Version: 1.0
References: <20250401125921.2794962-1-phcoder@gmail.com>
 <20250401125921.2794962-5-phcoder@gmail.com>
 <20250403150616.xjkxmc3dbemrdwxs@tomti.i.net-space.pl>
In-Reply-To: <20250403150616.xjkxmc3dbemrdwxs@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 4 Apr 2025 01:38:23 +0300
X-Gm-Features: ATxdqUF1tX59VhUdU8svNR82jXuO0MEBt0-K5tQ3VLB1XdAhy0GuLadr1S-EUoM
Message-ID: <CAEaD8JPuJYZhfCE9qFvbka9gesNejnBypw6ebn9GJ6HjBJ5tMg@mail.gmail.com>
Subject: Re: [PATCH 5/7] keccak: Disable acceleration with SSE asm
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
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
Content-Type: multipart/mixed; boundary="===============1672069180639276956=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1672069180639276956==
Content-Type: multipart/alternative; boundary="0000000000000d66400631e76ec4"

--0000000000000d66400631e76ec4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 3 avr. 2025, 18:06, Daniel Kiper <dkiper@net-space.pl> a =C3=A9crit=
 :

> On Tue, Apr 01, 2025 at 03:58:56PM +0300, Vladimir Serbinenko wrote:
> > Libgcrypt code assumes that on x64 all SSE registers are fair game.
> > While it's true that CPUs in question support it, we disable it in
> > our compilation options. Disable the offending optimization.
> >
> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
> > ---
> >  .../lib/libgcrypt-patches/02_keccak_sse.patch | 23 +++++++++++++++++++
> >  1 file changed, 23 insertions(+)
> >  create mode 100644 grub-core/lib/libgcrypt-patches/02_keccak_sse.patch
> >
> > diff --git a/grub-core/lib/libgcrypt-patches/02_keccak_sse.patch
> b/grub-core/lib/libgcrypt-patches/02_keccak_sse.patch
> > new file mode 100644
> > index 000000000..c153518da
> > --- /dev/null
> > +++ b/grub-core/lib/libgcrypt-patches/02_keccak_sse.patch
> > @@ -0,0 +1,23 @@
> > +commit b0cf06271da5fe20360953a53a47c69da89669cd
> > +Author: Vladimir Serbinenko <phcoder@gmail.com>
> > +Date:   Sun Apr 7 06:33:11 2024 +0300
> > +
> > +    keccak: Disable acceleration with SSE asm
> > +
> > +    Libgcrypt code assumes that on x64 all SSE registers are fair game=
.
> > +    While it's true that CPUs in question support it, we disable it in
> > +    our compilation options. Disable the offending optimization.
>
> Please add your SOB here too. If you do that you can add
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> here and above...
>
> And it would be nice if you fix these warnings:
>
>   Applying: keccak: Disable acceleration with SSE asm
>   .git/rebase-apply/patch:29: trailing whitespace.
>
>   .git/rebase-apply/patch:32: trailing whitespace.
>
>   warning: 2 lines add whitespace errors.
>
Impossible without breaking the patch

>
> Daniel
>

--0000000000000d66400631e76ec4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 3 avr. 2025, 18:06, Dani=
el Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>=
&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Tue, =
Apr 01, 2025 at 03:58:56PM +0300, Vladimir Serbinenko wrote:<br>
&gt; Libgcrypt code assumes that on x64 all SSE registers are fair game.<br=
>
&gt; While it&#39;s true that CPUs in question support it, we disable it in=
<br>
&gt; our compilation options. Disable the offending optimization.<br>
&gt;<br>
&gt; Signed-off-by: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail=
.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 .../lib/libgcrypt-patches/02_keccak_sse.patch | 23 +++++++++++++=
++++++<br>
&gt;=C2=A0 1 file changed, 23 insertions(+)<br>
&gt;=C2=A0 create mode 100644 grub-core/lib/libgcrypt-patches/02_keccak_sse=
.patch<br>
&gt;<br>
&gt; diff --git a/grub-core/lib/libgcrypt-patches/02_keccak_sse.patch b/gru=
b-core/lib/libgcrypt-patches/02_keccak_sse.patch<br>
&gt; new file mode 100644<br>
&gt; index 000000000..c153518da<br>
&gt; --- /dev/null<br>
&gt; +++ b/grub-core/lib/libgcrypt-patches/02_keccak_sse.patch<br>
&gt; @@ -0,0 +1,23 @@<br>
&gt; +commit b0cf06271da5fe20360953a53a47c69da89669cd<br>
&gt; +Author: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" =
target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt;<br>
&gt; +Date:=C2=A0 =C2=A0Sun Apr 7 06:33:11 2024 +0300<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 keccak: Disable acceleration with SSE asm<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 Libgcrypt code assumes that on x64 all SSE registers ar=
e fair game.<br>
&gt; +=C2=A0 =C2=A0 While it&#39;s true that CPUs in question support it, w=
e disable it in<br>
&gt; +=C2=A0 =C2=A0 our compilation options. Disable the offending optimiza=
tion.<br>
<br>
Please add your SOB here too. If you do that you can add<br>
Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt; here and=
 above...<br>
<br>
And it would be nice if you fix these warnings:<br>
<br>
=C2=A0 Applying: keccak: Disable acceleration with SSE asm<br>
=C2=A0 .git/rebase-apply/patch:29: trailing whitespace.<br>
<br>
=C2=A0 .git/rebase-apply/patch:32: trailing whitespace.<br>
<br>
=C2=A0 warning: 2 lines add whitespace errors.<br></blockquote></div></div>=
<div dir=3D"auto">Impossible without breaking the patch</div><div dir=3D"au=
to"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">
<br>
Daniel<br>
</blockquote></div></div></div>

--0000000000000d66400631e76ec4--


--===============1672069180639276956==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1672069180639276956==--

