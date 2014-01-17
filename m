Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4873-0006xQ-Pn
	for mharc-grub-devel@gnu.org; Fri, 17 Jan 2014 07:01:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51575)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dzrdmwjx@gmx.com>) id 1W486v-0006vw-Am
	for grub-devel@gnu.org; Fri, 17 Jan 2014 07:01:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dzrdmwjx@gmx.com>) id 1W486o-0002YC-14
	for grub-devel@gnu.org; Fri, 17 Jan 2014 07:01:17 -0500
Received: from mout.gmx.net ([74.208.4.201]:62379)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dzrdmwjx@gmx.com>) id 1W486n-0002Y8-PZ
	for grub-devel@gnu.org; Fri, 17 Jan 2014 07:01:09 -0500
Received: from mailout-us.gmx.com ([172.19.198.46]) by mrigmx.server.lan
	(mrigmxus001) with ESMTP (Nemesis) id 0LreDB-1VKzcH3t8v-013Lrt for
	<grub-devel@gnu.org>; Fri, 17 Jan 2014 13:01:08 +0100
Received: (qmail 26869 invoked by uid 0); 17 Jan 2014 12:01:08 -0000
Received: from 174.119.247.117 by rms-us023 with HTTP
Content-Type: multipart/alternative;
	boundary="========GMXBoundary316961389960067548623"
Date: Fri, 17 Jan 2014 07:01:07 -0500
From: "joe faith" <dzrdmwjx@gmx.com>
Message-ID: <20140117120107.316960@gmx.com>
MIME-Version: 1.0
Subject: Re: [RFC] Allow separate boot block and core.img location?
To: "The development of GNU GRUB" <grub-devel@gnu.org>
X-Flags: 0001
X-Mailer: GMX.com Web Mailer
x-registered: 0
X-GMX-UID: 1H6rcrQa3zOlOnh9+n8hc+J+IGRvbwAd
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 74.208.4.201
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
X-List-Received-Date: Fri, 17 Jan 2014 12:01:24 -0000

--========GMXBoundary316961389960067548623
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

----- Original Message -----
From: Chris Murphy
Sent: 01/16/14 11:55 PM
To: The development of GNU GRUB
Subject: Re: [RFC] Allow separate boot block and core.img location?

I must be having a problem counting:

1. GRUB
2. unencrypted "boot" for Windows/Truecrypt
3. Truecrypt encrypted "primary" for Windows
4. extended

Chris Murphy
Everyone else may not necessaily have the same requirements as you.
Some of us might want to have a separate partition for data or even additional OSs.
Also, I think I mentioned earlier that TrueCrypt FDE doesn't allow extended/logical partitions (with XP).
How about:
1. Unencrypted boot
2. Windows XP (truecrypt)
3. Windows 7 (truecrypt)
4. Linux root

--========GMXBoundary316961389960067548623
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<span style=3D'font-family:Verdana'><span style=3D'font-size:12px'>=C2=A0<b=
lockquote style=3D"border-left: 1px solid #CCC; padding-left: 5px; margin-l=
eft: 5px; margin-bottom: 0px; margin-top: 0px; margin-right: 0px;" type=3D"=
cite"><p style=3D"margin:0px; padding:0px;" ><span style=3D"font-family:Ver=
dana"><span style=3D"font-size:12px">----- Original Message -----</span></s=
pan></p><p style=3D"margin:0px; padding:0px;" ><span style=3D"font-family:V=
erdana"><span style=3D"font-size:12px">From: Chris Murphy</span></span></p>=
<p style=3D"margin:0px; padding:0px;" ><span style=3D"font-family:Verdana">=
<span style=3D"font-size:12px">Sent: 01/16/14 11:55 PM</span></span></p><p =
style=3D"margin:0px; padding:0px;" ><span style=3D"font-family:Verdana"><sp=
an style=3D"font-size:12px">To: The development of GNU GRUB</span></span></=
p><p style=3D"margin:0px; padding:0px;" ><span style=3D"font-family:Verdana=
"><span style=3D"font-size:12px">Subject: Re: [RFC] Allow separate boot blo=
ck and core.img location?</span></span></p>=C2=A0<div>I must be having a pr=
oblem counting:<div>=C2=A0</div><div>1. GRUB</div><div>2. unencrypted "boot=
" for Windows/Truecrypt</div><div>3. Truecrypt encrypted "primary" for Wind=
ows</div><div>4. extended</div><div>=C2=A0</div><div>=C2=A0</div><div>Chris=
 Murphy</div></div></blockquote><p style=3D"margin:0px; padding:0px;" >=C2=
=A0</p><p style=3D"margin:0px; padding:0px;" >Everyone else may not necessa=
ily have the same requirements as you.</p><p style=3D"margin:0px; padding:0=
px;" >Some of us might want to have a separate partition for data or even a=
dditional OSs.</p><p style=3D"margin:0px; padding:0px;" >Also, I think I me=
ntioned earlier that TrueCrypt FDE doesn't allow extended/logical partition=
s (with XP).</p><p style=3D"margin:0px; padding:0px;" >=C2=A0</p><p style=
=3D"margin:0px; padding:0px;" >How about:</p><p style=3D"margin:0px; paddin=
g:0px;" >1. Unencrypted boot</p><p style=3D"margin:0px; padding:0px;" >2. W=
indows XP (truecrypt)</p><p style=3D"margin:0px; padding:0px;" >3. Windows =
7 (truecrypt)</p><p style=3D"margin:0px; padding:0px;" >4. Linux root</p><p=
 style=3D"margin:0px; padding:0px;" >=C2=A0</p></span></span>

--========GMXBoundary316961389960067548623--

