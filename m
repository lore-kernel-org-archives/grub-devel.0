Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtgVQ-0002tt-Hd
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 11:31:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39332)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joefresh@gmx.us>) id 1VtgVI-0002rC-Oh
	for grub-devel@gnu.org; Thu, 19 Dec 2013 11:31:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joefresh@gmx.us>) id 1VtgVC-0001A2-Pm
	for grub-devel@gnu.org; Thu, 19 Dec 2013 11:31:16 -0500
Received: from mout.gmx.net ([74.208.4.200]:55734)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joefresh@gmx.us>) id 1VtgVC-00019y-JX
	for grub-devel@gnu.org; Thu, 19 Dec 2013 11:31:10 -0500
Received: from mailout-us.gmx.com ([172.19.198.45]) by mrigmx.server.lan
	(mrigmxus001) with ESMTP (Nemesis) id 0LjZi0-1VMoej29lI-00bbWS for
	<grub-devel@gnu.org>; Thu, 19 Dec 2013 17:31:09 +0100
Received: (qmail 5969 invoked by uid 0); 19 Dec 2013 16:31:09 -0000
Received: from 174.119.247.117 by rms-us004 with HTTP
Content-Type: multipart/alternative;
	boundary="========GMXBoundary94131387470667671507"
Date: Thu, 19 Dec 2013 11:31:07 -0500
From: "joe fresh" <dzrdmwjx@gmx.com>
Message-ID: <20131219163107.94130@gmx.com>
MIME-Version: 1.0
Subject: Re: [RFC] Allow separate boot block and core.img location?
To: "The development of GNU GRUB" <grub-devel@gnu.org>
X-Flags: 0001
X-Mailer: GMX.com Web Mailer
x-registered: 0
X-GMX-UID: HHrBcqFF3zOlOnh9+n8h6Vp+IGRvb4A+
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 74.208.4.200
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
X-List-Received-Date: Thu, 19 Dec 2013 16:31:22 -0000

--========GMXBoundary94131387470667671507
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

sda1 was just an example taken from the original request:grub-install --boot-block-location=/dev/sda1 --core-img-location=/dev/sda The intent there was to install the boot block (boot.img) into the first sector of sda1, which is what my suggested workaround would have done as well.
Also, if sda1 happens to be a fat or ntfs volume, this would need to be tweaked to ensure that the critical volume parameters are preserved.
The assumption in both cases is that the user knows what they are doing...

Cheers!
----- Original Message -----
From: Lennart Sorensen
Sent: 12/19/13 09:34 AM
To: The development of GNU GRUB
Subject: Re: [RFC] Allow separate boot block and core.img location?

On Thu, Dec 19, 2013 at 05:28:16AM -0500, joe fresh wrote: > Isn't this as simple as: > > grub-install /dev/sda > dd if=/dev/sda of=/dev/sda1 bs=512 count=1 > followed by restoring DOS MBR... ? sda1 might not like having it's first sector overwritten. -- Len Sorensen _______________________________________________ Grub-devel mailing list Grub-devel@gnu.org https://lists.gnu.org/mailman/listinfo/grub-devel

--========GMXBoundary94131387470667671507
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<span style=3D'font-family:Verdana'><span style=3D'font-size:12px'>sda1 was=
 just an example taken from the original request:<pre style=3D"white-space:=
 pre-wrap; word-wrap: break-word; font-size:11;pre"><span style=3D"font-fam=
ily:Verdana"><span style=3D"font-size:12px">grub-install --boot-block-locat=
ion=3D/dev/sda1 --core-img-location=3D/dev/sda </span></span></pre>The inte=
nt there was to install the boot block (boot.img) into the first sector of =
sda1, which is what my suggested workaround would have done as well.<br />A=
lso, if sda1 happens to be a fat or ntfs volume, this would need to be twea=
ked to ensure that the critical volume parameters are preserved.<br />The a=
ssumption in both cases is that the user knows what they are doing...<br />=
<br />Cheers!<p style=3D"margin:0px; padding:0px;" >=C2=A0</p><blockquote s=
tyle=3D"border-left: 1px solid #CCC; padding-left: 5px; margin-left: 5px; m=
argin-bottom: 0px; margin-top: 0px; margin-right: 0px;" type=3D"cite"><p st=
yle=3D"margin:0px; padding:0px;" ><span style=3D"font-family:Verdana"><span=
 style=3D"font-size:12px">----- Original Message -----</span></span></p><p =
style=3D"margin:0px; padding:0px;" ><span style=3D"font-family:Verdana"><sp=
an style=3D"font-size:12px">From: Lennart Sorensen</span></span></p><p styl=
e=3D"margin:0px; padding:0px;" ><span style=3D"font-family:Verdana"><span s=
tyle=3D"font-size:12px">Sent: 12/19/13 09:34 AM</span></span></p><p style=
=3D"margin:0px; padding:0px;" ><span style=3D"font-family:Verdana"><span st=
yle=3D"font-size:12px">To: The development of GNU GRUB</span></span></p><p =
style=3D"margin:0px; padding:0px;" ><span style=3D"font-family:Verdana"><sp=
an style=3D"font-size:12px">Subject: Re: [RFC] Allow separate boot block an=
d core.img location?</span></span></p>=C2=A0<div><div><pre style=3D"white-s=
pace: pre-wrap; word-wrap: break-word; font-size:11;pre">On Thu, Dec 19, 20=
13 at 05:28:16AM -0500, joe fresh wrote:=20
&gt; Isn't this as simple as:=20
&gt;=20
&gt; grub-install /dev/sda=20
&gt; dd if=3D/dev/sda of=3D/dev/sda1 bs=3D512 count=3D1=20
&gt; followed by restoring DOS MBR... ?=20

sda1 might not like having it's first sector overwritten.=20

--=20
Len Sorensen=20

_______________________________________________=20
Grub-devel mailing list=20
Grub-devel@gnu.org=20
https://lists.gnu.org/mailman/listinfo/grub-devel</pre></div></div></blockq=
uote><p style=3D"margin:0px; padding:0px;" >=C2=A0</p><p style=3D"margin:0p=
x; padding:0px;" >&nbsp;</p><br /><span id=3D"editor_signature"><span style=
=3D"font-family:Verdana; font-size:12px">&nbsp;</span></span></span></span>

--========GMXBoundary94131387470667671507--

