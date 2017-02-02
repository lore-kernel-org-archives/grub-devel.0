Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZIgu-000148-Uy
	for mharc-grub-devel@gnu.org; Thu, 02 Feb 2017 09:48:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38449)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cZIgr-00010D-TB
	for grub-devel@gnu.org; Thu, 02 Feb 2017 09:48:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cZIgm-0002WL-EY
	for grub-devel@gnu.org; Thu, 02 Feb 2017 09:48:45 -0500
Received: from mail-ua0-x243.google.com ([2607:f8b0:400c:c08::243]:32800)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cZIgm-0002UW-9F
	for grub-devel@gnu.org; Thu, 02 Feb 2017 09:48:44 -0500
Received: by mail-ua0-x243.google.com with SMTP id d5so1520165uag.0
	for <grub-devel@gnu.org>; Thu, 02 Feb 2017 06:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=PKnWYaISmGGwmfIcr+ftUdvCtIdsoMxk8U7hlByO2fA=;
	b=cMlrizk6L7/oiugspjrOx1zU5KhZfrPyqGn+cxxIu/iVFe3RnaW9f6l7/KU6/Ka9Xr
	gs4zyMksPelVHMDVdiH6lp4Kl0TartR7Rh/lVmuYWeOKVD9fKnh5vCqPeHo+NR31lnKc
	qzudVauZc4NA7kBeZrZ3kJooLmaVfx+XFYiSMPQXGNkrKV5xTUcjSJ7FTOzSbX2AIKMA
	Y51MOG5hsUOudxBiDHnmI7d1lcazxaoLBRyqaIzapp+mSFpV6ghikun9TBIiXtj55DSb
	K9Ll9u0rNNbvc3PoDXSaIeuV8B5sqYWVw/4qSreRsFSKE+jw3q2qstAmYs88YBwFuW4i
	iQ3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=PKnWYaISmGGwmfIcr+ftUdvCtIdsoMxk8U7hlByO2fA=;
	b=Nqls7zMdcdBI80z43z+HC8PxZupsaLK/ySxl/oZsjFNn/E0wdKWZx9nLyAvbGo/Bqx
	5JTvXbQsnuTd81mEJ6njHRJhH9LHk03Do/Ne2wlkrfJQAoei5cjR7D8A2DYl8PXzb9d6
	w30ySGTBhx+MmzrAsUa3nWHZl2RPGCXli4XoxLR1qiVjOceAwYvkGUkhuk8Vx9zdNXue
	s5qEhpNNDQQFLRyzfiq1WXtAnvm1FhYhPHQQ84yi92cBgY+6r+iooEkzxNiOU/CCUibC
	gErc4onBwcQLY7cO6toeFFLiyE8qiVh3OX4H60xeWDVDtLV+FN/Xyg6pH5e7/Wvw3JKz
	I7Cg==
X-Gm-Message-State: AIkVDXI1dwBB0yhXnVYhhPENL85BdD3Vg0JJYgceGunMOgx7f7HpGykUfzh5p7hYiKXcWknPPeGpEv5GJX1Ijg==
X-Received: by 10.176.67.193 with SMTP id l59mr4311168ual.0.1486046921448;
	Thu, 02 Feb 2017 06:48:41 -0800 (PST)
MIME-Version: 1.0
References: <1486045677-3515-1-git-send-email-daniel.kiper@oracle.com>
	<CAA91j0XtUVQHLh=45jSkOrAW3ouuMpPpsna3O3zpeZeTqcM==g@mail.gmail.com>
In-Reply-To: <CAA91j0XtUVQHLh=45jSkOrAW3ouuMpPpsna3O3zpeZeTqcM==g@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 02 Feb 2017 14:48:31 +0000
Message-ID: <CAEaD8JOwJAkaX27CYk9i6n0SrJb1jdtjmmA8zK6rdBS8e=fNew@mail.gmail.com>
Subject: Re: [PATCH] i386/relocator: Align stack in grub_relocator64_efi
	relocator
To: Andrei Borzenkov <arvidjaar@gmail.com>,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114bd270df652b05478d42f0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::243
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Feb 2017 14:48:52 -0000

--001a114bd270df652b05478d42f0
Content-Type: text/plain; charset=UTF-8

On Thu, 2 Feb 2017, 15:43 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> On Thu, Feb 2, 2017 at 5:27 PM, Daniel Kiper <daniel.kiper@oracle.com>
> wrote:
> > Unified Extensible Firmware Interface Specification, Version 2.6,
> > section 2.3.4, x64 Platforms, boot services, says among others:
> > The stack must be 16-byte aligned. So, do it. Otherwise OS may
> > boot only by chance as it happens right now.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >  grub-core/lib/i386/relocator64.S |   16 +++++++++++++---
> >  1 file changed, 13 insertions(+), 3 deletions(-)
> >
> > diff --git a/grub-core/lib/i386/relocator64.S
> b/grub-core/lib/i386/relocator64.S
> > index 75725cf..148f38a 100644
> > --- a/grub-core/lib/i386/relocator64.S
> > +++ b/grub-core/lib/i386/relocator64.S
> > @@ -73,14 +73,22 @@ VARIABLE(grub_relocator64_rsp)
> >
> >         movq    %rax, %rsp
> >
> > +#ifdef GRUB_MACHINE_EFI
> > +       jmp     LOCAL(skip_efi_stack_align)
> > +
> >         /*
> > -        * Here is grub_relocator64_efi_start() entry point.
> > -        * Following code is shared between grub_relocator64_efi_start()
> > +        * Here is grub_relocator64_efi_start() entry point. Most of the
> > +        * code below is shared between grub_relocator64_efi_start()
> >          * and grub_relocator64_start().
> >          *
> > -        * Think twice before changing anything below!!!
> > +        * Think twice before changing anything there!!!
> >          */
> >  VARIABLE(grub_relocator64_efi_start)
> > +       /* Align the stack as UEFI spec requires. */
> > +       andq    $~15, %rsp
> > +
>
> It sounds like it should be fixed on caller side instead. I mean,
> caller allocated some memory, we cannot just arbitrary adjust it now.
> It sounds wrong.
>
Unlike normal relocator, EFI relocator didn't use .RSP field but instead
uses EFI stack, so there is no other place to fix this.

>
> > +LOCAL(skip_efi_stack_align):
> > +#endif
> >         /* mov imm64, %rax */
> >         .byte   0x48
> >         .byte   0xb8
> > @@ -128,8 +136,10 @@ LOCAL(jump_addr):
> >  VARIABLE(grub_relocator64_rip)
> >         .quad   0
> >
> > +#ifdef GRUB_MACHINE_EFI
> >         /* Here grub_relocator64_efi_start() ends. Ufff... */
> >  VARIABLE(grub_relocator64_efi_end)
> > +#endif
> >
> >  #ifndef __x86_64__
> >         .p2align        4
> > --
> > 1.7.10.4
> >
>

--001a114bd270df652b05478d42f0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, 2 Feb 2017, 15:=
43 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gm=
ail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Thu, Feb =
2, 2017 at 5:27 PM, Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.=
com" class=3D"gmail_msg" target=3D"_blank">daniel.kiper@oracle.com</a>&gt; =
wrote:<br class=3D"gmail_msg">
&gt; Unified Extensible Firmware Interface Specification, Version 2.6,<br c=
lass=3D"gmail_msg">
&gt; section 2.3.4, x64 Platforms, boot services, says among others:<br cla=
ss=3D"gmail_msg">
&gt; The stack must be 16-byte aligned. So, do it. Otherwise OS may<br clas=
s=3D"gmail_msg">
&gt; boot only by chance as it happens right now.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.=
com" class=3D"gmail_msg" target=3D"_blank">daniel.kiper@oracle.com</a>&gt;<=
br class=3D"gmail_msg">
&gt; ---<br class=3D"gmail_msg">
&gt;=C2=A0 grub-core/lib/i386/relocator64.S |=C2=A0 =C2=A016 +++++++++++++-=
--<br class=3D"gmail_msg">
&gt;=C2=A0 1 file changed, 13 insertions(+), 3 deletions(-)<br class=3D"gma=
il_msg">
&gt;<br class=3D"gmail_msg">
&gt; diff --git a/grub-core/lib/i386/relocator64.S b/grub-core/lib/i386/rel=
ocator64.S<br class=3D"gmail_msg">
&gt; index 75725cf..148f38a 100644<br class=3D"gmail_msg">
&gt; --- a/grub-core/lib/i386/relocator64.S<br class=3D"gmail_msg">
&gt; +++ b/grub-core/lib/i386/relocator64.S<br class=3D"gmail_msg">
&gt; @@ -73,14 +73,22 @@ VARIABLE(grub_relocator64_rsp)<br class=3D"gmail_m=
sg">
&gt;<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0movq=C2=A0 =C2=A0 %rax, %rsp<br class=
=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; +#ifdef GRUB_MACHINE_EFI<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0jmp=C2=A0 =C2=A0 =C2=A0LOCAL(skip_efi_stac=
k_align)<br class=3D"gmail_msg">
&gt; +<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br class=3D"gmail_msg">
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Here is grub_relocator64_efi_start() en=
try point.<br class=3D"gmail_msg">
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Following code is shared between grub_r=
elocator64_efi_start()<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Here is grub_relocator64_efi_start() en=
try point. Most of the<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * code below is shared between grub_reloc=
ator64_efi_start()<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * and grub_relocator64_start().<br c=
lass=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *<br class=3D"gmail_msg">
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Think twice before changing anything be=
low!!!<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Think twice before changing anything th=
ere!!!<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br class=3D"gmail_msg">
&gt;=C2=A0 VARIABLE(grub_relocator64_efi_start)<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Align the stack as UEFI spec requires. =
*/<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0andq=C2=A0 =C2=A0 $~15, %rsp<br class=3D"g=
mail_msg">
&gt; +<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
It sounds like it should be fixed on caller side instead. I mean,<br class=
=3D"gmail_msg">
caller allocated some memory, we cannot just arbitrary adjust it now.<br cl=
ass=3D"gmail_msg">
It sounds wrong.<br class=3D"gmail_msg"></blockquote></div><div>Unlike norm=
al relocator, EFI relocator didn&#39;t use .RSP field but instead uses EFI =
stack, so there is no other place to fix this.</div><div class=3D"gmail_quo=
te"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
&gt; +LOCAL(skip_efi_stack_align):<br class=3D"gmail_msg">
&gt; +#endif<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* mov imm64, %rax */<br class=3D"gma=
il_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.byte=C2=A0 =C2=A00x48<br class=3D"gm=
ail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.byte=C2=A0 =C2=A00xb8<br class=3D"gm=
ail_msg">
&gt; @@ -128,8 +136,10 @@ LOCAL(jump_addr):<br class=3D"gmail_msg">
&gt;=C2=A0 VARIABLE(grub_relocator64_rip)<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.quad=C2=A0 =C2=A00<br class=3D"gmail=
_msg">
&gt;<br class=3D"gmail_msg">
&gt; +#ifdef GRUB_MACHINE_EFI<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Here grub_relocator64_efi_start() =
ends. Ufff... */<br class=3D"gmail_msg">
&gt;=C2=A0 VARIABLE(grub_relocator64_efi_end)<br class=3D"gmail_msg">
&gt; +#endif<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;=C2=A0 #ifndef __x86_64__<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.p2align=C2=A0 =C2=A0 =C2=A0 =C2=A0 4=
<br class=3D"gmail_msg">
&gt; --<br class=3D"gmail_msg">
&gt; 1.7.10.4<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
</blockquote></div>

--001a114bd270df652b05478d42f0--

