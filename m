Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ys6i8-0000hD-39
	for mharc-grub-devel@gnu.org; Tue, 12 May 2015 05:42:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42975)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ys6i5-0000fr-Dr
	for grub-devel@gnu.org; Tue, 12 May 2015 05:42:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ys6i4-0006Sb-CZ
	for grub-devel@gnu.org; Tue, 12 May 2015 05:42:45 -0400
Received: from mail-wi0-x22c.google.com ([2a00:1450:400c:c05::22c]:33641)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ys6i4-0006SH-6J
	for grub-devel@gnu.org; Tue, 12 May 2015 05:42:44 -0400
Received: by wief7 with SMTP id f7so107324894wie.0
	for <grub-devel@gnu.org>; Tue, 12 May 2015 02:42:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=eOYe60PUMjeQNSUT28/NzXl5ydI1OPm/m2Ky1t02LLg=;
	b=xT4BoIHDmaZ9G9plcXgwM2pucxjbEShfCR1BE2APfKMxMPuA78CRZOfjh/7td1t43M
	X7UySqWw9slCgEbkrdRx0HhGFs18cgM6v62orugA5/VhKJlr2uTtX0U//3/mHLvVjw+D
	Jr9rCd9lWFFioBMh81vUrUEFcLDLMd6oaW98kC8qSFgnsKwAfxyPlewbXLzr7s5+6yFX
	eqCPf+KKP0y7cZP/yds5BLyZYD9MHOWftStoB0x4dsOpbrUMkvqau6cZSBl97NBUeyKd
	k/TPtAGx7fJOC2pHDiS1i+Vnp4G8ceHFPanliomAFa5UV8yFhNxJ7SX9cAM7QidIt1yd
	6JKg==
MIME-Version: 1.0
X-Received: by 10.180.91.77 with SMTP id cc13mr3596789wib.88.1431423762816;
	Tue, 12 May 2015 02:42:42 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Tue, 12 May 2015 02:42:42 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Tue, 12 May 2015 02:42:42 -0700 (PDT)
In-Reply-To: <20150512090957.GA26489@aepfle.de>
References: <20150511110143.GA3595@aepfle.de>
	<CAEaD8JNe4eoeOYDRNE6p4t=JWrf6_f0EN117GJKtRnxdQg3yew@mail.gmail.com>
	<20150511115148.GA18883@aepfle.de>
	<20150511150339.3f303f6a@opensuse.site>
	<20150511121554.GA3180@aepfle.de>
	<20150511195314.0b9ae949@opensuse.site>
	<20150511170809.GA28276@aepfle.de>
	<CAEaD8JPB+S39RduXVv-bRhbDOnkhrx-h5cdJDDUL7ApMp9Tumw@mail.gmail.com>
	<20150512080612.GB9239@aepfle.de>
	<CAEaD8JOwy89mBEdXeOYcF0vo4ZJW-zezk9wWbddTwOtt7rgCXQ@mail.gmail.com>
	<20150512090957.GA26489@aepfle.de>
Date: Tue, 12 May 2015 11:42:42 +0200
Message-ID: <CAEaD8JP-ECgkpBgmQcD5xW2SY2grAAU9xXusqv4TEbWGZ0Oxtg@mail.gmail.com>
Subject: Re: [PATCH] Parse commandline in grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d043be0aae7e3fc0515df50cc
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22c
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
X-List-Received-Date: Tue, 12 May 2015 09:42:46 -0000

--f46d043be0aae7e3fc0515df50cc
Content-Type: text/plain; charset=UTF-8

On May 12, 2015 11:10 AM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Tue, May 12, Vladimir 'phcoder' Serbinenko wrote:
>
> >
> > On May 12, 2015 10:06 AM, "Olaf Hering" <olaf@aepfle.de> wrote:
> > >
> > > On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
> > >
> > > > On May 11, 2015 7:08 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
> > > > > And regarding $debug itself, with my change its set very early
before
> > > > > any script runs. Perhaps that is useful to debug early issues.
> > > > >
> > > > Even if it is, it shouldn't be a side effect of bad design
> > >
> > > This does not answer the question when debug=X is supposed to be
> > > activated.
> > >
> > Which is a different problem
>
> Not at all. Should the parser which iterates over the cmd_line string
> set debug= once it finds it?
No
> Should there be another helper who sets it?
No
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--f46d043be0aae7e3fc0515df50cc
Content-Type: text/html; charset=UTF-8

<p dir="ltr"><br>
On May 12, 2015 11:10 AM, &quot;Olaf Hering&quot; &lt;<a href="mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Tue, May 12, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt;<br>
&gt; &gt;<br>
&gt; &gt; On May 12, 2015 10:06 AM, &quot;Olaf Hering&quot; &lt;<a href="mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; On Mon, May 11, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; On May 11, 2015 7:08 PM, &quot;Olaf Hering&quot; &lt;<a href="mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt; &gt; &gt; &gt; &gt; And regarding $debug itself, with my change its set very early before<br>
&gt; &gt; &gt; &gt; &gt; any script runs. Perhaps that is useful to debug early issues.<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; Even if it is, it shouldn&#39;t be a side effect of bad design<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; This does not answer the question when debug=X is supposed to be<br>
&gt; &gt; &gt; activated.<br>
&gt; &gt; &gt;<br>
&gt; &gt; Which is a different problem<br>
&gt;<br>
&gt; Not at all. Should the parser which iterates over the cmd_line string<br>
&gt; set debug= once it finds it? <br>
No<br>
&gt; Should there be another helper who sets it?<br>
No<br>
&gt;<br>
&gt; Olaf<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--f46d043be0aae7e3fc0515df50cc--

