Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B6CB7C04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 11:25:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7vi2-0007kY-20; Fri, 17 May 2024 07:25:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7vhz-0007kK-KT
 for grub-devel@gnu.org; Fri, 17 May 2024 07:25:07 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7vhx-0001lA-RH
 for grub-devel@gnu.org; Fri, 17 May 2024 07:25:07 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2e6f51f9de4so7489051fa.3
 for <grub-devel@gnu.org>; Fri, 17 May 2024 04:25:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715945102; x=1716549902; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=qPYiJd6gFIppd/8yLUfGKqi6KnWoIsuCZoQJiU97JvY=;
 b=J4Iiz/d4CUU+F5lTnrQWx3W2wJX8gmtpGl62MDClOykYx78J4YKukGvOZwk7SCYl5I
 xIAqTlKW/RGVXP8OqTDLO6wsu1nJXue1nDHaF9Div/VtPZuxfu/9hV3HjP71kBd6RKE5
 y5ImpZknfIuUPS6lG5DQd0WC1OK5knWBtYdSK+5gbjn11JpVaNezfcJJP87S8O0cgJLx
 PadYIYhhDnb9thY+M5t3vMpKpaW2Uk7STvWytjKalX521vL6F4CnAiFm2dSnytouTQ+A
 oEQd9Bvt5swCOpQRBnJ0aoAcChwo1+KN6MRNmUJo+2ZQ6b7/R0tuL0F+7b9rfMw9Tpnc
 Ja8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715945102; x=1716549902;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=qPYiJd6gFIppd/8yLUfGKqi6KnWoIsuCZoQJiU97JvY=;
 b=krIs7W3s9ejepXZOJx3o92qZS6k3rLCozhbWxEt5t6CDmLfhV835oLkZv5w++W0WUO
 OmL/4CKblfvFDDsxTXjcE1fAFAwEkUnWt/fVF1usKewfL2RFmjbmYvGCOI+XWzdX8GyC
 5SQl7Q0XoNKw5IyqMiRuuCwVDD9nqggTJC+aaPLBrBS/JW0d7RQGGUAhjTb+fWAKBqzG
 lDTRBhw1keYIDEd1Oz51Y37tvhHJnn+Ktip31w7c2VK5W0G9qD6Q5ppbA3LDVwxSmayI
 zAcvgK7cPxkjawfuhO6a80htbJimYJoDD+eEBZSXQezMGGVtH7zkzUqVXneh5knSbH5H
 wnTg==
X-Gm-Message-State: AOJu0Yz6dcfe5s3GGHPYRy2IJAqPPKJpFrI+BfXwTJEsWDGImHcp6mIp
 mBOKFKG/jMB7UENUE2xMMwCxjCign18fV17eM1VPcGaeTQ3C9Qr/uVoijz1KDMdhYwqUQ2nB5bQ
 dO4aLFgjc6K4OHXKa11mbMhL9+5d8+prIHila+Q==
X-Google-Smtp-Source: AGHT+IFqBVSSZMfz+/KYkT5cqK4ezzdVUon3yP8wqtZP2UcP+MDdgvs8L58CVDn8ZpqLRIzn3JN0viILC/nQ7mtZMPU=
X-Received: by 2002:a05:651c:1a21:b0:2e2:64d:6849 with SMTP id
 38308e7fff4ca-2e52039dc74mr210722511fa.50.1715945101720; Fri, 17 May 2024
 04:25:01 -0700 (PDT)
MIME-Version: 1.0
References: <20240516182743.2350-1-phcoder@gmail.com>
 <20240516182743.2350-3-phcoder@gmail.com>
 <20240517111546.zpssh6ghqa3j5tbh@tomti.i.net-space.pl>
In-Reply-To: <20240517111546.zpssh6ghqa3j5tbh@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 17 May 2024 14:24:50 +0300
Message-ID: <CAEaD8JOm1mY97LfAWSQEVkohYk6Qtu0f3ZkYMwCu6GOvNrd0Nw@mail.gmail.com>
Subject: Re: [PATCH 3/3] keccak: Disable acceleration with SSE asm
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>, 
 Nikolaos Chatzikonstantinou <nchatz314@gmail.com>,
 Oskari Pirhonen <xxc3ncoredxx@gmail.com>, Patrick Steinhardt <ps@pks.im>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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
Content-Type: multipart/mixed; boundary="===============8604980289495803636=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8604980289495803636==
Content-Type: multipart/alternative; boundary="0000000000003e049a0618a49a93"

--0000000000003e049a0618a49a93
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 17 mai 2024, 14:15, Daniel Kiper <dkiper@net-space.pl> a =C3=A9crit=
 :

> Why is this patch needed? Should not we disable SSE using compiler flags?
>
We do but the code in question uses SSE on every x64 platform. So we need
to disable this acceleration. At least for now. If we want to enable SSE
(maybe we should) we can revisit this but this is a separate discussion and
separate patchset

>
> Daniel
>
> On Thu, May 16, 2024 at 09:27:43PM +0300, Vladimir Serbinenko wrote:
> > ---
> >  grub-core/lib/libgcrypt/cipher/keccak.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/grub-core/lib/libgcrypt/cipher/keccak.c
> b/grub-core/lib/libgcrypt/cipher/keccak.c
> > index 11e64b3e7..8b570263b 100644
> > --- a/grub-core/lib/libgcrypt/cipher/keccak.c
> > +++ b/grub-core/lib/libgcrypt/cipher/keccak.c
> > @@ -251,7 +251,7 @@ keccak_absorb_lane32bi(u32 *lane, u32 x0, u32 x1)
> >  /* Construct generic 64-bit implementation. */
> >  #ifdef USE_64BIT
> >
> > -#if __GNUC__ >=3D 4 && defined(__x86_64__)
> > +#if __GNUC__ >=3D 4 && defined(__x86_64__) && 0
> >
> >  static inline void absorb_lanes64_8(u64 *dst, const byte *in)
> >  {
>

--0000000000003e049a0618a49a93
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 17 mai 2024, 14:15, Daniel Kiper &lt;<a href=
=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">Why is this patch needed? Shou=
ld not we disable SSE using compiler flags?<br></blockquote></div></div><di=
v dir=3D"auto">We do but the code in question uses SSE on every x64 platfor=
m. So we need to disable this acceleration. At least for now. If we want to=
 enable SSE (maybe we should) we can revisit this but this is a separate di=
scussion and separate patchset</div><div dir=3D"auto"><div class=3D"gmail_q=
uote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">
<br>
Daniel<br>
<br>
On Thu, May 16, 2024 at 09:27:43PM +0300, Vladimir Serbinenko wrote:<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/lib/libgcrypt/cipher/keccak.c | 2 +-<br>
&gt;=C2=A0 1 file changed, 1 insertion(+), 1 deletion(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/lib/libgcrypt/cipher/keccak.c b/grub-core/lib/l=
ibgcrypt/cipher/keccak.c<br>
&gt; index 11e64b3e7..8b570263b 100644<br>
&gt; --- a/grub-core/lib/libgcrypt/cipher/keccak.c<br>
&gt; +++ b/grub-core/lib/libgcrypt/cipher/keccak.c<br>
&gt; @@ -251,7 +251,7 @@ keccak_absorb_lane32bi(u32 *lane, u32 x0, u32 x1)<=
br>
&gt;=C2=A0 /* Construct generic 64-bit implementation. */<br>
&gt;=C2=A0 #ifdef USE_64BIT<br>
&gt;<br>
&gt; -#if __GNUC__ &gt;=3D 4 &amp;&amp; defined(__x86_64__)<br>
&gt; +#if __GNUC__ &gt;=3D 4 &amp;&amp; defined(__x86_64__) &amp;&amp; 0<br=
>
&gt;<br>
&gt;=C2=A0 static inline void absorb_lanes64_8(u64 *dst, const byte *in)<br=
>
&gt;=C2=A0 {<br>
</blockquote></div></div></div>

--0000000000003e049a0618a49a93--


--===============8604980289495803636==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8604980289495803636==--

