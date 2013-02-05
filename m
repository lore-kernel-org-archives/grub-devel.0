Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U2b1x-00061X-Mw
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2013 00:25:17 -0500
Received: from eggs.gnu.org ([208.118.235.92]:39006)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U2b1q-0005yU-U1
	for grub-devel@gnu.org; Tue, 05 Feb 2013 00:25:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U2b1l-0006BS-GU
	for grub-devel@gnu.org; Tue, 05 Feb 2013 00:25:10 -0500
Received: from mail-lb0-f170.google.com ([209.85.217.170]:35902)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U2aLW-0003KY-6r
	for grub-devel@gnu.org; Mon, 04 Feb 2013 23:41:26 -0500
Received: by mail-lb0-f170.google.com with SMTP id ge1so7317511lbb.1
	for <grub-devel@gnu.org>; Mon, 04 Feb 2013 20:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:mime-version:sender:from:date:x-google-sender-auth
	:message-id:subject:to:content-type;
	bh=sn4ktERaMKHr2XQN8YKh9zMNv+6WQMMU46Fjs776akA=;
	b=Bda/zgSNS5/N1vCOOgXJ26o3i4kH8Abq+TRLVVJgtFqvQZMJSwViTs1eRtClO+ne9n
	6Rk3puI5LRkXJUkpupHAyxwW+nnpq0WUldfq+Uby9aYyceq3+ML3PkzXqnXJ9gMnix9f
	0kzLTLcNbH4989irdr0vMBXvOn9BJtA1NdzxnjR9fColbf4/D9tzMUDutD+JLpcIhTSu
	b91G18G2qQ3Gzc1MxN5ZxOl/bRTdsWoU2+ZlRvEzg2n3B9JX5rqE8Ldc8q08UDSh++WG
	6o447Qb6j05NnH2m2mSfs0TG5rfllKppVXN94CVOjwDzXcGdZKtbmkQy2v0lLIVEVJ/Q
	JVEA==
X-Received: by 10.152.144.130 with SMTP id sm2mr21540828lab.49.1360038943176; 
	Mon, 04 Feb 2013 20:35:43 -0800 (PST)
MIME-Version: 1.0
Sender: djringjr@gmail.com
Received: by 10.114.69.47 with HTTP; Mon, 4 Feb 2013 20:35:02 -0800 (PST)
From: "D.J.J. Ring, Jr." <n1ea@arrl.net>
Date: Mon, 4 Feb 2013 23:35:02 -0500
X-Google-Sender-Auth: CIO1NW7nePFbfP7R2kPicMtvc5o
Message-ID: <CADO5Rbh-=WhzRaJ3kX8KPNcoOwQDnWQ-9vUykOPYPYmRn9b55w@mail.gmail.com>
Subject: Console Resolution with GRUB2
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=e89a8f2348a916b8a804d4f2beaa
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.170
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
X-List-Received-Date: Tue, 05 Feb 2013 05:25:15 -0000

--e89a8f2348a916b8a804d4f2beaa
Content-Type: text/plain; charset=UTF-8

Hello everyone,

I thought I'd post here as my post is not exactly help, but that also will
be welcome.

Prior to GRUB2 it was quite easy to change virtual console resolution.

There are some of us who still use console without  X windows.  One such
group is older persons who cannot see at anything except 640x480 resolution.

Those of us who are developing www.vinuxproject.org have a nice Debian
version (Vinux 2.0) that is CLI only and has a nice 640x480 screen.

I have tried some of the examples I have found on the Internet and they all
worked until recently.

But couldn't the boot command just be modified to be what it was once in
GRUB?  it was so simple to modify then update grub and the user had a
bigger size font.

Also could someone tell me now what I must do in the current version of
grub2 to get 640x480 resolution kept when the OS boots?

Thanks for any responses I will receive.

David J. Ring, Jr., N1EA <http://www.qsl.net/n1ea/>  Radio-Officers
Group<http://groups.google.com/group/radio-officers?hl=en>-- Join
CW email list <http://mailman.qth.net/mailman/listinfo/cw%20> -- Historic
Morse Recordings <http://tiny.cc/n1ea>
*Gopher Hole:*  gopher://sdf.org/1/users/djringjr/ (native or with
Firefox's Overbite extension) or via http to gopher
gateway<http://gopher.floodgap.com/gopher/gw?gopher://sdf.org/1/users/djringjr/>
*C**hat* Skype: djringjr MSN: djringjr@msn.com AIM: N1EA icq: 27380609

=30=

--e89a8f2348a916b8a804d4f2beaa
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello everyone,<br><br>I thought I&#39;d post here as my post is not exactl=
y help, but that also will be welcome.<br><br>Prior to GRUB2 it was quite e=
asy to change virtual console resolution.<br><br>There are some of us who s=
till use console without=C2=A0 X windows.=C2=A0 One such group is older per=
sons who cannot see at anything except 640x480 resolution.<br>

<br>Those of us who are developing <a href=3D"http://www.vinuxproject.org">=
www.vinuxproject.org</a> have a nice Debian version (Vinux 2.0) that is CLI=
 only and has a nice 640x480 screen.<br><br>I have tried some of the exampl=
es I have found on the Internet and they all worked until recently.<br>

<br>But couldn&#39;t the boot command just be modified to be what it was on=
ce in GRUB?=C2=A0 it was so simple to modify then update grub and the user =
had a bigger size font.<br><br>Also could someone tell me now what I must d=
o in the current version of grub2 to get 640x480 resolution kept when the O=
S boots?<br>

<br>Thanks for any responses I will receive.<br><br clear=3D"all"><div><div=
>


<div dir=3D"ltr" style=3D"color:rgb(0,0,0);padding:10px 0pt 5px;font-family=
:arial,sans-serif;font-size:13.3px">David J. Ring, Jr., <span><a href=3D"ht=
tp://www.qsl.net/n1ea/" target=3D"_blank">N1EA</a>=C2=A0=C2=A0</span><a hre=
f=3D"http://groups.google.com/group/radio-officers?hl=3Den" style=3D"color:=
rgb(0,0,0)" target=3D"_blank">Radio-Officers Group</a> -- <a href=3D"http:/=
/mailman.qth.net/mailman/listinfo/cw%20" target=3D"_blank">Join CW email li=
st</a> --=C2=A0<a href=3D"http://tiny.cc/n1ea" target=3D"_blank">Historic M=
orse Recordings</a><font face=3D"arial, sans-serif">=C2=A0</font></div>

<div dir=3D"ltr" style=3D"color:rgb(0,0,0);padding:10px 0pt 5px;font-family=
:arial,sans-serif;font-size:13.3px"><font style=3D"font-size:13.3px" face=
=3D"arial, sans-serif"><b>Gopher Hole:</b> =C2=A0gopher://</font><a href=3D=
"gopher://sdf.org/1/users/djringjr/" style=3D"font-size:13.3px;color:rgb(0,=
0,0)" target=3D"_blank">sdf.org/1/users/djringjr/</a><font style=3D"font-si=
ze:13.3px" face=3D"arial, sans-serif">=C2=A0(native or with Firefox&#39;s O=
verbite=C2=A0</font><font style=3D"font-size:13.3px" face=3D"arial, sans-se=
rif">extension</font><font style=3D"font-size:13.3px" face=3D"arial, sans-s=
erif">) </font><span style=3D"font-size:13.3px">or via <a href=3D"http://go=
pher.floodgap.com/gopher/gw?gopher://sdf.org/1/users/djringjr/" target=3D"_=
blank">http to gopher gateway</a></span></div>

<div style=3D"color:rgb(0,0,0)"><span style=3D"font-family:arial,sans-serif=
;font-size:13.3px"><b>C</b></span><span style=3D"font-family:arial,sans-ser=
if;font-size:13.3px"><b>hat</b>  </span><font><img src=3D"http://www.images=
.wisestamp.com/skype.png" alt=3D"" style=3D"font-family:arial,sans-serif;fo=
nt-size:13.3px;vertical-align:middle;padding-right:5px" height=3D"16" width=
=3D"16"></font><font style=3D"font-family:arial,sans-serif;font-weight:bold=
;font-size:9pt">Skype</font><font style=3D"color:gray;font-family:arial,san=
s-serif;font-weight:bold;font-size:9pt">: </font><font style=3D"font-family=
:arial,sans-serif;font-size:13.3px;vertical-align:middle">djringjr</font><s=
pan style=3D"font-family:arial,sans-serif;font-size:13.3px">  </span><font>=
<img src=3D"http://www.images.wisestamp.com/msn.png" alt=3D"" style=3D"font=
-family:arial,sans-serif;font-size:13.3px;vertical-align:middle;padding-rig=
ht:5px" height=3D"16" width=3D"16"></font><font style=3D"font-family:arial,=
sans-serif;font-weight:bold;font-size:9pt"><span style=3D"background-color:=
rgb(255,255,255)">MSN</span><font color=3D"#808080">: </font></font><font s=
tyle=3D"font-family:arial,sans-serif;font-size:13.3px;vertical-align:middle=
"><a href=3D"mailto:djringjr@msn.com" target=3D"_blank">djringjr@msn.com</a=
></font><span style=3D"font-family:arial,sans-serif;font-size:13.3px">  </s=
pan><font><img src=3D"http://www.images.wisestamp.com/aim.png" alt=3D"" sty=
le=3D"font-family:arial,sans-serif;font-size:13.3px;vertical-align:middle;p=
adding-right:5px" height=3D"16" width=3D"16"></font><font style=3D"font-fam=
ily:arial,sans-serif;font-weight:bold;font-size:9pt"><span style=3D"backgro=
und-color:rgb(255,255,255)">AIM</span><font color=3D"#808080">: </font></fo=
nt><font style=3D"font-family:arial,sans-serif;font-size:13.3px;vertical-al=
ign:middle">N1EA</font><span style=3D"font-family:arial,sans-serif;font-siz=
e:13.3px">  </span><font><img src=3D"http://www.images.wisestamp.com/icq.pn=
g" alt=3D"" style=3D"font-family:arial,sans-serif;font-size:13.3px;vertical=
-align:middle;padding-right:5px" height=3D"16" width=3D"16"></font><font st=
yle=3D"font-family:arial,sans-serif;font-weight:bold;font-size:9pt">icq</fo=
nt><font style=3D"color:gray;font-family:arial,sans-serif;font-weight:bold;=
font-size:9pt">: </font><font style=3D"font-family:arial,sans-serif;font-si=
ze:13.3px;vertical-align:middle">27380609<br>

<br></font></div></div><div style=3D"font-size:13.3px;padding-bottom:5px"><=
span style=3D"font-size:13.3px">=3D30=3D</span></div></div>

--e89a8f2348a916b8a804d4f2beaa--

