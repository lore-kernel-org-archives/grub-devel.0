Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aDymJ-0000bg-1F
	for mharc-grub-devel@gnu.org; Tue, 29 Dec 2015 13:13:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37753)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aDymG-0000bH-8b
	for grub-devel@gnu.org; Tue, 29 Dec 2015 13:13:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aDymE-0005eo-U8
	for grub-devel@gnu.org; Tue, 29 Dec 2015 13:13:44 -0500
Received: from mail-wm0-x22d.google.com ([2a00:1450:400c:c09::22d]:36492)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aDymE-0005ei-KG
	for grub-devel@gnu.org; Tue, 29 Dec 2015 13:13:42 -0500
Received: by mail-wm0-x22d.google.com with SMTP id l65so39706819wmf.1
	for <grub-devel@gnu.org>; Tue, 29 Dec 2015 10:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=IarFT5iZsA170lgoc+MikTg2eKozSA48jr6vMH0fhb8=;
	b=I6fqnKhtzmMgqlPxN0Vt2/j14aGIFfIUNMnNdyAMZQUR7Q6oHRKQwUbhGbDGBy9TfH
	nDLQDobHnzSd0/1N1nLwi8jvcKTNnTzZpxl22eraPDxKg8jS9EKncPfKjxR+vRrUluMV
	swxupwcrthsfiJoXc4Bc1Kp1xKmYTM2bhCYLOGRnBwudiEcQg28fdVYzXUSGw9R7ekY7
	kqmFNnHbkyyLuGUR8oKWatB5y1MshSXx3ov56s7KMR8aPubluoYNlnMHPXXkf6fjrGZp
	DAHo8I/0V3+oGI6PBrEHz1lfQ/IP64my6m+o7hkm4hUDSJlRSUSHy6YxNQGdX0RUhwRr
	qkQw==
MIME-Version: 1.0
X-Received: by 10.194.110.162 with SMTP id ib2mr64736769wjb.179.1451412822122; 
	Tue, 29 Dec 2015 10:13:42 -0800 (PST)
Received: by 10.27.153.22 with HTTP; Tue, 29 Dec 2015 10:13:41 -0800 (PST)
Received: by 10.27.153.22 with HTTP; Tue, 29 Dec 2015 10:13:41 -0800 (PST)
In-Reply-To: <5682CB39.5050402@gmail.com>
References: <21871572876213560699@scdbackup.webframe.org>
	<5680AF1D.80905@gmail.com> <5682B9F4.3040700@gmail.com>
	<5682CB39.5050402@gmail.com>
Date: Tue, 29 Dec 2015 19:13:41 +0100
Message-ID: <CAEaD8JOfq157HuOLePe2gE0CMCKks8K=kTr2Sr3DWTaPcF0NHA@mail.gmail.com>
Subject: Re: Each grub-mkrescue run leaves a file in /tmp/
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0102f15caf69ab05280d61bb
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22d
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
X-List-Received-Date: Tue, 29 Dec 2015 18:13:45 -0000

--089e0102f15caf69ab05280d61bb
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 29 d=C3=A9c. 2015 7:05 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =
=C3=A9crit :
>
> 29.12.2015 19:51, Vladimir '=CF=86-coder/phcoder' Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:
> > On 28.12.2015 04:40, Andrei Borzenkov wrote:
> >> 27.12.2015 23:48, Thomas Schmitt =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >>> Hi,
> >>>
> >>> when running grub-mkrescue from Debian Sid, i get a
> >>> growing collection of files in /tmp. One per run.
> >>>
> >>> Names are like:
> >>>   /tmp/grub.00529W
> >>>
> >>> Content is always the same:
> >>>   insmod part_acorn
> >>>   insmod part_amiga
> >>>   insmod part_apple
> >>>   insmod part_bsd
> >>>   insmod part_dfly
> >>>   insmod part_dvh
> >>>   insmod part_gpt
> >>>   insmod part_msdos
> >>>   insmod part_plan
> >>>   insmod part_sun
> >>>   insmod part_sunpc
> >>>
> >>
> >> That's load.cfg used to build image. I'm surprised this is the only on=
e
> >> left, there should be more.
> >>
> >>> grub-mkrescue -V
> >>>   grub-mkrescue (GRUB) 2.02~beta2-33
> >>>
> >>> Where to report ? Upstream or distro ?
> >>>
> >>
> >> Yes, I have this hanging around. Not because of garbage in /tmp, but t=
o
> >> better documentation of generated image (load.cfg is stored by
> >> grub-install as well).
> >>
> >> Vladimir?
> >>
> > Fixed. It was just omission of delete. We leave load.cfg in our
> > directory (boot/grub)
>
> No, we do not.
>
>
I meant in grub-install case. I don't think we need to waste space on ISO
in mkrescue case. We shouldn't leave any files behind in temp for normal
operation. We can have an option to leave them if it's useful
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e0102f15caf69ab05280d61bb
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A029 d=C3=A9c. 2015 7:05 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=
=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=
=A0:<br>
&gt;<br>
&gt; 29.12.2015 19:51, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko =
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt; On 28.12.2015 04:40, Andrei Borzenkov wrote:<br>
&gt; &gt;&gt; 27.12.2015 23:48, Thomas Schmitt =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:<br>
&gt; &gt;&gt;&gt; Hi,<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; when running grub-mkrescue from Debian Sid, i get a<br>
&gt; &gt;&gt;&gt; growing collection of files in /tmp. One per run.<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Names are like:<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0/tmp/grub.00529W<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Content is always the same:<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0insmod part_acorn<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0insmod part_amiga<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0insmod part_apple<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0insmod part_bsd<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0insmod part_dfly<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0insmod part_dvh<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0insmod part_gpt<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0insmod part_msdos<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0insmod part_plan<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0insmod part_sun<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0insmod part_sunpc<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; That&#39;s load.cfg used to build image. I&#39;m surprised th=
is is the only one<br>
&gt; &gt;&gt; left, there should be more.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; grub-mkrescue -V<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0grub-mkrescue (GRUB) 2.02~beta2-33<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Where to report ? Upstream or distro ?<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Yes, I have this hanging around. Not because of garbage in /t=
mp, but to<br>
&gt; &gt;&gt; better documentation of generated image (load.cfg is stored b=
y<br>
&gt; &gt;&gt; grub-install as well).<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Vladimir?<br>
&gt; &gt;&gt;<br>
&gt; &gt; Fixed. It was just omission of delete. We leave load.cfg in our<b=
r>
&gt; &gt; directory (boot/grub)<br>
&gt;<br>
&gt; No, we do not.<br>
&gt;<br>
&gt;<br>
I meant in grub-install case. I don&#39;t think we need to waste space on I=
SO in mkrescue case. We shouldn&#39;t leave any files behind in temp for no=
rmal operation. We can have an option to leave them if it&#39;s useful<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
</p>

--089e0102f15caf69ab05280d61bb--

