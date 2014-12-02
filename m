Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XvqDd-0007Dk-M2
	for mharc-grub-devel@gnu.org; Tue, 02 Dec 2014 11:22:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60364)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XvqDT-0007Ai-W3
	for grub-devel@gnu.org; Tue, 02 Dec 2014 11:22:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XvqDL-0004wz-L7
	for grub-devel@gnu.org; Tue, 02 Dec 2014 11:22:19 -0500
Received: from mail-yh0-f47.google.com ([209.85.213.47]:47940)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XvqDL-0004wi-Gv
	for grub-devel@gnu.org; Tue, 02 Dec 2014 11:22:11 -0500
Received: by mail-yh0-f47.google.com with SMTP id f73so6145928yha.6
	for <grub-devel@gnu.org>; Tue, 02 Dec 2014 08:22:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=mime-version:references:from:date:message-id:subject:to
	:content-type;
	bh=oSSMLaB22PeY131GsueZjWaNsrxwoK6ZmnlC1U7eUJY=;
	b=hDeUEAm7lNna72w3z4+kvCHF1hvOZI0Djh9Y8+NRQrcRvv0onZH1pBlc7lsg/7qtTr
	QTHevlEd1IRJTXNwqKH1GGYy6sxGv4PlbDQMtlEuuF5iKX5UIsmAYm1P7y2tViQel8C3
	CgTQ1G938OlyKqzF2vMHcLZCOBe7z9rYwv/fOzCcCDRfokCierR1qy8ym5RgxI+i2oIg
	PTmAQc5tV+7EsnKHNAjrveNnMZVEf+2Uxkm5bGFxqgGr2Db96y5yV5ml37e20CW1K2oY
	vROztAMpVxP4hu1OzvYzjpyAf452VAfJAaoYW5fYP5sANuIi6+PW9N+1aoe57buNS0/c
	PsiQ==
X-Received: by 10.236.1.228 with SMTP id 64mr67542224yhd.51.1417537330021;
	Tue, 02 Dec 2014 08:22:10 -0800 (PST)
MIME-Version: 1.0
References: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
From: Brugnara Daniele <daniele@brugnara.me>
Date: Tue, 02 Dec 2014 16:22:09 +0000
Message-ID: <CAODAU+rMwEDi8w9M0GWEs9gf41hWrFSQsqYmv1LW-hON-xdQdg@mail.gmail.com>
Subject: Autopilot, a module for remotely doing things
To: Brugnara Daniele <daniele@brugnara.me>, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=089e0112cec203102305093e2104
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.213.47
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
X-List-Received-Date: Tue, 02 Dec 2014 16:22:25 -0000

--089e0112cec203102305093e2104
Content-Type: text/plain; charset=ISO-8859-1

Here I am again.. I'm studying grub code and thinking about this feature we
are talking about.
A funny name could be "autopilot". I'm thinking this about a big container
where to put more than a "pilot".

Let's see how my mind though this:

AUTOPILOT.mod
|
|____> UDP
|
|____> HTTP Server
|
|____> HTTP Client
|
|____> Serial

Each pilot will do the very same thing: receive/read a small cfg file and
GRUB will do what it must to do.

For a first release, it should be enough to pass:

choice=1

or

choice=Windows 7 (64 bit)

*Why two HTTP?*

It's just an idea. We can think GRUB as a web service that allows it self
being called from any application:

POST grub.local:8080/api/autopilot [!DATA!]

or see GRUB as a client that asks for a file to a centralized server:

http://givemethatfile.please/aa:bb:cc:dd:ee:ff

*Security*

This is a very important thing. Any suggestion will be very appreciated.

*Pilots*

The first release, can have only one pilot. There's no need to develop all
4 and more important, this four are not a final decision. Let's talk about
this.

*GRUB.cfg*

All informations about this module can be stored into grub.cfg or better, a
specific autopilot.cfg but I do not want to add too much complexity.

I'm thinking something about:

[autopilot]
pilots_engaged = UDP[, HTTPSERVER[, SERIAL]]

UDP.port = 1664
HTTPSERVER.port = 8080
SERIAL.port = /dev/ttyUSB0
SERIAL.conf = 57600 8N1
[...]


As always, let's talk about this :)

Daniele.


On Sat Nov 29 2014 at 2:07:31 AM Brugnara Daniele <daniele@brugnara.me>
wrote:

> Hi all.
>
> I'm thinking about a system that boots with a wol packet. Who sends this
> packet in 99% of cases, is far away from that computer and it could be
> useful to boot into a different system instead of the default one. (please
> keep in mind that changing the default option in grub is not a option for
> this specific use case)
>
> If a wol can be delivered successfully, an UDP packet containing simple
> datas should be enough to achieve this.
>
> Something like this:
>
> - MAC: the destination device mac address
> - choice: a number (can be empty)
> - commandLine: a full commandline (a choice or this..)
> - more? I don't know for now..
>
> This option should be enabled in the grub.conf by the user.
>
> What do you think about? Could this be useful? Am I missing something,
> like a tool that does this automagically?
>
> I've read about an eth-to-serial but it's not what I want.
> PXE or bootp is not an option here. I don't want to manage another
> server...
>
> Thanks for your time.
>
> Daniele.
>
>

--089e0112cec203102305093e2104
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Here I am again.. I&#39;m studying grub code and thinking about this featur=
e we are talking about.<div>A funny name could be &quot;autopilot&quot;. I&=
#39;m thinking this about a big container where to put more than a &quot;pi=
lot&quot;.</div><div><br></div><div>Let&#39;s see how my mind though this:<=
/div><div><br></div><div>AUTOPILOT.mod</div><div>|</div><div>|____&gt; UDP<=
/div><div>|</div><div>|____&gt; HTTP Server</div><div>|</div><div>|____&gt;=
 HTTP Client</div><div>|</div><div>|____&gt; Serial</div><div><br></div><di=
v>Each pilot will do the very same thing: receive/read a small cfg file and=
 GRUB will do what it must to do.</div><div><br></div><div>For a first rele=
ase, it should be enough to pass:</div><div><br></div><div>choice=3D1</div>=
<div><br></div><div>or</div><div><br></div><div>choice=3DWindows 7 (64 bit)=
</div><div><br></div><div><b>Why two HTTP?</b></div><div><b><br></b></div><=
div>It&#39;s just an idea. We can think GRUB as a web service that allows i=
t self being called from any application:</div><div><br></div><div>POST gru=
b.local:8080/api/autopilot [!DATA!]</div><div><br></div><div>or see GRUB as=
 a client that asks for a file to a centralized server:=A0</div><div><br></=
div><div><a href=3D"http://givemethatfile.please/aa:bb:cc:dd:ee:ff">http://=
givemethatfile.please/aa:bb:cc:dd:ee:ff</a></div><div><br></div><div><b>Sec=
urity</b></div><div><b><br></b></div><div>This is a very important thing. A=
ny suggestion will be very appreciated.</div><div><br></div><div><b>Pilots<=
/b></div><div><br></div><div>The first release, can have only one pilot. Th=
ere&#39;s no need to develop all 4 and more important, this four are not a =
final decision. Let&#39;s talk about this.<br><br><b>GRUB.cfg</b></div><div=
><br></div><div>All informations about this module can be stored into grub.=
cfg or better, a specific autopilot.cfg but I do not want to add too much c=
omplexity.=A0</div><div><br></div><div>I&#39;m thinking something about:</d=
iv><div><br></div><div>[autopilot]</div><div>pilots_engaged =3D UDP[, HTTPS=
ERVER[, SERIAL]]</div><div><br></div><div>UDP.port =3D 1664</div><div>HTTPS=
ERVER.port =3D 8080</div><div>SERIAL.port =3D /dev/ttyUSB0</div><div>SERIAL=
.conf =3D 57600 8N1</div><div>[...]<br><br><br>As always, let&#39;s talk ab=
out this :)</div><div><br></div><div>Daniele.<br><br><br><div class=3D"gmai=
l_quote">On Sat Nov 29 2014 at 2:07:31 AM Brugnara Daniele &lt;<a href=3D"m=
ailto:daniele@brugnara.me">daniele@brugnara.me</a>&gt; wrote:<br><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">Hi all.<div><br></div><div>I&#39;m thinking about a sy=
stem that boots with a wol packet. Who sends this packet in 99% of cases, i=
s far away from that computer and it could be useful to boot into a differe=
nt system instead of the default one. (please keep in mind that changing th=
e default option in grub is not a option for this specific use case)</div><=
div><br></div><div>If a wol can be delivered successfully, an UDP packet co=
ntaining simple datas should be enough to achieve this.</div><div><br></div=
><div>Something like this:</div><div><br></div><div>- MAC: the destination =
device mac address</div><div>- choice: a number (can be empty)</div><div>- =
commandLine: a full commandline (a choice or this..)</div><div>- more? I do=
n&#39;t know for now..</div><div><br></div><div>This option should be enabl=
ed in the grub.conf by the user.</div><div><br></div><div>What do you think=
 about? Could this be useful? Am I missing something, like a tool that does=
 this automagically?</div><div><br></div><div>I&#39;ve read about an eth-to=
-serial but it&#39;s not what I want.</div><div>PXE or bootp is not an opti=
on here. I don&#39;t want to manage another server...=A0</div><div><br></di=
v><div>Thanks for your time.</div><div><br></div><div>Daniele.</div><div><b=
r></div></blockquote></div></div>

--089e0112cec203102305093e2104--

