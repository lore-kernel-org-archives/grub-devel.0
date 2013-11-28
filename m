Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlvLW-0000rZ-Nw
	for mharc-grub-devel@gnu.org; Thu, 28 Nov 2013 01:45:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43307)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlvLT-0000p5-FZ
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:45:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlvLR-00052v-R1
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:45:03 -0500
Received: from mail-wg0-x235.google.com ([2a00:1450:400c:c00::235]:61617)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlvLR-00052B-GN
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:45:01 -0500
Received: by mail-wg0-f53.google.com with SMTP id k14so5266580wgh.32
	for <grub-devel@gnu.org>; Wed, 27 Nov 2013 22:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=FKZjKogKpNcIElY7sGaXn2hQhKRNnWPNL0bC2N05Fiw=;
	b=tYOB7dFXjzKAde6sklGldzeIwHsgDIlcbZyEMQiejGhCrh4fJPWEy1sntjqBMsSJ1d
	RJFigqh5zrN46uyRdIDS4G+f/Q1wlL8tJVKiVmGi8P2sR3Cz7j+dLeqYpy/cwwjIt119
	YGOE6CpPZhg0H7/VCzoCdVW8GGd3a2g4VaRAlOJ7eDlQ0hLVM9Jv3rvRvrpfFv6ErLFu
	7ySKDcPydQ4FJGCecSg2Cjs5SYLnkv9TRBUdySq+O7ZNB3UUILZajYbzcjff2OYxqqRY
	P3fhpJUaFna8f/UyQPnQQ5RbjWxqb/sQihNGliwvVbyz9e6hwchF47scBkkNw4dY8hIC
	V/sg==
MIME-Version: 1.0
X-Received: by 10.194.237.99 with SMTP id vb3mr35615613wjc.28.1385621100631;
	Wed, 27 Nov 2013 22:45:00 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Wed, 27 Nov 2013 22:45:00 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Wed, 27 Nov 2013 22:45:00 -0800 (PST)
In-Reply-To: <20131125222642.0f84c87b@opensuse.site>
References: <527FBC01.5010509@gmail.com> <5284CE0A.6090703@peda.net>
	<20131125222642.0f84c87b@opensuse.site>
Date: Thu, 28 Nov 2013 07:45:00 +0100
Message-ID: <CAEaD8JO4cNnvkA4J3Cvj2Wxn_rzXaK=LNZEjn+TQhw8ONg4iBw@mail.gmail.com>
Subject: Re: GIT workflow
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e014942247f1c0604ec370d7a
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::235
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
X-List-Received-Date: Thu, 28 Nov 2013 06:45:05 -0000

--089e014942247f1c0604ec370d7a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I don't like the idea of double work to essentially have 2 commit messages.
But it's possible to remove Changelog file. I'd like to know if any other
major gnu projects made the move.
On Nov 25, 2013 7:27 PM, "Andrey Borzenkov" <arvidjaar@gmail.com> wrote:

> =D0=92 Thu, 14 Nov 2013 15:20:10 +0200
> Mikko Rantalainen <mikko.rantalainen@peda.net> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>
> > Vladimir '=CF=86-coder/phcoder' Serbinenko, 2013-11-10 19:01
> (Europe/Helsinki):
> > > Hello, all. We've switched to git some time ago, now we should have
> some
> > > kind of workflow documents. In particular I think of following points=
:
> > > - Developpers with commit access can create branches as they see fit =
as
> > > long as it's prefixed by their name and they don't do sth nasty like
> > > storing binary or unrelated files.
> > > - When committing bigger work should we merge or squash? I think that
> > > squash should be possible if developper desires. Is there any reason =
to
> > > use merges?
> >
> > Squashed merge is identical to rebase && merge --no-ff except for the
> > detail that squashing loses any meaningful history for the patch series=
.
> > I'd seriously suggest rebase followed by merge --no-ff over squashed
> > merges. The only exception is the case where commits in the original
> > work are not logical patches but instead random snapshots of the
> > directory tree during development of the patch. In that case, squashing
> > the patch series loses no valuable information.
> >
> > The reason to keep patch series: git bisect
> >
>
> Also squash is losing individual contribution.
>
> I think it really depends. For simple patches that are self-contained
> squash is actually better; that is basically what TopGIT does to
> maintain patches. For anything developed over long time history should
> be preserved (a.k.a. merge).
>
> > > - Which commits should we sign? All? Some? Official releases?
> >
> > Depends on what you mean by "sign". If you mean
> >
> >    Signed-off-by: A U Thor <a.u.thor@example.com>
> >
> > that's the "Developer Certificate Of Origin":
> > http://elinux.org/Developer_Certificate_Of_Origin
> >
> > Other projects (e.g Grub) can decide their own policy for such metadata=
.
> > Additional info is available at
> >
> http://stackoverflow.com/questions/1962094/what-is-the-sign-off-feature-i=
n-git-for
> >
> > If you mean digitally signed, the correct method is to use signed tags
> > for all the releases meant for non-developers. See "git help tag" and
> > look for "--sign".
> >
>
> Release tags should better be signed; is there official key to be used
> in this case?
>
> I have additional topic
>
> - format of commit message
>
> Established GIT commit message is single summary line followed by more
> extensive description if necessary. Quite a number of git commands and
> wrappers around git assume that the summary line is present. Currently
> commit message format is near to useless. Half of the first line is
> lost for file name; the second half is partial sentence, often
> meaningless.
>
> Could we break with tradition "commit message" =3D=3D "ChangeLog entry"?
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e014942247f1c0604ec370d7a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p>I don&#39;t like the idea of double work to essentially have 2 commit me=
ssages. But it&#39;s possible to remove Changelog file. I&#39;d like to kno=
w if any other major gnu projects made the move.</p>
<div class=3D"gmail_quote">On Nov 25, 2013 7:27 PM, &quot;Andrey Borzenkov&=
quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt=
; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
=D0=92 Thu, 14 Nov 2013 15:20:10 +0200<br>
Mikko Rantalainen &lt;<a href=3D"mailto:mikko.rantalainen@peda.net">mikko.r=
antalainen@peda.net</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko, 2013-11-10 19:01 (=
Europe/Helsinki):<br>
&gt; &gt; Hello, all. We&#39;ve switched to git some time ago, now we shoul=
d have some<br>
&gt; &gt; kind of workflow documents. In particular I think of following po=
ints:<br>
&gt; &gt; - Developpers with commit access can create branches as they see =
fit as<br>
&gt; &gt; long as it&#39;s prefixed by their name and they don&#39;t do sth=
 nasty like<br>
&gt; &gt; storing binary or unrelated files.<br>
&gt; &gt; - When committing bigger work should we merge or squash? I think =
that<br>
&gt; &gt; squash should be possible if developper desires. Is there any rea=
son to<br>
&gt; &gt; use merges?<br>
&gt;<br>
&gt; Squashed merge is identical to rebase &amp;&amp; merge --no-ff except =
for the<br>
&gt; detail that squashing loses any meaningful history for the patch serie=
s.<br>
&gt; I&#39;d seriously suggest rebase followed by merge --no-ff over squash=
ed<br>
&gt; merges. The only exception is the case where commits in the original<b=
r>
&gt; work are not logical patches but instead random snapshots of the<br>
&gt; directory tree during development of the patch. In that case, squashin=
g<br>
&gt; the patch series loses no valuable information.<br>
&gt;<br>
&gt; The reason to keep patch series: git bisect<br>
&gt;<br>
<br>
Also squash is losing individual contribution.<br>
<br>
I think it really depends. For simple patches that are self-contained<br>
squash is actually better; that is basically what TopGIT does to<br>
maintain patches. For anything developed over long time history should<br>
be preserved (a.k.a. merge).<br>
<br>
&gt; &gt; - Which commits should we sign? All? Some? Official releases?<br>
&gt;<br>
&gt; Depends on what you mean by &quot;sign&quot;. If you mean<br>
&gt;<br>
&gt; =C2=A0 =C2=A0Signed-off-by: A U Thor &lt;<a href=3D"mailto:a.u.thor@ex=
ample.com">a.u.thor@example.com</a>&gt;<br>
&gt;<br>
&gt; that&#39;s the &quot;Developer Certificate Of Origin&quot;:<br>
&gt; <a href=3D"http://elinux.org/Developer_Certificate_Of_Origin" target=
=3D"_blank">http://elinux.org/Developer_Certificate_Of_Origin</a><br>
&gt;<br>
&gt; Other projects (e.g Grub) can decide their own policy for such metadat=
a.<br>
&gt; Additional info is available at<br>
&gt; <a href=3D"http://stackoverflow.com/questions/1962094/what-is-the-sign=
-off-feature-in-git-for" target=3D"_blank">http://stackoverflow.com/questio=
ns/1962094/what-is-the-sign-off-feature-in-git-for</a><br>
&gt;<br>
&gt; If you mean digitally signed, the correct method is to use signed tags=
<br>
&gt; for all the releases meant for non-developers. See &quot;git help tag&=
quot; and<br>
&gt; look for &quot;--sign&quot;.<br>
&gt;<br>
<br>
Release tags should better be signed; is there official key to be used<br>
in this case?<br>
<br>
I have additional topic<br>
<br>
- format of commit message<br>
<br>
Established GIT commit message is single summary line followed by more<br>
extensive description if necessary. Quite a number of git commands and<br>
wrappers around git assume that the summary line is present. Currently<br>
commit message format is near to useless. Half of the first line is<br>
lost for file name; the second half is partial sentence, often<br>
meaningless.<br>
<br>
Could we break with tradition &quot;commit message&quot; =3D=3D &quot;Chang=
eLog entry&quot;?<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--089e014942247f1c0604ec370d7a--

