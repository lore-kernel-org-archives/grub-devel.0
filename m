Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZIXwq-0006Kz-LW
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2015 04:03:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55899)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZIXwn-0006J7-2f
	for grub-devel@gnu.org; Fri, 24 Jul 2015 04:03:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZIXwl-0000Uf-MD
	for grub-devel@gnu.org; Fri, 24 Jul 2015 04:03:13 -0400
Received: from mail-wi0-x234.google.com ([2a00:1450:400c:c05::234]:36712)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZIXwl-0000US-BY
	for grub-devel@gnu.org; Fri, 24 Jul 2015 04:03:11 -0400
Received: by wicgb10 with SMTP id gb10so17123470wic.1
	for <grub-devel@gnu.org>; Fri, 24 Jul 2015 01:03:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=Rw7rgTJsjqQR4MQ7+jdFuMjTPVCxRBaHTL/ZpCPqelg=;
	b=dIONkLn1XwnjpJC0Dk2Gk0Sk1REmm/4vDWKQOrs5T80E9sOziLgSZ5BISUj30aPPUi
	qRaDobnALLUZE2DqW0EzvRmotSRVMnOr4xCxJG1ll03Zrd9s0m8uEIyag3bwwSN1r7z8
	0rUv+DkXGVU3Lgj36RfcBmOiJPEoh0L1Vi4R4bjuTy+1Na5o8SiNGuMnbbpCk6tCq1ki
	RNQEmgFpjsF6FqUq91Bw+EvooWjkfzjAcDSPeuO/ZcVmHnXGAjslPg3cGULBcHLDMAsT
	BLJrddIGCL3Ve0F5sMA47LG4Y19ys1ds4NC8hPqQCR0/CxLTfye9qU6UJSb2mBlz6/wP
	ND/g==
MIME-Version: 1.0
X-Received: by 10.180.95.35 with SMTP id dh3mr4824544wib.30.1437724990010;
	Fri, 24 Jul 2015 01:03:10 -0700 (PDT)
Received: by 10.27.33.88 with HTTP; Fri, 24 Jul 2015 01:03:09 -0700 (PDT)
Received: by 10.27.33.88 with HTTP; Fri, 24 Jul 2015 01:03:09 -0700 (PDT)
In-Reply-To: <20150724072015.0a5ac66a@opensuse.site>
References: <20150720182245.GC14894@redhat.com>
	<20150724072015.0a5ac66a@opensuse.site>
Date: Fri, 24 Jul 2015 10:03:09 +0200
Message-ID: <CAEaD8JMpQHkpqxx9qRoneFdLXp3KMUg7VdT2qS55domPpHyO=Q@mail.gmail.com>
Subject: Re: GRUB release schedule?
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d04447e1d507aa3051b9a6f96
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::234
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
X-List-Received-Date: Fri, 24 Jul 2015 08:03:14 -0000

--f46d04447e1d507aa3051b9a6f96
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 24 juil. 2015 06:20, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9cr=
it :
>
> =D0=92 Mon, 20 Jul 2015 14:22:45 -0400
> Peter Jones <pjones@redhat.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > Hi everyone,
> > Is there a plan for when upcoming GNU GRUB releases will happen?
> >
> > As far as I can tell, the last official release on
> > ftp://ftp.gnu.org/gnu/grub/ was 2.00 on 28-Jun-2012, and the last beta
> > on http://alpha.gnu.org/pub/gnu/grub/ for the next version was
> > 2.02~beta2 on 24-Dec-2013 .  There are (give or take) 471 patches
> > committed since that beta 18 months ago.
> >
> > In the mean time, nearly every Linux distro is shipping a package
> > derived from the 2.02~beta2 release plus some number of patches,
> > some from the upstream repo and some not, and it's cumbersome to rectif=
y
> > which ones aren't upstream vs which ones have been fixed upstream with
> > /nearly/ the same patch, etc., with all the noise of so many patches
> > since the release.
> >
> > I suspect this would be better for a lot of GRUB users if releases
> > happened on a regular schedule, or if, relatively often (say once or
> > twice per year), a release schedule that spans several weeks and
> > organized some kind of alpha->beta->release progression were decided
> > upon and followed.
> >
> > So, can we make a release process that happens according to some regula=
r
> > cadence?  What needs to be done to make regular releases happen?
>
> Apart from having more active contributors? :) Automating build and
> regression tests would definitely help it.
>
Actually there is something more useful: code review system like gerrit.
Does Savannah have one?
> >                                                                 Going
> > for years with the patch volume GRUB sees without doing a release is
> > really not good for anybody.
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--f46d04447e1d507aa3051b9a6f96
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A024 juil. 2015 06:20, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"ma=
ilto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<b=
r>
&gt;<br>
&gt; =D0=92 Mon, 20 Jul 2015 14:22:45 -0400<br>
&gt; Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com">pjones@redhat.com=
</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;<br>
&gt; &gt; Hi everyone,<br>
&gt; &gt; Is there a plan for when upcoming GNU GRUB releases will happen?<=
br>
&gt; &gt;<br>
&gt; &gt; As far as I can tell, the last official release on<br>
&gt; &gt; <a href=3D"ftp://ftp.gnu.org/gnu/grub/">ftp://ftp.gnu.org/gnu/gru=
b/</a> was 2.00 on 28-Jun-2012, and the last beta<br>
&gt; &gt; on <a href=3D"http://alpha.gnu.org/pub/gnu/grub/">http://alpha.gn=
u.org/pub/gnu/grub/</a> for the next version was<br>
&gt; &gt; 2.02~beta2 on 24-Dec-2013 .=C2=A0 There are (give or take) 471 pa=
tches<br>
&gt; &gt; committed since that beta 18 months ago.<br>
&gt; &gt;<br>
&gt; &gt; In the mean time, nearly every Linux distro is shipping a package=
<br>
&gt; &gt; derived from the 2.02~beta2 release plus some number of patches,<=
br>
&gt; &gt; some from the upstream repo and some not, and it&#39;s cumbersome=
 to rectify<br>
&gt; &gt; which ones aren&#39;t upstream vs which ones have been fixed upst=
ream with<br>
&gt; &gt; /nearly/ the same patch, etc., with all the noise of so many patc=
hes<br>
&gt; &gt; since the release.<br>
&gt; &gt;<br>
&gt; &gt; I suspect this would be better for a lot of GRUB users if release=
s<br>
&gt; &gt; happened on a regular schedule, or if, relatively often (say once=
 or<br>
&gt; &gt; twice per year), a release schedule that spans several weeks and<=
br>
&gt; &gt; organized some kind of alpha-&gt;beta-&gt;release progression wer=
e decided<br>
&gt; &gt; upon and followed.<br>
&gt; &gt;<br>
&gt; &gt; So, can we make a release process that happens according to some =
regular<br>
&gt; &gt; cadence?=C2=A0 What needs to be done to make regular releases hap=
pen?<br>
&gt;<br>
&gt; Apart from having more active contributors? :) Automating build and<br=
>
&gt; regression tests would definitely help it.<br>
&gt;<br>
Actually there is something more useful: code review system like gerrit. Do=
es Savannah have one?<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0Going<br>
&gt; &gt; for years with the patch volume GRUB sees without doing a release=
 is<br>
&gt; &gt; really not good for anybody.<br>
&gt; &gt;<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--f46d04447e1d507aa3051b9a6f96--

