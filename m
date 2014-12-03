Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xw58z-0005QO-4H
	for mharc-grub-devel@gnu.org; Wed, 03 Dec 2014 03:18:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59439)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1Xw58s-0005Pp-DL
	for grub-devel@gnu.org; Wed, 03 Dec 2014 03:18:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1Xw58n-0004YL-Uh
	for grub-devel@gnu.org; Wed, 03 Dec 2014 03:18:34 -0500
Received: from mail-yh0-f54.google.com ([209.85.213.54]:41552)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1Xw58n-0004YH-Pd
	for grub-devel@gnu.org; Wed, 03 Dec 2014 03:18:29 -0500
Received: by mail-yh0-f54.google.com with SMTP id 29so7372908yhl.41
	for <grub-devel@gnu.org>; Wed, 03 Dec 2014 00:18:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=mime-version:references:from:date:message-id:subject:to:cc
	:content-type;
	bh=eYNesE1968Y1/32Yh5OfFQa++LYi++cfU4HSdSG5TGI=;
	b=Zklc6wxwhkCuqhSAisbcZuOXHWASmFinKTzep4LRBTFw7g/ND3txSWGIk/COvu/aln
	O7S28xDGmrvtsvJiXhZBKaywDiYdSqr4jTx/yDRAOnXJFU0XblczjqdsZjL9M10gQHjY
	IkbRaDa6pN85oehezW+J+M4q22w2Ii8NB0MHYoJFGA3Ek5ii7VehN5Q8dtA8xd0qqOpH
	akC+sXzF6AQ+78d/7bs7QS2Ufbo6G903G/d2Fq+rsa7c2oIqetq5R0O+/dkFK7sBUXor
	YPA6IFyuqJT1iJ8NxyWp0Y585wZxn8OS3HaKRgTOjq8P3qpl4qLGH6pMOv+GQJ+k9pI1
	Wd3w==
X-Received: by 10.236.228.72 with SMTP id e68mr4420230yhq.56.1417594709227;
	Wed, 03 Dec 2014 00:18:29 -0800 (PST)
MIME-Version: 1.0
References: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
	<CAODAU+rMwEDi8w9M0GWEs9gf41hWrFSQsqYmv1LW-hON-xdQdg@mail.gmail.com>
	<CAA91j0WGnEXuMYePjNXr9pFGwxdvjewTFYZhHUkfYGBfwiKuNA@mail.gmail.com>
From: Brugnara Daniele <daniele@brugnara.me>
Date: Wed, 03 Dec 2014 08:18:28 +0000
Message-ID: <CAODAU+r4jxMv_CVgG+muyFqMZLkdSgr46L6gJgOr9zy1mcMgTw@mail.gmail.com>
Subject: Re: Autopilot, a module for remotely doing things
To: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c2caee14426f05094b7dde
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.213.54
Cc: Brugnara Daniele <daniele@brugnara.me>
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
X-List-Received-Date: Wed, 03 Dec 2014 08:18:38 -0000

--001a11c2caee14426f05094b7dde
Content-Type: text/plain; charset=ISO-8859-1

This seems a very nice feature but I'm unable to make it work. I'm having
this error:

root@hulk:/home/vrut/dev/grub# update-grub
/usr/sbin/grub-mkconfig: 34: /etc/default/grub: source: not found

Am I missing something?

On Wed Dec 03 2014 at 8:42:36 AM Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> On Tue, Dec 2, 2014 at 7:22 PM, Brugnara Daniele <daniele@brugnara.me>
> wrote:
> > Here I am again.. I'm studying grub code and thinking about this feature
> we
> > are talking about.
> > A funny name could be "autopilot". I'm thinking this about a big
> container
> > where to put more than a "pilot".
> >
> ...
> > Each pilot will do the very same thing: receive/read a small cfg file and
> > GRUB will do what it must to do.
> >
>
> This does not need any module.
>
> source (http,server-or-IP)/extra.cfg
>
> enclose in "set check_signatures=enforce; ...; set check_signatures="
> to ensure file verification.
>
> > For a first release, it should be enough to pass:
> >
> > choice=1
> >
> > or
> >
> > choice=Windows 7 (64 bit)
> >
> > Why two HTTP?
> >
> > It's just an idea. We can think GRUB as a web service that allows it self
> > being called from any application:
> >
> > POST grub.local:8080/api/autopilot [!DATA!]
> >
> > or see GRUB as a client that asks for a file to a centralized server:
> >
> > http://givemethatfile.please/aa:bb:cc:dd:ee:ff
> >
> > Security
> >
> > This is a very important thing. Any suggestion will be very appreciated.
> >
> > Pilots
> >
> > The first release, can have only one pilot. There's no need to develop
> all 4
> > and more important, this four are not a final decision. Let's talk about
> > this.
> >
> > GRUB.cfg
> >
> > All informations about this module can be stored into grub.cfg or
> better, a
> > specific autopilot.cfg but I do not want to add too much complexity.
> >
> > I'm thinking something about:
> >
> > [autopilot]
> > pilots_engaged = UDP[, HTTPSERVER[, SERIAL]]
> >
> > UDP.port = 1664
> > HTTPSERVER.port = 8080
> > SERIAL.port = /dev/ttyUSB0
> > SERIAL.conf = 57600 8N1
> > [...]
> >
> >
> > As always, let's talk about this :)
> >
> > Daniele.
> >
> >
> > On Sat Nov 29 2014 at 2:07:31 AM Brugnara Daniele <daniele@brugnara.me>
> > wrote:
> >>
> >> Hi all.
> >>
> >> I'm thinking about a system that boots with a wol packet. Who sends this
> >> packet in 99% of cases, is far away from that computer and it could be
> >> useful to boot into a different system instead of the default one.
> (please
> >> keep in mind that changing the default option in grub is not a option
> for
> >> this specific use case)
> >>
> >> If a wol can be delivered successfully, an UDP packet containing simple
> >> datas should be enough to achieve this.
> >>
> >> Something like this:
> >>
> >> - MAC: the destination device mac address
> >> - choice: a number (can be empty)
> >> - commandLine: a full commandline (a choice or this..)
> >> - more? I don't know for now..
> >>
> >> This option should be enabled in the grub.conf by the user.
> >>
> >> What do you think about? Could this be useful? Am I missing something,
> >> like a tool that does this automagically?
> >>
> >> I've read about an eth-to-serial but it's not what I want.
> >> PXE or bootp is not an option here. I don't want to manage another
> >> server...
> >>
> >> Thanks for your time.
> >>
> >> Daniele.
> >>
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>

--001a11c2caee14426f05094b7dde
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

This seems a very nice feature but I&#39;m unable to make it work. I&#39;m =
having this error:<br><br><div><div>root@hulk:/home/vrut/dev/grub# update-g=
rub</div><div>/usr/sbin/grub-mkconfig: 34: /etc/default/grub: source: not f=
ound</div></div><div><br></div><div>Am I missing something?=A0</div><br><di=
v class=3D"gmail_quote">On Wed Dec 03 2014 at 8:42:36 AM Andrei Borzenkov &=
lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote=
:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex">On Tue, Dec 2, 2014 at 7:22 PM, Brugnar=
a Daniele &lt;<a href=3D"mailto:daniele@brugnara.me" target=3D"_blank">dani=
ele@brugnara.me</a>&gt; wrote:<br>
&gt; Here I am again.. I&#39;m studying grub code and thinking about this f=
eature we<br>
&gt; are talking about.<br>
&gt; A funny name could be &quot;autopilot&quot;. I&#39;m thinking this abo=
ut a big container<br>
&gt; where to put more than a &quot;pilot&quot;.<br>
&gt;<br>
...<br>
&gt; Each pilot will do the very same thing: receive/read a small cfg file =
and<br>
&gt; GRUB will do what it must to do.<br>
&gt;<br>
<br>
This does not need any module.<br>
<br>
source (http,server-or-IP)/extra.cfg<br>
<br>
enclose in &quot;set check_signatures=3Denforce; ...; set check_signatures=
=3D&quot;<br>
to ensure file verification.<br>
<br>
&gt; For a first release, it should be enough to pass:<br>
&gt;<br>
&gt; choice=3D1<br>
&gt;<br>
&gt; or<br>
&gt;<br>
&gt; choice=3DWindows 7 (64 bit)<br>
&gt;<br>
&gt; Why two HTTP?<br>
&gt;<br>
&gt; It&#39;s just an idea. We can think GRUB as a web service that allows =
it self<br>
&gt; being called from any application:<br>
&gt;<br>
&gt; POST grub.local:8080/api/autopilot [!DATA!]<br>
&gt;<br>
&gt; or see GRUB as a client that asks for a file to a centralized server:<=
br>
&gt;<br>
&gt; <a href=3D"http://givemethatfile.please/aa:bb:cc:dd:ee:ff" target=3D"_=
blank">http://givemethatfile.please/<u></u>aa:bb:cc:dd:ee:ff</a><br>
&gt;<br>
&gt; Security<br>
&gt;<br>
&gt; This is a very important thing. Any suggestion will be very appreciate=
d.<br>
&gt;<br>
&gt; Pilots<br>
&gt;<br>
&gt; The first release, can have only one pilot. There&#39;s no need to dev=
elop all 4<br>
&gt; and more important, this four are not a final decision. Let&#39;s talk=
 about<br>
&gt; this.<br>
&gt;<br>
&gt; GRUB.cfg<br>
&gt;<br>
&gt; All informations about this module can be stored into grub.cfg or bett=
er, a<br>
&gt; specific autopilot.cfg but I do not want to add too much complexity.<b=
r>
&gt;<br>
&gt; I&#39;m thinking something about:<br>
&gt;<br>
&gt; [autopilot]<br>
&gt; pilots_engaged =3D UDP[, HTTPSERVER[, SERIAL]]<br>
&gt;<br>
&gt; UDP.port =3D 1664<br>
&gt; HTTPSERVER.port =3D 8080<br>
&gt; SERIAL.port =3D /dev/ttyUSB0<br>
&gt; SERIAL.conf =3D 57600 8N1<br>
&gt; [...]<br>
&gt;<br>
&gt;<br>
&gt; As always, let&#39;s talk about this :)<br>
&gt;<br>
&gt; Daniele.<br>
&gt;<br>
&gt;<br>
&gt; On Sat Nov 29 2014 at 2:07:31 AM Brugnara Daniele &lt;<a href=3D"mailt=
o:daniele@brugnara.me" target=3D"_blank">daniele@brugnara.me</a>&gt;<br>
&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; Hi all.<br>
&gt;&gt;<br>
&gt;&gt; I&#39;m thinking about a system that boots with a wol packet. Who =
sends this<br>
&gt;&gt; packet in 99% of cases, is far away from that computer and it coul=
d be<br>
&gt;&gt; useful to boot into a different system instead of the default one.=
 (please<br>
&gt;&gt; keep in mind that changing the default option in grub is not a opt=
ion for<br>
&gt;&gt; this specific use case)<br>
&gt;&gt;<br>
&gt;&gt; If a wol can be delivered successfully, an UDP packet containing s=
imple<br>
&gt;&gt; datas should be enough to achieve this.<br>
&gt;&gt;<br>
&gt;&gt; Something like this:<br>
&gt;&gt;<br>
&gt;&gt; - MAC: the destination device mac address<br>
&gt;&gt; - choice: a number (can be empty)<br>
&gt;&gt; - commandLine: a full commandline (a choice or this..)<br>
&gt;&gt; - more? I don&#39;t know for now..<br>
&gt;&gt;<br>
&gt;&gt; This option should be enabled in the grub.conf by the user.<br>
&gt;&gt;<br>
&gt;&gt; What do you think about? Could this be useful? Am I missing someth=
ing,<br>
&gt;&gt; like a tool that does this automagically?<br>
&gt;&gt;<br>
&gt;&gt; I&#39;ve read about an eth-to-serial but it&#39;s not what I want.=
<br>
&gt;&gt; PXE or bootp is not an option here. I don&#39;t want to manage ano=
ther<br>
&gt;&gt; server...<br>
&gt;&gt;<br>
&gt;&gt; Thanks for your time.<br>
&gt;&gt;<br>
&gt;&gt; Daniele.<br>
&gt;&gt;<br>
&gt;<br>
&gt; ______________________________<u></u>_________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel</a><br=
>
&gt;<br>
</blockquote></div>

--001a11c2caee14426f05094b7dde--

