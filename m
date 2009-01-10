Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LLb1g-0006EW-UW
	for mharc-grub-devel@gnu.org; Sat, 10 Jan 2009 05:25:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LLb1e-0006EK-5o
	for grub-devel@gnu.org; Sat, 10 Jan 2009 05:25:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LLb1a-0006Dy-EU
	for grub-devel@gnu.org; Sat, 10 Jan 2009 05:25:05 -0500
Received: from [199.232.76.173] (port=47403 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LLb1a-0006Dv-0q
	for grub-devel@gnu.org; Sat, 10 Jan 2009 05:25:02 -0500
Received: from ctb-mesg-2-3.saix.net ([196.25.240.83]:41620)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mzt@alludra.com>) id 1LLb1Z-0004qM-87
	for grub-devel@gnu.org; Sat, 10 Jan 2009 05:25:01 -0500
Received: from localhost.localdomain (dsl-245-141-78.telkomadsl.co.za
	[41.245.141.78])
	by ctb-mesg-2-3.saix.net (Postfix) with ESMTP id A520FEDDB
	for <grub-devel@gnu.org>; Sat, 10 Jan 2009 12:25:37 +0200 (SAST)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by localhost.localdomain (8.14.1/8.14.1) with ESMTP id n0AAOhZQ004935
	for <grub-devel@gnu.org>; Sat, 10 Jan 2009 12:24:43 +0200
Received: (from apache@localhost)
	by localhost.localdomain (8.14.1/8.14.1/Submit) id n0AAOfBr004934
	for grub-devel@gnu.org; Sat, 10 Jan 2009 12:24:41 +0200
X-Authentication-Warning: localhost.localdomain: apache set sender to
	mzt@alludra.com using -f
Received: from m3.alludra.com (m3.alludra.com [10.29.0.205]) by
	dev.alludra.com (Horde MIME library) with HTTP;
	Sat, 10 Jan 2009 12:24:40 +0200
Message-ID: <20090110122440.eq8wrs2sgg8088ks@dev.alludra.com>
Date: Sat, 10 Jan 2009 12:24:40 +0200
From: Zahir Toufie <mzt@alludra.com>
To: grub-devel@gnu.org
References: <20081229122557.u5zrmrwpgk4o80ow@dev.alludra.com>
	<20081229104038.05903ec5@gibibit.com>
	<20090103163556.ekce79vqecwkskog@dev.alludra.com>
	<20090103081236.5619160d@gibibit.com>
In-Reply-To: <20090103081236.5619160d@gibibit.com>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="=_6ozdyhlscf3c"
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.6)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Problem with gfxmode=1680x1050x32 (vbeinfo not showing all
	modes)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 10 Jan 2009 10:25:06 -0000

This message is in MIME format.

--=_6ozdyhlscf3c
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Description: Plaintext Version of Message
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable



   =C2=A0 >>=C2=A0=C2=A0 1. For some reason my VESA probe only yields riesol=
utions upto
=C2=A0 >> 1400x1050x32, I am assuming it's because my BIOS only provides
=C2=A0 >> resolutions upto that depth and not 1680x1050x32. Odd though
=C2=A0 >> because X runs fine in 1680x1050x32 mode with both the radeon and
=C2=A0 >> fglrx drivers.
=C2=A0 >
=C2=A0 > That's interesting.=C2=A0 Can you try running another VBE probe pro=
gram
=C2=A0 > to list the modes as well and see if it's GRUB's fault or the
=C2=A0 > BIOS's fault? Perhaps under Linux or FreeDOS or something?

Hi there,

   I got hold of a dos vesainfo.exe =20
(ftp://ftp.inf.ethz.ch/pub/Oberon/ETHOberon/Contrib/Native/) utility =20
which I ran on my notebook and it came up with the following dump; For =20
some reason grub's vbeinfo only lists modes upto 146 whereas vesainfo =20
goes further;

   VesaInfo 2000-12-13=C2=A0 http://www.oberon.ethz.ch/native/
VESA 3.0 16384KB ATI ATOMBIOS

Mode SwtchProc Segment=C2=A0 Size=C2=A0=C2=A0 LinearFb Resolution
=C2=A0100 C000:5165 A000 RW 64K 64K F0000000 640x400x8
=C2=A0101 C000:5165 A000 RW 64K 64K F0000000 640x480x8
=C2=A0103 C000:5165 A000 RW 64K 64K F0000000 800x600x8
=C2=A0105 C000:5165 A000 RW 64K 64K F0000000 1024x768x8
=C2=A0107 C000:5165 A000 RW 64K 64K F0000000 1280x1024x8
=C2=A0111 C000:5165 A000 RW 64K 64K F0000000 640x480x16
=C2=A0114 C000:5165 A000 RW 64K 64K F0000000 800x600x16
=C2=A0117 C000:5165 A000 RW 64K 64K F0000000 1024x768x16
=C2=A011A C000:5165 A000 RW 64K 64K F0000000 1280x1024x16
=C2=A010E C000:5165 A000 RW 64K 64K F0000000 320x200x16
=C2=A0120 C000:5165 A000 RW 64K 64K F0000000 320x200x32
=C2=A0193 C000:5165 A000 RW 64K 64K F0000000 320x240x8
=C2=A0195 C000:5165 A000 RW 64K 64K F0000000 320x240x16
=C2=A0196 C000:5165 A000 RW 64K 64K F0000000 320x240x32
=C2=A01B3 C000:5165 A000 RW 64K 64K F0000000 512x384x8
=C2=A01B5 C000:5165 A000 RW 64K 64K F0000000 512x384x16
=C2=A01B6 C000:5165 A000 RW 64K 64K F0000000 512x384x32
=C2=A01C3 C000:5165 A000 RW 64K 64K F0000000 640x350x8
=C2=A01C5 C000:5165 A000 RW 64K 64K F0000000 640x350x16
=C2=A01C6 C000:5165 A000 RW 64K 64K F0000000 640x350x32
=C2=A0183 C000:5165 A000 RW 64K 64K F0000000 640x400x8
=C2=A0185 C000:5165 A000 RW 64K 64K F0000000 640x400x16
=C2=A0186 C000:5165 A000 RW 64K 64K F0000000 640x400x32
=C2=A0133 C000:5165 A000 RW 64K 64K F0000000 720x400x8
=C2=A0135 C000:5165 A000 RW 64K 64K F0000000 720x400x16
=C2=A0136 C000:5165 A000 RW 64K 64K F0000000 720x400x32
=C2=A0153 C000:5165 A000 RW 64K 64K F0000000 1152x864x8
=C2=A0155 C000:5165 A000 RW 64K 64K F0000000 1152x864x16
=C2=A0156 C000:5165 A000 RW 64K 64K F0000000 1152x864x32
=C2=A0163 C000:5165 A000 RW 64K 64K F0000000 1280x1024x8
=C2=A0165 C000:5165 A000 RW 64K 64K F0000000 1280x1024x16
=C2=A0166 C000:5165 A000 RW 64K 64K F0000000 1280x1024x32
=C2=A0121 C000:5165 A000 RW 64K 64K F0000000 640x480x32
=C2=A0122 C000:5165 A000 RW 64K 64K F0000000 800x600x32
=C2=A0123 C000:5165 A000 RW 64K 64K F0000000 1024x768x32
=C2=A0124 C000:5165 A000 RW 64K 64K F0000000 1280x1024x32
=C2=A0143 C000:5165 A000 RW 64K 64K F0000000 1400x1050x8
=C2=A0145 C000:5165 A000 RW 64K 64K F0000000 1400x1050x16
=C2=A0146 C000:5165 A000 RW 64K 64K F0000000 1400x1050x32
=C2=A0173 C000:5165 A000 RW 64K 64K F0000000 1600x1200x8
=C2=A0175 C000:5165 A000 RW 64K 64K F0000000 1600x1200x16
=C2=A0176 C000:5165 A000 RW 64K 64K F0000000 1600x1200x32
=C2=A0183 C000:5165 A000 RW 64K 64K F0000000 640x400x8
=C2=A0185 C000:5165 A000 RW 64K 64K F0000000 640x400x16
=C2=A0186 C000:5165 A000 RW 64K 64K F0000000 640x400x32
=C2=A01D3 C000:5165 A000 RW 64K 64K F0000000 1856x1392x8
=C2=A01D5 C000:5165 A000 RW 64K 64K F0000000 1856x1392x16
=C2=A01D6 C000:5165 A000 RW 64K 64K F0000000 1856x1392x32
=C2=A01E3 C000:5165 A000 RW 64K 64K F0000000 1920x1440x8
=C2=A01E5 C000:5165 A000 RW 64K 64K F0000000 1920x1440x16
=C2=A01E6 C000:5165 A000 RW 64K 64K F0000000 1920x1440x32


--=_6ozdyhlscf3c
Content-Type: text/html;
	charset=UTF-8
Content-Description: HTML Version of Message
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable


<p> =C2=A0
&gt;&gt;=C2=A0=C2=A0 1. For some reason my VESA probe only yields riesolutio=
ns upto<br
/>=C2=A0
&gt;&gt; 1400x1050x32, I am assuming it's because my BIOS only provides<br /=
>=C2=A0
&gt;&gt; resolutions upto that depth and not 1680x1050x32. Odd though<br />=
=C2=A0
&gt;&gt; because X runs fine in 1680x1050x32 mode with both the radeon and<b=
r
/>=C2=A0
&gt;&gt; fglrx drivers.<br />=C2=A0
&gt;<br />=C2=A0
&gt; That's interesting.=C2=A0 Can you try running another VBE probe program=
<br />=C2=A0
&gt; to list the modes as well and see if it's GRUB's fault or the<br />=C2=
=A0
&gt; BIOS's fault? Perhaps under Linux or FreeDOS or something?<br />
<br />
Hi there,</p><p>I got hold of a dos vesainfo.exe
(ftp://ftp.inf.ethz.ch/pub/Oberon/ETHOberon/Contrib/Native/) utility which I=
 ran
on my notebook and it came up with the following dump; For some reason grub'=
s
vbeinfo only lists modes upto 146 whereas vesainfo goes further;</p><p><font
face=3D"courier new,courier,monospace" size=3D"2">VesaInfo 2000-12-13=C2=A0
http://www.oberon.ethz.ch/native/<br />VESA 3.0 16384KB ATI ATOMBIOS<br /><b=
r
/>Mode SwtchProc Segment=C2=A0 Size=C2=A0=C2=A0 LinearFb Resolution<br />=C2=
=A0100 C000:5165
A000 RW 64K 64K F0000000 640x400x8<br />=C2=A0101 C000:5165 A000 RW 64K 64K =
F0000000
640x480x8<br />=C2=A0103 C000:5165 A000 RW 64K 64K F0000000 800x600x8<br />=
=C2=A0105
C000:5165 A000 RW 64K 64K F0000000 1024x768x8<br />=C2=A0107 C000:5165 A000 =
RW 64K
64K F0000000 1280x1024x8<br />=C2=A0111 C000:5165 A000 RW 64K 64K F0000000
640x480x16<br />=C2=A0114 C000:5165 A000 RW 64K 64K F0000000 800x600x16<br /=
>=C2=A0117
C000:5165 A000 RW 64K 64K F0000000 1024x768x16<br />=C2=A011A C000:5165 A000=
 RW 64K
64K F0000000 1280x1024x16<br />=C2=A010E C000:5165 A000 RW 64K 64K F0000000
320x200x16<br />=C2=A0120 C000:5165 A000 RW 64K 64K F0000000 320x200x32<br /=
>=C2=A0193
C000:5165 A000 RW 64K 64K F0000000 320x240x8<br />=C2=A0195 C000:5165 A000 R=
W 64K
64K F0000000 320x240x16<br />=C2=A0196 C000:5165 A000 RW 64K 64K F0000000
320x240x32<br />=C2=A01B3 C000:5165 A000 RW 64K 64K F0000000 512x384x8<br />=
=C2=A01B5
C000:5165 A000 RW 64K 64K F0000000 512x384x16<br />=C2=A01B6 C000:5165 A000 =
RW 64K
64K F0000000 512x384x32<br />=C2=A01C3 C000:5165 A000 RW 64K 64K F0000000
640x350x8<br />=C2=A01C5 C000:5165 A000 RW 64K 64K F0000000 640x350x16<br />=
=C2=A01C6
C000:5165 A000 RW 64K 64K F0000000 640x350x32<br />=C2=A0183 C000:5165 A000 =
RW 64K
64K F0000000 640x400x8<br />=C2=A0185 C000:5165 A000 RW 64K 64K F0000000
640x400x16<br />=C2=A0186 C000:5165 A000 RW 64K 64K F0000000 640x400x32<br /=
>=C2=A0133
C000:5165 A000 RW 64K 64K F0000000 720x400x8<br />=C2=A0135 C000:5165 A000 R=
W 64K
64K F0000000 720x400x16<br />=C2=A0136 C000:5165 A000 RW 64K 64K F0000000
720x400x32<br />=C2=A0153 C000:5165 A000 RW 64K 64K F0000000 1152x864x8<br /=
>=C2=A0155
C000:5165 A000 RW 64K 64K F0000000 1152x864x16<br />=C2=A0156 C000:5165 A000=
 RW 64K
64K F0000000 1152x864x32<br />=C2=A0163 C000:5165 A000 RW 64K 64K F0000000
1280x1024x8<br />=C2=A0165 C000:5165 A000 RW 64K 64K F0000000 1280x1024x16<b=
r
/>=C2=A0166 C000:5165 A000 RW 64K 64K F0000000 1280x1024x32<br />=C2=A0121 C=
000:5165
A000 RW 64K 64K F0000000 640x480x32<br />=C2=A0122 C000:5165 A000 RW 64K 64K
F0000000 800x600x32<br />=C2=A0123 C000:5165 A000 RW 64K 64K F0000000 1024x7=
68x32<br
/>=C2=A0124 C000:5165 A000 RW 64K 64K F0000000 1280x1024x32<br />=C2=A0143 C=
000:5165
A000 RW 64K 64K F0000000 1400x1050x8<br />=C2=A0145 C000:5165 A000 RW 64K 64=
K
F0000000 1400x1050x16<br />=C2=A0146 C000:5165 A000 RW 64K 64K F0000000
1400x1050x32<br />=C2=A0173 C000:5165 A000 RW 64K 64K F0000000 1600x1200x8<b=
r
/>=C2=A0175 C000:5165 A000 RW 64K 64K F0000000 1600x1200x16<br /><font
color=3D"#000000">=C2=A0176 C000:5165 A000 RW 64K 64K F0000000 1600x1200x32<=
/font><br
/>=C2=A0183 C000:5165 A000 RW 64K 64K F0000000 640x400x8<br />=C2=A0185 C000=
:5165 A000
RW 64K 64K F0000000 640x400x16<br />=C2=A0186 C000:5165 A000 RW 64K 64K F000=
0000
640x400x32<br />=C2=A01D3 C000:5165 A000 RW 64K 64K F0000000 1856x1392x8<br =
/>=C2=A01D5
C000:5165 A000 RW 64K 64K F0000000 1856x1392x16<br />=C2=A01D6 C000:5165 A00=
0 RW 64K
64K F0000000 1856x1392x32<br />=C2=A01E3 C000:5165 A000 RW 64K 64K F0000000
1920x1440x8<br />=C2=A01E5 C000:5165 A000 RW 64K 64K F0000000 1920x1440x16<b=
r
/>=C2=A01E6 C000:5165 A000 RW 64K 64K F0000000 1920x1440x32</font></p><br />

--=_6ozdyhlscf3c--


