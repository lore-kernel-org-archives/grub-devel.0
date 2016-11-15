Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c6d5t-0004HT-TP
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2016 07:44:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37087)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1c6d5r-0004G4-H8
	for grub-devel@gnu.org; Tue, 15 Nov 2016 07:44:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1c6d5l-0007tj-PS
	for grub-devel@gnu.org; Tue, 15 Nov 2016 07:44:07 -0500
Received: from mail-qk0-x232.google.com ([2607:f8b0:400d:c09::232]:35185)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ignat@cloudflare.com>)
	id 1c6d5l-0007sD-K0
	for grub-devel@gnu.org; Tue, 15 Nov 2016 07:44:01 -0500
Received: by mail-qk0-x232.google.com with SMTP id n204so133211429qke.2
	for <grub-devel@gnu.org>; Tue, 15 Nov 2016 04:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=G58qjyKL4cZ/GSOp0p6Zeudg2iTmft63t1sS14saI6s=;
	b=Pm+tqcVhSkZ9i2s2ONCJRhUBW64rcgzbLyGMVAOTP4KdMMWMTI7hY9j+oYy2pGJnVZ
	UFNkSV9Ntk/RtSA4D8a5l7RnfJlceHj0kLVIfUyFex0A4yZYgEjAjxXzsJbx95vW+urO
	q4bEbVcFTmjAA6fwgFAW9Hqu5uG0MixKhX8cY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=G58qjyKL4cZ/GSOp0p6Zeudg2iTmft63t1sS14saI6s=;
	b=XJsM6qX8fo3IpfrkQvML21kk5Cfk6i7hysXT8Shk5veF3FQakB5sCo/kh7JL47HIox
	XNUGBGaH7XC6jWJU0hu4XQaXlyVt6WG68NQX441gIcJPssva+I9yYazZtumQMlk2Av/G
	t76sQUZUQg0WaJ/3tCZZChYRR0Rtif5UP+g2df7/DJoutJiBC8fPQd8a4FrAXrNjdTwv
	Qo5omO90zqqwaiUP/dxg8MVx0SXcYELiQbUunM4L1Z8PjT9x4YUsk9Oiy+IZhSfvVQQs
	opF4Ko3BQD+92I9bnAvVsCWx9W6y3zBvRgVAf+eEsi+efHMX/Z8OVIvQPem/3bRgWli2
	LsLA==
X-Gm-Message-State: ABUngvcfINKB4QtyQIrT6wQPdkNlQruBB3KtWkIjft5qx+rGRKa33SQtL0z4OJ6I5RVH4Cs49/URdszetsyHBaRq
X-Received: by 10.233.216.71 with SMTP id u68mr24356391qkf.161.1479213839350; 
	Tue, 15 Nov 2016 04:43:59 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.49.97 with HTTP; Tue, 15 Nov 2016 04:43:58 -0800 (PST)
In-Reply-To: <20161115124259.GC16470@router-fw-old.local.net-space.pl>
References: <CALrw=nG2FmniQUb4hWG6g-O8rz_O5xsnBMYeMbV3RzTzvNooDg@mail.gmail.com>
	<CAA91j0XHd4LAd3u=OYTK8Q=aHY4UBgLbKv75G87zaNMGc7ChQg@mail.gmail.com>
	<C8482B7F-BC89-4927-A6F0-DE059B210638@cloudflare.com>
	<570884B6.2000302@gmail.com>
	<CALrw=nFvZQsjiCZiVZt=RPw8iUtuteexVLXGErayuZ_1HUUgMQ@mail.gmail.com>
	<CALrw=nHq+2kova4Lt+MawyF4+iaVHh4syVVYjkZgvNwweLpZ8Q@mail.gmail.com>
	<46B0C4EA-6158-4F12-A6EE-D2903327C8DB@cloudflare.com>
	<CALrw=nGOyceHTHX_BQd8en6Eb9S76BJ3dRvAZ-6SFZQ4AVy8xw@mail.gmail.com>
	<20161110135022.GC8924@router-fw-old.local.net-space.pl>
	<a85e9b72-408b-d525-8c0f-1e77c0d8d1ac@gmail.com>
	<20161115124259.GC16470@router-fw-old.local.net-space.pl>
From: Ignat Korchagin <ignat@cloudflare.com>
Date: Tue, 15 Nov 2016 12:43:58 +0000
Message-ID: <CALrw=nEZ=DCHbMBRS8gJNR6yekHXAm4Tp4dzZCp2KvhvSARunw@mail.gmail.com>
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c0448707119b20541564fd7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::232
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
X-List-Received-Date: Tue, 15 Nov 2016 12:44:08 -0000

--94eb2c0448707119b20541564fd7
Content-Type: text/plain; charset=UTF-8

A little busy now, but will try to send the patch this week.

On Tue, Nov 15, 2016 at 12:42 PM, Daniel Kiper <dkiper@net-space.pl> wrote:

> On Sun, Nov 13, 2016 at 12:18:05PM +0300, Andrei Borzenkov wrote:
> > 10.11.2016 16:50, Daniel Kiper ??????????:
> > > On Thu, Apr 28, 2016 at 10:32:13PM +0100, Ignat Korchagin wrote:
> > >> Is this going to 2.02? I think it should, because it is a bug.
> > >
> > > Andrei, could you take care of it?
> > >
> >
> > Yes, I will. I'd also appreciate refreshed patch against current tree.
>
> Great! Thanks a lot!
>
> Daniel
>

--94eb2c0448707119b20541564fd7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">A little busy now, but will try to send the patch this wee=
k.</div><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Tue, N=
ov 15, 2016 at 12:42 PM, Daniel Kiper <span dir=3D"ltr">&lt;<a href=3D"mail=
to:dkiper@net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt;</span=
> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex">On Sun, Nov 13, 2016 at 12:18:05=
PM +0300, Andrei Borzenkov wrote:<br>
&gt; 10.11.2016 16:50, Daniel Kiper ??????????:<br>
<span class=3D"">&gt; &gt; On Thu, Apr 28, 2016 at 10:32:13PM +0100, Ignat =
Korchagin wrote:<br>
&gt; &gt;&gt; Is this going to 2.02? I think it should, because it is a bug=
.<br>
&gt; &gt;<br>
&gt; &gt; Andrei, could you take care of it?<br>
&gt; &gt;<br>
&gt;<br>
&gt; Yes, I will. I&#39;d also appreciate refreshed patch against current t=
ree.<br>
<br>
</span>Great! Thanks a lot!<br>
<span class=3D"HOEnZb"><font color=3D"#888888"><br>
Daniel<br>
</font></span></blockquote></div><br></div>

--94eb2c0448707119b20541564fd7--

