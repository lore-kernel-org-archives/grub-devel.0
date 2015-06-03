Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z0D99-000575-LE
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2015 14:12:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37412)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z0D94-0004zp-EQ
	for grub-devel@gnu.org; Wed, 03 Jun 2015 14:12:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z0D93-0006ld-5H
	for grub-devel@gnu.org; Wed, 03 Jun 2015 14:12:06 -0400
Received: from mail-wi0-x236.google.com ([2a00:1450:400c:c05::236]:38700)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z0D92-0006lT-WB
	for grub-devel@gnu.org; Wed, 03 Jun 2015 14:12:05 -0400
Received: by wibdt2 with SMTP id dt2so22797137wib.1
	for <grub-devel@gnu.org>; Wed, 03 Jun 2015 11:12:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=YEkUC83VobEdorlNA7+PlJ/b68tb4QYmYMzgNa08X8Y=;
	b=sskDxXNPWGNP0IPCaoU6eoa5vIimBMGzhTjmcW55nfOgmBwUl89LVMGBq3xma9XrjN
	ToCpiC87MxTf48VGZZh3kwKM0+Qr1FkRzgRQkWHpx1WMFGyn3x29tAXv0cY0rOp0LEfN
	n+dKasPcDouJM8Z4akkGKh3k+mXYB/LaPXIvnnQrLD4PWPQ0sBTdlx5C9mNWngmF3cMV
	43nxt/wemVGCQVQV8I2pANMWWDVeRuG4bTBqwa9TjKcUZfqcsSHu/rLjfAIuG045NFu2
	zCzlegT/uTWSCIufDF5E4rPiOwLf5UMyM5ZcUlcJAjkQKEF/v05Pn4h2m3iYjbM22uS4
	3Y+w==
MIME-Version: 1.0
X-Received: by 10.194.59.79 with SMTP id x15mr46088746wjq.81.1433355123652;
	Wed, 03 Jun 2015 11:12:03 -0700 (PDT)
Received: by 10.27.85.79 with HTTP; Wed, 3 Jun 2015 11:12:02 -0700 (PDT)
Received: by 10.27.85.79 with HTTP; Wed, 3 Jun 2015 11:12:02 -0700 (PDT)
In-Reply-To: <20150603211024.4fdca868@opensuse.site>
References: <20150602120917.GI8790@bivouac.eciton.net>
	<CAEaD8JMUuHKmrrL=24F4_430=X2cYxYAYnzBz35FZraYjisHjQ@mail.gmail.com>
	<20150602145531.GK8790@bivouac.eciton.net>
	<556DDBCC.3000500@gmail.com>
	<20150602195112.5d178bb7@opensuse.site>
	<20150603110650.GM8790@bivouac.eciton.net>
	<20150603192916.3318ceef@opensuse.site>
	<20150603165212.GO8790@bivouac.eciton.net>
	<20150603211024.4fdca868@opensuse.site>
Date: Wed, 3 Jun 2015 20:12:02 +0200
Message-ID: <CAEaD8JNhM36NqtSjB7YuKoHw4CjTeRX6QTnR0T_-Pe5cN_AQ_g@mail.gmail.com>
Subject: Re: arm64 softfloat
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=047d7b8737aefb7e8e0517a0fe17
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::236
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Leif Lindholm <leif.lindholm@linaro.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 03 Jun 2015 18:12:10 -0000

--047d7b8737aefb7e8e0517a0fe17
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Ok with me as well. Go ahead
On Jun 3, 2015 8:10 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote:

> =D0=92 Wed, 3 Jun 2015 17:52:12 +0100
> Leif Lindholm <leif.lindholm@linaro.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > > >
> > > > https://gcc.gnu.org/onlinedocs/gcc/AArch64-Options.html
> > > > ---
> > > > Generate code which uses only the general registers.
> > > > ---
> > >
> > > Sure, I know this. Unfortunately it does not say how it is related to
> > > floating point arithmetic at all. armclang at least makes it explicit=
.
> >
> > While it could more explicit, I am not aware of any A64 floating-point
> > instructions that can operate without floating-point registers.
> >
> > Also, I spoke with the ARM gcc devs - the gcc documentation is
> > intended to be improved to also state that "-mgeneral-regs-only is
> > equivalent to +nofp being specified".
> >
>
>
> Sounds like it is OK then.
>

--047d7b8737aefb7e8e0517a0fe17
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Ok with me as well. Go ahead</p>
<div class=3D"gmail_quote">On Jun 3, 2015 8:10 PM, &quot;Andrei Borzenkov&q=
uot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt;=
 wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=D0=92 Wed, =
3 Jun 2015 17:52:12 +0100<br>
Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif.lindholm=
@linaro.org</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; <a href=3D"https://gcc.gnu.org/onlinedocs/gcc/AArch64-Option=
s.html" target=3D"_blank">https://gcc.gnu.org/onlinedocs/gcc/AArch64-Option=
s.html</a><br>
&gt; &gt; &gt; ---<br>
&gt; &gt; &gt; Generate code which uses only the general registers.<br>
&gt; &gt; &gt; ---<br>
&gt; &gt;<br>
&gt; &gt; Sure, I know this. Unfortunately it does not say how it is relate=
d to<br>
&gt; &gt; floating point arithmetic at all. armclang at least makes it expl=
icit.<br>
&gt;<br>
&gt; While it could more explicit, I am not aware of any A64 floating-point=
<br>
&gt; instructions that can operate without floating-point registers.<br>
&gt;<br>
&gt; Also, I spoke with the ARM gcc devs - the gcc documentation is<br>
&gt; intended to be improved to also state that &quot;-mgeneral-regs-only i=
s<br>
&gt; equivalent to +nofp being specified&quot;.<br>
&gt;<br>
<br>
<br>
Sounds like it is OK then.<br>
</blockquote></div>

--047d7b8737aefb7e8e0517a0fe17--

