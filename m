Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XwDIc-0001y8-SC
	for mharc-grub-devel@gnu.org; Wed, 03 Dec 2014 12:01:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33345)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XwDIV-0001nP-FB
	for grub-devel@gnu.org; Wed, 03 Dec 2014 12:01:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XwDIM-0004CJ-EV
	for grub-devel@gnu.org; Wed, 03 Dec 2014 12:01:03 -0500
Received: from mail-yh0-f46.google.com ([209.85.213.46]:47579)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XwDIM-00049G-A1
	for grub-devel@gnu.org; Wed, 03 Dec 2014 12:00:54 -0500
Received: by mail-yh0-f46.google.com with SMTP id t59so7294573yho.5
	for <grub-devel@gnu.org>; Wed, 03 Dec 2014 09:00:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=mime-version:references:from:date:message-id:subject:to:cc
	:content-type;
	bh=4qbKreficE5bAXmQ3Hp/xUbHHSkzOk3X4CVbWvY9V8g=;
	b=A8hRSUIU8IREbqfSFXxoryGBN8NBtauG/8sVqWrDUOiksq+50dD3iNGT036YUrwZiG
	Wa7HaImjrwDZExMgL92Jy0i5np0mZcfILBeaQkRAXtvbHr3DGCGF4rl5pLSxhTvktop2
	aghUj24z8KohxB0tF7Qr1WvIXggjSsk4KOu1CH5OhlCk2mLRW0CgxtE0Xoizx/C0tDpl
	KC37AfHxvcPmhcuw0yJLoAQ2zv6GzIBfJOBdBjm5cQYOvAVF9wsbTToEWZ08qr8BTh6S
	CAqAXqnWJN/WaQoSSfV+wW7o+m0o40GRHSI4MACpBSKoGpEqQyuksJPV6t4cNMcfRlvg
	tDxA==
X-Received: by 10.236.228.101 with SMTP id e95mr894727yhq.56.1417626031776;
	Wed, 03 Dec 2014 09:00:31 -0800 (PST)
MIME-Version: 1.0
References: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
	<CAODAU+rMwEDi8w9M0GWEs9gf41hWrFSQsqYmv1LW-hON-xdQdg@mail.gmail.com>
	<CAA91j0WGnEXuMYePjNXr9pFGwxdvjewTFYZhHUkfYGBfwiKuNA@mail.gmail.com>
	<CAODAU+r4jxMv_CVgG+muyFqMZLkdSgr46L6gJgOr9zy1mcMgTw@mail.gmail.com>
	<CAA91j0XCUF62U0bBb2+Ki_jN73Hq87WhE=VXZRMdA-aiMXRJQQ@mail.gmail.com>
From: Brugnara Daniele <daniele@brugnara.me>
Date: Wed, 03 Dec 2014 17:00:31 +0000
Message-ID: <CAODAU+qMbqkeK3qZSHqH8jQ7yfAps3KwbQSWtEBbypu=O-19LQ@mail.gmail.com>
Subject: Re: Autopilot, a module for remotely doing things
To: Andrei Borzenkov <arvidjaar@gmail.com>,
	Brugnara Daniele <daniele@brugnara.me>
Content-Type: multipart/alternative; boundary=001a11c2dd2c0c7274050952c879
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.213.46
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 03 Dec 2014 17:01:09 -0000

--001a11c2dd2c0c7274050952c879
Content-Type: text/plain; charset=ISO-8859-1

I've tried a lot without success. There's no documentation about (http) in
exception for a little entry in this documentation (
https://www.gnu.org/software/grub/manual/html_node/Device-syntax.html)
where is said about it but no details on how to mount or use this "device".

What I have also tried is:

insmod net
insmod http

net_ls_addr (gives no results)

and any of this commands gives no results (http server is never called, I'm
sure about this)
source (http,http://192.168.1.70:1273)/
source (http:http://192.168.1.70:1273)/
source (http,192.168.1.70,1273)/
source (http:192.168.1.70:1273:/)
[...]

Am I missing something? The lack of documentation doesn't help on this.
Many thanks for your time.

On Wed Dec 03 2014 at 9:31:34 AM Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> On Wed, Dec 3, 2014 at 11:18 AM, Brugnara Daniele <daniele@brugnara.me>
> wrote:
> > This seems a very nice feature but I'm unable to make it work. I'm having
> > this error:
> >
> > root@hulk:/home/vrut/dev/grub# update-grub
> > /usr/sbin/grub-mkconfig: 34: /etc/default/grub: source: not found
> >
>
> source is grub command that should be executed at run time. If you
> want to use grub-mkconfig to add this command, see
> /etc/grub.d/40_custom
>
> > Am I missing something?
> >
> > On Wed Dec 03 2014 at 8:42:36 AM Andrei Borzenkov <arvidjaar@gmail.com>
> > wrote:
> >>
> >> On Tue, Dec 2, 2014 at 7:22 PM, Brugnara Daniele <daniele@brugnara.me>
> >> wrote:
> >> > Here I am again.. I'm studying grub code and thinking about this
> feature
> >> > we
> >> > are talking about.
> >> > A funny name could be "autopilot". I'm thinking this about a big
> >> > container
> >> > where to put more than a "pilot".
> >> >
> >> ...
> >> > Each pilot will do the very same thing: receive/read a small cfg file
> >> > and
> >> > GRUB will do what it must to do.
> >> >
> >>
> >> This does not need any module.
> >>
> >> source (http,server-or-IP)/extra.cfg
> >>
> >> enclose in "set check_signatures=enforce; ...; set check_signatures="
> >> to ensure file verification.
> >>
> >> > For a first release, it should be enough to pass:
> >> >
> >> > choice=1
> >> >
> >> > or
> >> >
> >> > choice=Windows 7 (64 bit)
> >> >
> >> > Why two HTTP?
> >> >
> >> > It's just an idea. We can think GRUB as a web service that allows it
> >> > self
> >> > being called from any application:
> >> >
> >> > POST grub.local:8080/api/autopilot [!DATA!]
> >> >
> >> > or see GRUB as a client that asks for a file to a centralized server:
> >> >
> >> > http://givemethatfile.please/aa:bb:cc:dd:ee:ff
> >> >
> >> > Security
> >> >
> >> > This is a very important thing. Any suggestion will be very
> appreciated.
> >> >
> >> > Pilots
> >> >
> >> > The first release, can have only one pilot. There's no need to develop
> >> > all 4
> >> > and more important, this four are not a final decision. Let's talk
> about
> >> > this.
> >> >
> >> > GRUB.cfg
> >> >
> >> > All informations about this module can be stored into grub.cfg or
> >> > better, a
> >> > specific autopilot.cfg but I do not want to add too much complexity.
> >> >
> >> > I'm thinking something about:
> >> >
> >> > [autopilot]
> >> > pilots_engaged = UDP[, HTTPSERVER[, SERIAL]]
> >> >
> >> > UDP.port = 1664
> >> > HTTPSERVER.port = 8080
> >> > SERIAL.port = /dev/ttyUSB0
> >> > SERIAL.conf = 57600 8N1
> >> > [...]
> >> >
> >> >
> >> > As always, let's talk about this :)
> >> >
> >> > Daniele.
> >> >
> >> >
> >> > On Sat Nov 29 2014 at 2:07:31 AM Brugnara Daniele <
> daniele@brugnara.me>
> >> > wrote:
> >> >>
> >> >> Hi all.
> >> >>
> >> >> I'm thinking about a system that boots with a wol packet. Who sends
> >> >> this
> >> >> packet in 99% of cases, is far away from that computer and it could
> be
> >> >> useful to boot into a different system instead of the default one.
> >> >> (please
> >> >> keep in mind that changing the default option in grub is not a option
> >> >> for
> >> >> this specific use case)
> >> >>
> >> >> If a wol can be delivered successfully, an UDP packet containing
> simple
> >> >> datas should be enough to achieve this.
> >> >>
> >> >> Something like this:
> >> >>
> >> >> - MAC: the destination device mac address
> >> >> - choice: a number (can be empty)
> >> >> - commandLine: a full commandline (a choice or this..)
> >> >> - more? I don't know for now..
> >> >>
> >> >> This option should be enabled in the grub.conf by the user.
> >> >>
> >> >> What do you think about? Could this be useful? Am I missing
> something,
> >> >> like a tool that does this automagically?
> >> >>
> >> >> I've read about an eth-to-serial but it's not what I want.
> >> >> PXE or bootp is not an option here. I don't want to manage another
> >> >> server...
> >> >>
> >> >> Thanks for your time.
> >> >>
> >> >> Daniele.
> >> >>
> >> >
> >> > _______________________________________________
> >> > Grub-devel mailing list
> >> > Grub-devel@gnu.org
> >> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >> >
>

--001a11c2dd2c0c7274050952c879
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

I&#39;ve tried a lot without success. There&#39;s no documentation about (h=
ttp) in exception for a little entry in this documentation (<a href=3D"http=
s://www.gnu.org/software/grub/manual/html_node/Device-syntax.html">https://=
www.gnu.org/software/grub/manual/html_node/Device-syntax.html</a>) where is=
 said about it but no details on how to mount or use this &quot;device&quot=
;.<br><div><br></div><div>What I have also tried is:</div><div><br></div><d=
iv>insmod net</div><div>insmod http</div><div><br></div><div>net_ls_addr (g=
ives no results)</div><div><br></div><div>and any of this commands gives no=
 results (http server is never called, I&#39;m sure about this)</div><div>s=
ource (http,http://192.168.1.70:1273)/</div><div><span style=3D"line-height=
:19.7999992370605px">source (http:http://192.168.1.70:1273)/</span></div><s=
pan style=3D"line-height:19.7999992370605px">source (http,192.168.1.70,1273=
)/</span><br class=3D"Apple-interchange-newline"><span style=3D"line-height=
:19.7999992370605px">source (http:192.168.1.70:1273:/)</span><div>[...]</di=
v><div><br></div><div>Am I missing something? The lack of documentation doe=
sn&#39;t help on this. Many thanks for your time.</div><br><div class=3D"gm=
ail_quote">On Wed Dec 03 2014 at 9:31:34 AM Andrei Borzenkov &lt;<a href=3D=
"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc s=
olid;padding-left:1ex">On Wed, Dec 3, 2014 at 11:18 AM, Brugnara Daniele &l=
t;<a href=3D"mailto:daniele@brugnara.me" target=3D"_blank">daniele@brugnara=
.me</a>&gt; wrote:<br>
&gt; This seems a very nice feature but I&#39;m unable to make it work. I&#=
39;m having<br>
&gt; this error:<br>
&gt;<br>
&gt; root@hulk:/home/vrut/dev/grub# update-grub<br>
&gt; /usr/sbin/grub-mkconfig: 34: /etc/default/grub: source: not found<br>
&gt;<br>
<br>
source is grub command that should be executed at run time. If you<br>
want to use grub-mkconfig to add this command, see<br>
/etc/grub.d/40_custom<br>
<br>
&gt; Am I missing something?<br>
&gt;<br>
&gt; On Wed Dec 03 2014 at 8:42:36 AM Andrei Borzenkov &lt;<a href=3D"mailt=
o:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;<br>
&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; On Tue, Dec 2, 2014 at 7:22 PM, Brugnara Daniele &lt;<a href=3D"ma=
ilto:daniele@brugnara.me" target=3D"_blank">daniele@brugnara.me</a>&gt;<br>
&gt;&gt; wrote:<br>
&gt;&gt; &gt; Here I am again.. I&#39;m studying grub code and thinking abo=
ut this feature<br>
&gt;&gt; &gt; we<br>
&gt;&gt; &gt; are talking about.<br>
&gt;&gt; &gt; A funny name could be &quot;autopilot&quot;. I&#39;m thinking=
 this about a big<br>
&gt;&gt; &gt; container<br>
&gt;&gt; &gt; where to put more than a &quot;pilot&quot;.<br>
&gt;&gt; &gt;<br>
&gt;&gt; ...<br>
&gt;&gt; &gt; Each pilot will do the very same thing: receive/read a small =
cfg file<br>
&gt;&gt; &gt; and<br>
&gt;&gt; &gt; GRUB will do what it must to do.<br>
&gt;&gt; &gt;<br>
&gt;&gt;<br>
&gt;&gt; This does not need any module.<br>
&gt;&gt;<br>
&gt;&gt; source (http,server-or-IP)/extra.cfg<br>
&gt;&gt;<br>
&gt;&gt; enclose in &quot;set check_signatures=3Denforce; ...; set check_si=
gnatures=3D&quot;<br>
&gt;&gt; to ensure file verification.<br>
&gt;&gt;<br>
&gt;&gt; &gt; For a first release, it should be enough to pass:<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; choice=3D1<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; or<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; choice=3DWindows 7 (64 bit)<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Why two HTTP?<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; It&#39;s just an idea. We can think GRUB as a web service tha=
t allows it<br>
&gt;&gt; &gt; self<br>
&gt;&gt; &gt; being called from any application:<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; POST grub.local:8080/api/autopilot [!DATA!]<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; or see GRUB as a client that asks for a file to a centralized=
 server:<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; <a href=3D"http://givemethatfile.please/aa:bb:cc:dd:ee:ff" ta=
rget=3D"_blank">http://givemethatfile.please/<u></u>aa:bb:cc:dd:ee:ff</a><b=
r>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Security<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; This is a very important thing. Any suggestion will be very a=
ppreciated.<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Pilots<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; The first release, can have only one pilot. There&#39;s no ne=
ed to develop<br>
&gt;&gt; &gt; all 4<br>
&gt;&gt; &gt; and more important, this four are not a final decision. Let&#=
39;s talk about<br>
&gt;&gt; &gt; this.<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; GRUB.cfg<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; All informations about this module can be stored into grub.cf=
g or<br>
&gt;&gt; &gt; better, a<br>
&gt;&gt; &gt; specific autopilot.cfg but I do not want to add too much comp=
lexity.<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; I&#39;m thinking something about:<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; [autopilot]<br>
&gt;&gt; &gt; pilots_engaged =3D UDP[, HTTPSERVER[, SERIAL]]<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; UDP.port =3D 1664<br>
&gt;&gt; &gt; HTTPSERVER.port =3D 8080<br>
&gt;&gt; &gt; SERIAL.port =3D /dev/ttyUSB0<br>
&gt;&gt; &gt; SERIAL.conf =3D 57600 8N1<br>
&gt;&gt; &gt; [...]<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; As always, let&#39;s talk about this :)<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Daniele.<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; On Sat Nov 29 2014 at 2:07:31 AM Brugnara Daniele &lt;<a href=
=3D"mailto:daniele@brugnara.me" target=3D"_blank">daniele@brugnara.me</a>&g=
t;<br>
&gt;&gt; &gt; wrote:<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; Hi all.<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; I&#39;m thinking about a system that boots with a wol pac=
ket. Who sends<br>
&gt;&gt; &gt;&gt; this<br>
&gt;&gt; &gt;&gt; packet in 99% of cases, is far away from that computer an=
d it could be<br>
&gt;&gt; &gt;&gt; useful to boot into a different system instead of the def=
ault one.<br>
&gt;&gt; &gt;&gt; (please<br>
&gt;&gt; &gt;&gt; keep in mind that changing the default option in grub is =
not a option<br>
&gt;&gt; &gt;&gt; for<br>
&gt;&gt; &gt;&gt; this specific use case)<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; If a wol can be delivered successfully, an UDP packet con=
taining simple<br>
&gt;&gt; &gt;&gt; datas should be enough to achieve this.<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; Something like this:<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; - MAC: the destination device mac address<br>
&gt;&gt; &gt;&gt; - choice: a number (can be empty)<br>
&gt;&gt; &gt;&gt; - commandLine: a full commandline (a choice or this..)<br=
>
&gt;&gt; &gt;&gt; - more? I don&#39;t know for now..<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; This option should be enabled in the grub.conf by the use=
r.<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; What do you think about? Could this be useful? Am I missi=
ng something,<br>
&gt;&gt; &gt;&gt; like a tool that does this automagically?<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; I&#39;ve read about an eth-to-serial but it&#39;s not wha=
t I want.<br>
&gt;&gt; &gt;&gt; PXE or bootp is not an option here. I don&#39;t want to m=
anage another<br>
&gt;&gt; &gt;&gt; server...<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; Thanks for your time.<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; Daniele.<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; ______________________________<u></u>_________________<br>
&gt;&gt; &gt; Grub-devel mailing list<br>
&gt;&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-=
devel@gnu.org</a><br>
&gt;&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel"=
 target=3D"_blank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel=
</a><br>
&gt;&gt; &gt;<br>
</blockquote></div>

--001a11c2dd2c0c7274050952c879--

