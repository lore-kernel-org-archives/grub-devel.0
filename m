Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1adfT9-0001cy-5Y
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2016 09:52:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43670)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1adfT6-0001cV-Uh
	for grub-devel@gnu.org; Wed, 09 Mar 2016 09:52:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1adfT2-0008Je-KQ
	for grub-devel@gnu.org; Wed, 09 Mar 2016 09:52:08 -0500
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:38767)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1adfT2-0008JU-9o
	for grub-devel@gnu.org; Wed, 09 Mar 2016 09:52:04 -0500
Received: by mail-wm0-x22f.google.com with SMTP id l68so74401249wml.1
	for <grub-devel@gnu.org>; Wed, 09 Mar 2016 06:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=6hreA4Z7gf0Xg8Uq3VT6Eh0gSCJCQkbK103ZQPC0/24=;
	b=LKBNg6pUIofD1DMwAMF3udHb65qoGkcCuwQQlN5Aszog85AdeecUq7u1q1ghB+K+Y0
	Vf+MN4vZvJpIaGVXVwhTdN7JN67WvtavrafVnZkMVE5QCG3Tl830WkTkx/qgYBZF3h/e
	8e7pbIAaTeP2PuChnqAVz3Q3kY5CNGS4YuxVLbBkZ68tjvPfZ2sVWVplhv/8Wc0Xyd2/
	hAdZZZfCKviuxs4sx3HvwgNfDA+/3jlXIHBWUDKHGuf/eIZEzKz4/gtkrdnKAPMXm2GU
	c53R6szTtrOpb5Bs3lUFEAeBnhgaMXttCoCj1GbQZE+0sXB4FoLn6mBjV+c7KrXHzg/J
	oL7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=6hreA4Z7gf0Xg8Uq3VT6Eh0gSCJCQkbK103ZQPC0/24=;
	b=kCx0kBj/gWuBrrSdV4LWmlSv+RHmlo0vKOEmXnFoly5uLKby5HjH6kdWBc7FBnbBKM
	cjRVHcNrTcNf/7SPQIyyx/v1A6Vf3omxufdfBcyvpNa2bnyDTSHoOtY50opQ/mc0hXf3
	l6k1RwWsXmWi3Duev03ecWU4gxCF3NxJOnpHLb8/x925pnv2pHcTOFdhlZzj8OF7lQ6j
	4NYfBD8pSaCY54xoPou55yG8mEpi09l7J6VmnbCtzOh33zllMWJ1T38tcx+rhQIWZc6b
	B8mteU+I32eXPWZH1zSUQcpMkjHHUWIH8y8g0gKq6Me09jmZiVcEb4Vo+Bjnw1J217oC
	ABlg==
X-Gm-Message-State: AD7BkJIVgkMSn0FcYtKkih43Th+h9ZpBKyLfQgIHcqjPfkdgqKAmNP+nYGv49Vxy0plBRuKdfMZVQg6RenSogw==
X-Received: by 10.28.46.82 with SMTP id u79mr27609730wmu.67.1457535111807;
	Wed, 09 Mar 2016 06:51:51 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160302222449.GA19681@router-fw-old.local.net-space.pl>
	<20160309104940.GL3500@olila.local.net-space.pl>
	<20160309144557.GA19753@char.us.oracle.com>
In-Reply-To: <20160309144557.GA19753@char.us.oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 09 Mar 2016 14:51:42 +0000
Message-ID: <CAEaD8JMSmz9g30dNa-_n1b3L5SrWw61QLxvg1MJPeibT=njQuw@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114240609646af052d9ed603
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22f
Cc: Andrey Borzenkov <arvidjaar@gmail.com>, Colin Watson <cjwatson@debian.org>,
	Daniel Kiper <dkiper@net-space.pl>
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
X-List-Received-Date: Wed, 09 Mar 2016 14:52:10 -0000

--001a114240609646af052d9ed603
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I will go through most of my mails tomorrow. I'm inclined to include
multiboot2 extensions but had few comments about patch style

Le mer. 9 mars 2016 15:46, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com> a
=C3=A9crit :

> On Wed, Mar 09, 2016 at 11:49:40AM +0100, Daniel Kiper wrote:
> > On Wed, Mar 02, 2016 at 11:24:49PM +0100, Daniel Kiper wrote:
> > > Hey,
> > >
> > > On Wed, Mar 02, 2016 at 03:01:03PM +0000, Vladimir 'phcoder'
> Serbinenko wrote:
> > > > Hello, all. I went through the list of bugs and created a shortlist
> of bugs
> > > > that need to be looked at for 2.02. I have marked them with
> plan_release_id
> > > > set to 2.02.
> > > > Statistics: [1]
> > > > Search (with loads of false positives unfortunately): [2]
> > > > Not every bug there is a release blocker, for some of them it just
> would be
> > > > nice to know status before releasing. Some of them are probably
> already
> > > > fixed.
> > > >
> > > > Additionally I created a category "Hardware specific" [3]. Bugs
> there are
> > > > not release blockers but fixing them could benefit the release.
> > > >
> > > > I would also appreciate if distros would tell which patches they
> would
> > > > carry if 2.02 was released as it is now. If some patches are in mor=
e
> than 1
> > > > distro we probably need to look into including them.
> > > >
> > > > Please bring up any tasks that needs to be done in your opinion for
> 2.02
> > > > and not mentioned as separate thread with [2.02] in subject line.
> > >
> > > Is it possible to get "multiboot2: Add two extensions"
> > > (https://lists.gnu.org/archive/html/grub-devel/2016-03/msg00053.html)
> > > patch series into 2.02 train?
> >
> > Is there anybody out there?
>
> In case somebody wants a link to the consumer of this, see please
> https://github.com/xenserver/xen-4.6.pg (see master directory - and
> there are the multiboot patches).
>
> Thought I believe Daniel also has a link to the actual posting of the
> patches
> on xen-devel somewhere?
>
>

--001a114240609646af052d9ed603
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">I will go through most of my mails tomorrow. I&#39;m incline=
d to include multiboot2 extensions but had few comments about patch style</=
p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le mer. 9 mars 2016 15:46, =
Konrad Rzeszutek Wilk &lt;<a href=3D"mailto:konrad.wilk@oracle.com">konrad.=
wilk@oracle.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">On Wed, Mar 09, 2016 at 11:49:40AM +0100, Daniel Kiper wrote:<br>
&gt; On Wed, Mar 02, 2016 at 11:24:49PM +0100, Daniel Kiper wrote:<br>
&gt; &gt; Hey,<br>
&gt; &gt;<br>
&gt; &gt; On Wed, Mar 02, 2016 at 03:01:03PM +0000, Vladimir &#39;phcoder&#=
39; Serbinenko wrote:<br>
&gt; &gt; &gt; Hello, all. I went through the list of bugs and created a sh=
ortlist of bugs<br>
&gt; &gt; &gt; that need to be looked at for 2.02. I have marked them with =
plan_release_id<br>
&gt; &gt; &gt; set to 2.02.<br>
&gt; &gt; &gt; Statistics: [1]<br>
&gt; &gt; &gt; Search (with loads of false positives unfortunately): [2]<br=
>
&gt; &gt; &gt; Not every bug there is a release blocker, for some of them i=
t just would be<br>
&gt; &gt; &gt; nice to know status before releasing. Some of them are proba=
bly already<br>
&gt; &gt; &gt; fixed.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Additionally I created a category &quot;Hardware specific&qu=
ot; [3]. Bugs there are<br>
&gt; &gt; &gt; not release blockers but fixing them could benefit the relea=
se.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; I would also appreciate if distros would tell which patches =
they would<br>
&gt; &gt; &gt; carry if 2.02 was released as it is now. If some patches are=
 in more than 1<br>
&gt; &gt; &gt; distro we probably need to look into including them.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Please bring up any tasks that needs to be done in your opin=
ion for 2.02<br>
&gt; &gt; &gt; and not mentioned as separate thread with [2.02] in subject =
line.<br>
&gt; &gt;<br>
&gt; &gt; Is it possible to get &quot;multiboot2: Add two extensions&quot;<=
br>
&gt; &gt; (<a href=3D"https://lists.gnu.org/archive/html/grub-devel/2016-03=
/msg00053.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/=
archive/html/grub-devel/2016-03/msg00053.html</a>)<br>
&gt; &gt; patch series into 2.02 train?<br>
&gt;<br>
&gt; Is there anybody out there?<br>
<br>
In case somebody wants a link to the consumer of this, see please<br>
<a href=3D"https://github.com/xenserver/xen-4.6.pg" rel=3D"noreferrer" targ=
et=3D"_blank">https://github.com/xenserver/xen-4.6.pg</a> (see master direc=
tory - and<br>
there are the multiboot patches).<br>
<br>
Thought I believe Daniel also has a link to the actual posting of the patch=
es<br>
on xen-devel somewhere?<br>
<br>
</blockquote></div>

--001a114240609646af052d9ed603--

