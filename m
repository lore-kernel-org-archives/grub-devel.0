Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrslT-0002VE-Hh
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 14:49:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39803)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrslQ-0002Sx-Rp
	for grub-devel@gnu.org; Mon, 11 May 2015 14:49:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrslN-0003DR-46
	for grub-devel@gnu.org; Mon, 11 May 2015 14:49:16 -0400
Received: from mail-wg0-x234.google.com ([2a00:1450:400c:c00::234]:34641)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrslM-0003D8-Qx
	for grub-devel@gnu.org; Mon, 11 May 2015 14:49:13 -0400
Received: by wgic8 with SMTP id c8so111341042wgi.1
	for <grub-devel@gnu.org>; Mon, 11 May 2015 11:49:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=/9DwbDYNSA42XTWKU7r6K7BVrtAvELxCa6H8mJFvOvU=;
	b=HOdI3gun/ri/4H2ZbnfihYzMMBKfz0t0Z9IfN+JnZ0AnBxvlxIUsWC4JtIn284pMTy
	O9utkt3zrsu0TnknXXierJonycLmUPY+u6jWjaMxI7HHgQQBFl+ViigMeWOl75QHzq6I
	rgGvm+nzs/GzHSrYSNxSO1Rjbg+MQSssKQ38QxPKZ9mIgUHzvHqDoP1MedxLWKOIaveq
	q+m/yYydxY7jWrJftjpTMgxx6Oh3j3EuIBEMWKU05c+p0aU+oLs6BLWokWYLw3WWU/mi
	8RQNdNKdb6SBmApEss0E7ck16MhPYuuOIuzeFPJbFDeZFXKiMk8OZUbRXdItj1gvRDW/
	+EkA==
MIME-Version: 1.0
X-Received: by 10.180.81.104 with SMTP id z8mr22857896wix.5.1431370152016;
	Mon, 11 May 2015 11:49:12 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 11:49:11 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 11:49:11 -0700 (PDT)
In-Reply-To: <20150511214550.559c9141@opensuse.site>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
	<20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
	<20150511104130.GA29233@aepfle.de>
	<CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
	<20150511110143.GA3595@aepfle.de>
	<CAEaD8JNe4eoeOYDRNE6p4t=JWrf6_f0EN117GJKtRnxdQg3yew@mail.gmail.com>
	<20150511115148.GA18883@aepfle.de>
	<20150511150339.3f303f6a@opensuse.site>
	<CAEaD8JMa+HvxgNkauHsCFe5-8shZOf+reXPd1C5sOcpeOJpszw@mail.gmail.com>
	<20150511195240.53084942@opensuse.site>
	<CAEaD8JOJw7sGD2SHdnnsWR8FFExesfg-892ZjxwPPqVMNCqMfg@mail.gmail.com>
	<20150511214550.559c9141@opensuse.site>
Date: Mon, 11 May 2015 20:49:11 +0200
Message-ID: <CAEaD8JNxSBhwOQ5BsThvV+Hordb2kkj519Yb0yJ2ZRdtUE=vdA@mail.gmail.com>
Subject: Re: [PATCH] Parse commandline in grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d04426b647400170515d2d59e
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::234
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
X-List-Received-Date: Mon, 11 May 2015 18:49:18 -0000

--f46d04426b647400170515d2d59e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On May 11, 2015 8:46 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote:
>
> =D0=92 Mon, 11 May 2015 19:14:14 +0200
> "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:
>
> > On May 11, 2015 6:52 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote=
:
> > >
> > > =D0=92 Mon, 11 May 2015 14:55:34 +0200
> > > "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> =D0=BF=D0=B8=D1=
=88=D0=B5=D1=82:
> > >
> > > > On May 11, 2015 2:04 PM, "Andrei Borzenkov" <arvidjaar@gmail.com>
wrote:
> > > > >
> > > > > =D0=92 Mon, 11 May 2015 13:51:48 +0200
> > > > > Olaf Hering <olaf@aepfle.de> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > > > >
> > > > > > On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
> > > > > >
> > > > > > >
> > > > > > > On May 11, 2015 1:23 PM, "Olaf Hering" <olaf@aepfle.de> wrote=
:
> > > > > > > >
> > > > > > > > On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
> > > > > > > >
> > > > > > > > > Do you really own all those installs to be able to speak
on
> > > > behalf of all
> > > > > > > of
> > > > > > > > > them?
> > > > > > > >
> > > > > > > > Since there is zero upstream support for anything regarding
> > grub xen
> > > > > > > > distros are forced to provide their own grub-xen binary for
> > dom0.
> > > > This
> > > > > > > > includes at least some script to do something useful within
the
> > very
> > > > > > > > first grub-xen. So in this sense its up to whoever creates
such
> > dom0
> > > > > > > > binary to handle variables as needed, and document the
> > implemented
> > > > > > > > features.
> > > > > > > >
> > > > > > > And your point is?
> > > > > >
> > > > > > That this patch gets in as is?
> > > > > >
> > > > > > How do you envison a way to select a boot device, or set
debug=3Dall
> > or
> > > > > > whatever a script may interpret?
> > > > >
> > > > > Either by allowing ${grub.arg.XXX} (not sure if current grammar
> > accepts
> > > > > it) or by adding getarg command, something like
> > > > >
> > > > I prefer the former. But probably fwarg. Would be a better prefix.
This
> > way
> > > > one can do:
> > > > extra=3D"grub.root=3Dxvda1"
> > > > And then get it as fwarg.grub.root whereas root for Linux would be
> > > > fwarg.root and thus avoiding any conflict
> > >
> > > Using it as variable name means change to parser with possible side
> > > effects; also it means it will go into core for every platform, even
if
> > > platform itself does not support such variable passing, increasing it=
s
> > > size.
> > We can link it in only for the affected platforms and call from
> > grub-machine-init. Also we don't need the full parser
>
> Having different syntax for different platforms is really no-go.
>
Agreed. I was just referring to the fact that the common syntax can be
simple one and that we can put those functions in separate file and link
only in select platforms
> > >Having it as external command does not require any core changes,
> > > will be used only when needed and could be modeled after getopt e.g.
> > > allowing loop over arguments.
> > >
> > > > > getarg --name debug --set debug
> > > > >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--f46d04426b647400170515d2d59e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On May 11, 2015 8:46 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"mailto=
:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; =D0=92 Mon, 11 May 2015 19:14:14 +0200<br>
&gt; &quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a href=3D"mailt=
o:phcoder@gmail.com">phcoder@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:<br>
&gt;<br>
&gt; &gt; On May 11, 2015 6:52 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=
=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; =D0=92 Mon, 11 May 2015 14:55:34 +0200<br>
&gt; &gt; &gt; &quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a hre=
f=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=
=D0=B5=D1=82:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; On May 11, 2015 2:04 PM, &quot;Andrei Borzenkov&quot; &=
lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote=
:<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; =D0=92 Mon, 11 May 2015 13:51:48 +0200<br>
&gt; &gt; &gt; &gt; &gt; Olaf Hering &lt;<a href=3D"mailto:olaf@aepfle.de">=
olaf@aepfle.de</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; On Mon, May 11, Vladimir &#39;phcoder&#39; Se=
rbinenko wrote:<br>
&gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; On May 11, 2015 1:23 PM, &quot;Olaf Heri=
ng&quot; &lt;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote=
:<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; On Mon, May 11, Vladimir &#39;phcod=
er&#39; Serbinenko wrote:<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; Do you really own all those in=
stalls to be able to speak on<br>
&gt; &gt; &gt; &gt; behalf of all<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; of<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; them?<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; Since there is zero upstream suppor=
t for anything regarding<br>
&gt; &gt; grub xen<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; distros are forced to provide their=
 own grub-xen binary for<br>
&gt; &gt; dom0.<br>
&gt; &gt; &gt; &gt; This<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; includes at least some script to do=
 something useful within the<br>
&gt; &gt; very<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; first grub-xen. So in this sense it=
s up to whoever creates such<br>
&gt; &gt; dom0<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; binary to handle variables as neede=
d, and document the<br>
&gt; &gt; implemented<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; features.<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; &gt; And your point is?<br>
&gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; That this patch gets in as is?<br>
&gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; How do you envison a way to select a boot dev=
ice, or set debug=3Dall<br>
&gt; &gt; or<br>
&gt; &gt; &gt; &gt; &gt; &gt; whatever a script may interpret?<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; Either by allowing ${grub.arg.XXX} (not sure if cu=
rrent grammar<br>
&gt; &gt; accepts<br>
&gt; &gt; &gt; &gt; &gt; it) or by adding getarg command, something like<br=
>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; I prefer the former. But probably fwarg. Would be a bet=
ter prefix. This<br>
&gt; &gt; way<br>
&gt; &gt; &gt; &gt; one can do:<br>
&gt; &gt; &gt; &gt; extra=3D&quot;grub.root=3Dxvda1&quot;<br>
&gt; &gt; &gt; &gt; And then get it as fwarg.grub.root whereas root for Lin=
ux would be<br>
&gt; &gt; &gt; &gt; fwarg.root and thus avoiding any conflict<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Using it as variable name means change to parser with possib=
le side<br>
&gt; &gt; &gt; effects; also it means it will go into core for every platfo=
rm, even if<br>
&gt; &gt; &gt; platform itself does not support such variable passing, incr=
easing its<br>
&gt; &gt; &gt; size.<br>
&gt; &gt; We can link it in only for the affected platforms and call from<b=
r>
&gt; &gt; grub-machine-init. Also we don&#39;t need the full parser<br>
&gt;<br>
&gt; Having different syntax for different platforms is really no-go.<br>
&gt;<br>
Agreed. I was just referring to the fact that the common syntax can be simp=
le one and that we can put those functions in separate file and link only i=
n select platforms<br>
&gt; &gt; &gt;Having it as external command does not require any core chang=
es,<br>
&gt; &gt; &gt; will be used only when needed and could be modeled after get=
opt e.g.<br>
&gt; &gt; &gt; allowing loop over arguments.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; getarg --name debug --set debug<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--f46d04426b647400170515d2d59e--

