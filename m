Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XukhU-0000a5-4u
	for mharc-grub-devel@gnu.org; Sat, 29 Nov 2014 11:16:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40206)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XukhN-0000Q4-8E
	for grub-devel@gnu.org; Sat, 29 Nov 2014 11:16:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XukhI-0007kJ-5o
	for grub-devel@gnu.org; Sat, 29 Nov 2014 11:16:41 -0500
Received: from mail-yh0-f48.google.com ([209.85.213.48]:51069)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XukhI-0007jm-1c
	for grub-devel@gnu.org; Sat, 29 Nov 2014 11:16:36 -0500
Received: by mail-yh0-f48.google.com with SMTP id i57so3713774yha.7
	for <grub-devel@gnu.org>; Sat, 29 Nov 2014 08:16:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=mime-version:references:from:date:message-id:subject:to:cc
	:content-type;
	bh=MI8JEhm/54wccYaTbztIsDSW2leqBTJs63RUkze7S8U=;
	b=YwXawpaI7pJfvD+ZPcQKzqMC8w8NqGRFJEuyGRXTXsUnnvPBDq21u+mxoF9VOWGEO+
	lMiNPtaT529ao68ynA17Pt9ntI+1jvQLvVMUVwoHiU+rP802lgGaJEnFRRoBQLlb+oVc
	pqP4ABAjockmxWWoABw0bapfp8osY9cy5ZQZ9fd05fQDz9hZW5ia9A+BAxCZlEJOLlsk
	hjWCAoCvasRcvLWxupIkG0ND8Dhkhh3bJpdfASJJn5BGfgP98/Aqk1vEjH7lOVLjODp0
	zI+wWhmFpyy05vLoT/a1rELGg/gDGIddw5R+K6Qby8fY90PUaev8LyNCDZM3URla711I
	G0ig==
X-Received: by 10.236.32.40 with SMTP id n28mr49753194yha.16.1417277795528;
	Sat, 29 Nov 2014 08:16:35 -0800 (PST)
MIME-Version: 1.0
References: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
	<20141129190329.64cdf9c5@opensuse.site>
From: Brugnara Daniele <daniele@brugnara.me>
Date: Sat, 29 Nov 2014 16:16:35 +0000
Message-ID: <CAODAU+rqCyskunMaO7isRZxpa4iw0PTspvLULvz=1PrHswyCtA@mail.gmail.com>
Subject: Re: Remotely choose a menu entry
To: Andrei Borzenkov <arvidjaar@gmail.com>,
	Brugnara Daniele <daniele@brugnara.me>
Content-Type: multipart/alternative; boundary=001a11c1b7328cf725050901b380
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.213.48
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Sat, 29 Nov 2014 16:16:46 -0000

--001a11c1b7328cf725050901b380
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I am thinking about a secret key known from both sender and receiver and
encode/decode the packet using this, a strong algorithm, of course.

Il giorno Sab 29 Nov 2014 17:03 Andrei Borzenkov <arvidjaar@gmail.com> ha
scritto:

> =D0=92 Sat, 29 Nov 2014 01:10:28 +0000
> Brugnara Daniele <daniele@brugnara.me> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > Hi all.
> >
> > I'm thinking about a system that boots with a wol packet. Who sends thi=
s
> > packet in 99% of cases, is far away from that computer and it could be
> > useful to boot into a different system instead of the default one.
> (please
> > keep in mind that changing the default option in grub is not a option f=
or
> > this specific use case)
> >
> > If a wol can be delivered successfully, an UDP packet containing simple
> > datas should be enough to achieve this.
> >
> > Something like this:
> >
> > - MAC: the destination device mac address
> > - choice: a number (can be empty)
> > - commandLine: a full commandline (a choice or this..)
> > - more? I don't know for now..
> >
> > This option should be enabled in the grub.conf by the user.
> >
> > What do you think about? Could this be useful? Am I missing something,
> like
> > a tool that does this automagically?
> >
>
> Yes, it could probably be implemented as a command that loops listening
> for magic packet and then sets default menu option. Of course, you
> would need to consider security aspects (who is allowed to send
> packet, how it is authenticated etc).
>
> > I've read about an eth-to-serial but it's not what I want.
> > PXE or bootp is not an option here. I don't want to manage another
> > server...
> >
> > Thanks for your time.
> >
> > Daniele.
>
>

--001a11c1b7328cf725050901b380
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I am thinking about a secret key known from both sender and receiver and en=
code/decode the packet using this, a strong algorithm, of course. <br><br><=
div class=3D"gmail_quote">Il giorno Sab 29 Nov 2014 17:03=C2=A0Andrei Borze=
nkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt;=
 ha scritto:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8e=
x;border-left:1px #ccc solid;padding-left:1ex">=D0=92 Sat, 29 Nov 2014 01:1=
0:28 +0000<br>
Brugnara Daniele &lt;<a href=3D"mailto:daniele@brugnara.me" target=3D"_blan=
k">daniele@brugnara.me</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; Hi all.<br>
&gt;<br>
&gt; I&#39;m thinking about a system that boots with a wol packet. Who send=
s this<br>
&gt; packet in 99% of cases, is far away from that computer and it could be=
<br>
&gt; useful to boot into a different system instead of the default one. (pl=
ease<br>
&gt; keep in mind that changing the default option in grub is not a option =
for<br>
&gt; this specific use case)<br>
&gt;<br>
&gt; If a wol can be delivered successfully, an UDP packet containing simpl=
e<br>
&gt; datas should be enough to achieve this.<br>
&gt;<br>
&gt; Something like this:<br>
&gt;<br>
&gt; - MAC: the destination device mac address<br>
&gt; - choice: a number (can be empty)<br>
&gt; - commandLine: a full commandline (a choice or this..)<br>
&gt; - more? I don&#39;t know for now..<br>
&gt;<br>
&gt; This option should be enabled in the grub.conf by the user.<br>
&gt;<br>
&gt; What do you think about? Could this be useful? Am I missing something,=
 like<br>
&gt; a tool that does this automagically?<br>
&gt;<br>
<br>
Yes, it could probably be implemented as a command that loops listening<br>
for magic packet and then sets default menu option. Of course, you<br>
would need to consider security aspects (who is allowed to send<br>
packet, how it is authenticated etc).<br>
<br>
&gt; I&#39;ve read about an eth-to-serial but it&#39;s not what I want.<br>
&gt; PXE or bootp is not an option here. I don&#39;t want to manage another=
<br>
&gt; server...<br>
&gt;<br>
&gt; Thanks for your time.<br>
&gt;<br>
&gt; Daniele.<br>
<br>
</blockquote></div>

--001a11c1b7328cf725050901b380--

