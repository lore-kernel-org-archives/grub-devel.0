Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Y5fZH-0006bD-W8
	for mharc-grub-devel@gnu.org; Mon, 29 Dec 2014 14:01:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58454)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1Y5fZF-0006aW-OI
	for grub-devel@gnu.org; Mon, 29 Dec 2014 14:01:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1Y5fZB-0004B1-6C
	for grub-devel@gnu.org; Mon, 29 Dec 2014 14:01:25 -0500
Received: from mail-ig0-x22e.google.com ([2607:f8b0:4001:c05::22e]:43037)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1Y5fZA-0004Ar-VG
	for grub-devel@gnu.org; Mon, 29 Dec 2014 14:01:21 -0500
Received: by mail-ig0-f174.google.com with SMTP id hn15so11625138igb.1
	for <grub-devel@gnu.org>; Mon, 29 Dec 2014 11:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=cQywe9fNR3D9AkAOWCN2MqVHKhpPvRrYXo4puCWlRqs=;
	b=iS9jndTXAuATJrn/NTLjX/BIzV2kJxX/eDkJv1uf8O5/7Z5DvrAf9FhAUAEnxwb9KY
	uiOq7Fl6B4T3O/lLsnhA50sHFM95SmzAo8dj5QOANzW1o8myLVP9amkbsR4Gi7FDmONN
	iK5w6wPrBnfyR2oGPws4W2wonag22z3a/n0eNcYaw2Zl/SmHGS49Ylhnc4girWWtKYcC
	DLMRgCrPmT53nHDj/jDA94Gliom5AhkG9NRD66RghwJ16gGPSu1tmRd4bMuLVsizoEmw
	mXC2lKmleJ5nXetsWV4ko9GxbN4uZlNT29gGB0Jp6P76lZRSG24PslB/1nSptS2Ol6bL
	uWAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=cQywe9fNR3D9AkAOWCN2MqVHKhpPvRrYXo4puCWlRqs=;
	b=W9DrqDMzAYf5i5mw8hTnjPilErSPMLT+gGsawiaKgMoErlBHDoqaI0XngAzsq20ilp
	+M8jwlDjuO9aX2Lns+6C7aKXthF0f/lexrJSo6fdH1I/19/5WSoHPShU6Kuxk6I25Lgo
	VN0YCRT9LkbAhoiC3xo6pKN47PaR3UfWQhoHgHUGzVOk8IdQ76AmzeDm/mjZKozN4Hyc
	NOXPoSA6O1B0TipBoRqFsHSIL0RUQSk3zjevoplMJPeOpartF6bpNTRoT85yqYMM8K+i
	GmAnJGrVUuWPNjIinAwXAYavAwp/qGKa2Wr9UHu26WgXsmgI59a+HXM9ICDaBTQtHDAt
	KCAg==
X-Gm-Message-State: ALoCoQny9mZkAedaacSHwXF8Ltqps6Bs6qi1AkGf6VQj0K+BEUlHo760tvN48qZ5QejyzlAxcbpI
MIME-Version: 1.0
X-Received: by 10.42.26.147 with SMTP id f19mr42761386icc.84.1419879680263;
	Mon, 29 Dec 2014 11:01:20 -0800 (PST)
Received: by 10.64.63.100 with HTTP; Mon, 29 Dec 2014 11:01:20 -0800 (PST)
In-Reply-To: <CAAXZBWJTjoh7iQD-7AgNAxSMxLbzeMhposW9A5Dup2nZKy1nQw@mail.gmail.com>
References: <CAAXZBWL+MekO+4VoFHiDDseKGxefpwdPd=Wdyn=Ath6peNbBsg@mail.gmail.com>
	<CADtfRCWfOPbuFv69Dmj=G86Tauaa3z6CwhO+J3oLm8HpyXuVkg@mail.gmail.com>
	<CAAXZBWJTjoh7iQD-7AgNAxSMxLbzeMhposW9A5Dup2nZKy1nQw@mail.gmail.com>
Date: Mon, 29 Dec 2014 11:01:20 -0800
Message-ID: <CADtfRCU2R7aG7zs3iH6g=znDEHKK860XN_E6tVRH-_0JBw-_wg@mail.gmail.com>
Subject: Re: Deterministic grub-mkimage
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf303f64f6f76ef1050b5f7f54
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c05::22e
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
X-List-Received-Date: Mon, 29 Dec 2014 19:01:27 -0000

--20cf303f64f6f76ef1050b5f7f54
Content-Type: text/plain; charset=UTF-8

On Mon, Dec 29, 2014 at 3:08 AM, Andrew Clausen <andrew.p.clausen@gmail.com>
wrote:

> Hi Jonathan,
>
> On 29 December 2014 at 06:29, Jonathan McCune <jonmccune@google.com>
> wrote:
> >> One solution would be to:
> >>  * build deterministically by default by using a constant timestamp, and
> >
> > I think doing this by default would be a poor choice, as most of the time
> > during development it is very useful to easily identify which version /
> > build / experiment / etc is in use.
>
> I agree that during development, timestamps might be useful.  Although
> I've never found them particularly helpful myself -- they aren't as
> easy as, say, having a text file sitting in the same directory saying
> which git commit it is.  In fact, including the git commit somewhere
> in the binary would be both more helpful and deterministic.  (I am
> happy to supply a patch for this.)  Have you ever used time stamps?
>
> >>  * add a --with-timestamps option (disabled by default), which would
> >> enable honest timestamps.
> >>
> >> What do you think?  Are you accepting patches?
> >
> > The availability of a flag to explicitly set a specific timestamp for the
> > purpose of reproducing a build, seems sane to me. I don't think I would
> > enable it by default.
>
> Sorry to be stubborn on this point, but I think it's quite important.
> If most people are using deterministic builds, then it becomes much
> easier for people to audit against each other's computers.  At the
> moment, when I do audits with Grub, I have to ask my
> colleagues/friends to zero out the timestamp.  It makes the
> conversation longer, which makes me feel reluctant to inconvenience
> them.  So I end up doing a less thorough audit.  This kind of audit
> scenario arises frequently (or at least, it ought to) in work with
> NGOs, journalists, law firms, etc.
>
> Bottom line: I think there is an important social benefit to dropping
> timestamps by default.  I'm not convinced timestamps are used much by
> developers, and there are better alternatives such as git-commits.
>

No objection from me, though I'm not a maintainer.

-Jon

--20cf303f64f6f76ef1050b5f7f54
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On M=
on, Dec 29, 2014 at 3:08 AM, Andrew Clausen <span dir=3D"ltr">&lt;<a href=
=3D"mailto:andrew.p.clausen@gmail.com" target=3D"_blank">andrew.p.clausen@g=
mail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi Jonat=
han,<br>
<span class=3D""><br>
On 29 December 2014 at 06:29, Jonathan McCune &lt;<a href=3D"mailto:jonmccu=
ne@google.com">jonmccune@google.com</a>&gt; wrote:<br>
&gt;&gt; One solution would be to:<br>
&gt;&gt;=C2=A0 * build deterministically by default by using a constant tim=
estamp, and<br>
&gt;<br>
&gt; I think doing this by default would be a poor choice, as most of the t=
ime<br>
&gt; during development it is very useful to easily identify which version =
/<br>
&gt; build / experiment / etc is in use.<br>
<br>
</span>I agree that during development, timestamps might be useful.=C2=A0 A=
lthough<br>
I&#39;ve never found them particularly helpful myself -- they aren&#39;t as=
<br>
easy as, say, having a text file sitting in the same directory saying<br>
which git commit it is.=C2=A0 In fact, including the git commit somewhere<b=
r>
in the binary would be both more helpful and deterministic.=C2=A0 (I am<br>
happy to supply a patch for this.)=C2=A0 Have you ever used time stamps?<br=
>
<span class=3D""><br>
&gt;&gt;=C2=A0 * add a --with-timestamps option (disabled by default), whic=
h would<br>
&gt;&gt; enable honest timestamps.<br>
&gt;&gt;<br>
&gt;&gt; What do you think?=C2=A0 Are you accepting patches?<br>
&gt;<br>
&gt; The availability of a flag to explicitly set a specific timestamp for =
the<br>
&gt; purpose of reproducing a build, seems sane to me. I don&#39;t think I =
would<br>
&gt; enable it by default.<br>
<br>
</span>Sorry to be stubborn on this point, but I think it&#39;s quite impor=
tant.<br>
If most people are using deterministic builds, then it becomes much<br>
easier for people to audit against each other&#39;s computers.=C2=A0 At the=
<br>
moment, when I do audits with Grub, I have to ask my<br>
colleagues/friends to zero out the timestamp.=C2=A0 It makes the<br>
conversation longer, which makes me feel reluctant to inconvenience<br>
them.=C2=A0 So I end up doing a less thorough audit.=C2=A0 This kind of aud=
it<br>
scenario arises frequently (or at least, it ought to) in work with<br>
NGOs, journalists, law firms, etc.<br>
<br>
Bottom line: I think there is an important social benefit to dropping<br>
timestamps by default.=C2=A0 I&#39;m not convinced timestamps are used much=
 by<br>
developers, and there are better alternatives such as git-commits.<br></blo=
ckquote><div><br></div><div>No objection from me, though I&#39;m not a main=
tainer.</div><div><br></div><div>-Jon</div><div><br></div></div></div></div=
>

--20cf303f64f6f76ef1050b5f7f54--

