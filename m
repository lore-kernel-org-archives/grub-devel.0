Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ksbsx-00083y-2l
	for mharc-grub-devel@gnu.org; Wed, 22 Oct 2008 07:28:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ksbsu-00083g-Ry
	for grub-devel@gnu.org; Wed, 22 Oct 2008 07:28:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ksbsr-00083T-UY
	for grub-devel@gnu.org; Wed, 22 Oct 2008 07:28:15 -0400
Received: from [199.232.76.173] (port=47651 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ksbsr-00083H-Ln
	for grub-devel@gnu.org; Wed, 22 Oct 2008 07:28:13 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:20291)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jjscampos@gmail.com>) id 1Ksbsp-0007wL-7U
	for grub-devel@gnu.org; Wed, 22 Oct 2008 07:28:14 -0400
Received: by fg-out-1718.google.com with SMTP id l26so313927fgb.30
	for <grub-devel@gnu.org>; Wed, 22 Oct 2008 04:28:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:to:subject:date
	:message-id:mime-version:content-type:x-mailer:thread-index
	:content-language;
	bh=azA02aihz43DCxddr6iX26LHStDg+ZmnR1T/KAomlsc=;
	b=pKB9t4JmPRkWctrurajBsVUoG6S4VSNaSvmCWjd8CCcruJdXaBQczrSVTGj8JnLjjD
	O86PRxhXgTtrtcmAsVW5wdRnlKkkm5QVB8BRVBlKnBb9c9fGZXiTVc2xfy3ehweDW1oU
	4vN5yw9qE74tfagPrG1ei3DmCvMGA71h6aA0Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:to:subject:date:message-id:mime-version:content-type:x-mailer
	:thread-index:content-language;
	b=OkDq0lYK+n5a9d71VVUL1MVmFKii63mqafD5tTL0LoP2Iavr5fvkgqHJQW9BV6ObCK
	j6Aq2Ure35dDVwvudIUG3LLl2849zvDKN37sQLxgog3mg3jdD0i4CEWV3PSKydf7VeAE
	7d9xPHWzaI1o7GU8pYUUZoI4qgsHIlNdzVmTk=
Received: by 10.86.82.6 with SMTP id f6mr835029fgb.66.1224674885606;
	Wed, 22 Oct 2008 04:28:05 -0700 (PDT)
Received: from posto1e113 (fw-priv.eseig.wan.ipp.pt [193.136.56.222])
	by mx.google.com with ESMTPS id d6sm13887893fga.2.2008.10.22.04.28.03
	(version=SSLv3 cipher=RC4-MD5); Wed, 22 Oct 2008 04:28:04 -0700 (PDT)
From: =?iso-8859-1?Q?Jos=E9_Campos?= <jjscampos@gmail.com>
To: <grub-devel@gnu.org>
Date: Wed, 22 Oct 2008 12:34:24 +0100
Message-ID: <002a01c9343a$241456b0$6c3d0410$@com>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_002B_01C93442.85D8BEB0"
X-Mailer: Microsoft Office Outlook 12.0
Thread-Index: Ack0OiHfAOROlkzdQIKrZZg2UPUMNA==
Content-Language: pt
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub2 background_image difficulty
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
X-List-Received-Date: Wed, 22 Oct 2008 11:28:17 -0000

Esta é uma mensagem com várias partes no formato MIME.

------=_NextPart_000_002B_01C93442.85D8BEB0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

I have both windows and linux(fedora core8) installed on.


I have also installed grub2(v1.96, source compiled by me) as the boot
loader.
        =20

I just can=92t load any image as background as you can see on grub.cfg
bellow(perhaps some non necessary commands).

Images are on partition(sda3) within images directory,  the .mod files =
and
grub.cfg are as well on the sda3.

################################

set default=3D0
set timeout=3D5

insmod linux
insmod terminal
insmod boot

insmod gfxterm
insmod vbe
insmod vga
set gfxmode=3D640x480
insmod png

set root=3D(hd0,3)
if background_image /grub/images/ESEIG.png ; then
   set menu_color_normal=3Dwhite/black
   set menu_color_highlight=3Dwhite/green
else
   set menu_color_normal=3Dred/black
   set menu_color_highlight=3Dred/green
fi

terminal gfxterm

menuentry "GNU/Linux, linux 2.6.25-14.fc9.i686" {
   linux (hd0,3)/vmlinuz-2.6.25-14.fc9.i686 root=3D/dev/sda5 ro=20
   initrd (hd0,3)/initrd-2.6.25-14.fc9.i686.img
}
menuentry "Windows XP Proffessional" {
   set root=3D(hd0,1)
   chainloader +1
}

################################

=20

Appreciate any help

=20

Jose Campos

=20

=20


------=_NextPart_000_002B_01C93442.85D8BEB0
Content-Type: text/html;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" =
xmlns:o=3D"urn:schemas-microsoft-com:office:office" =
xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" =
xmlns=3D"http://www.w3.org/TR/REC-html40">

<head>
<meta http-equiv=3DContent-Type content=3D"text/html; =
charset=3Diso-8859-1">
<meta name=3DGenerator content=3D"Microsoft Word 12 (filtered medium)">
<style>
<!--
 /* Font Definitions */
 @font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:Verdana;
	panose-1:2 11 6 4 3 5 4 4 2 4;}
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri","sans-serif";}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:blue;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:purple;
	text-decoration:underline;}
span.EstiloCorreioElectrnico17
	{mso-style-type:personal-compose;
	font-family:"Calibri","sans-serif";
	color:windowtext;}
span.apple-style-span
	{mso-style-name:apple-style-span;}
span.apple-converted-space
	{mso-style-name:apple-converted-space;}
.MsoChpDefault
	{mso-style-type:export-only;}
@page Section1
	{size:612.0pt 792.0pt;
	margin:70.85pt 3.0cm 70.85pt 3.0cm;}
div.Section1
	{page:Section1;}
-->
</style>
<!--[if gte mso 9]><xml>
 <o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
 <o:shapelayout v:ext=3D"edit">
  <o:idmap v:ext=3D"edit" data=3D"1" />
 </o:shapelayout></xml><![endif]-->
</head>

<body lang=3DPT link=3Dblue vlink=3Dpurple>

<div class=3DSection1>

<p class=3DMsoNormal><span lang=3DEN-US>I have both</span><span
class=3Dapple-style-span><span lang=3DEN-US =
style=3D'font-size:10.0pt;font-family:
"Verdana","sans-serif";color:black'> windows and linux(fedora core8) =
installed
on.<o:p></o:p></span></span></p>

<p class=3DMsoNormal style=3D'margin-left:35.4pt'><span lang=3DEN-US
style=3D'font-size:10.0pt;font-family:"Verdana","sans-serif";color:black'=
><br>
<span class=3Dapple-style-span>I have also installed grub2(v1.96, source =
compiled
by me) as the boot loader.</span><br>
<span =
class=3Dapple-style-span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
 <o:p></o:p></span></span></p>

<p class=3DMsoNormal style=3D'text-indent:35.4pt'><span =
class=3Dapple-style-span><span
lang=3DEN-US =
style=3D'font-size:10.0pt;font-family:"Verdana","sans-serif";
color:black'>I just can&#8217;t load any image as background as you can =
see on
grub.cfg bellow(perhaps some non necessary =
commands).<o:p></o:p></span></span></p>

<p class=3DMsoNormal style=3D'text-indent:35.4pt'><span =
class=3Dapple-style-span><span
lang=3DEN-US =
style=3D'font-size:10.0pt;font-family:"Verdana","sans-serif";
color:black'>Images are on partition(sda3) within images directory, =
=A0the .mod
files and grub.cfg are as well on the sda3.</span></span><span =
lang=3DEN-US
style=3D'font-size:10.0pt;font-family:"Verdana","sans-serif";color:black'=
><br>
<br>
<span =
class=3Dapple-style-span>################################</span><br>
<br>
<span class=3Dapple-style-span>set default=3D0</span><br>
<span class=3Dapple-style-span>set timeout=3D5</span><br>
<br>
<span class=3Dapple-style-span>insmod linux</span><br>
<span class=3Dapple-style-span>insmod terminal</span><br>
<span class=3Dapple-style-span>insmod boot</span><br>
<br>
<span class=3Dapple-style-span>insmod gfxterm</span><br>
<span class=3Dapple-style-span>insmod vbe</span><br>
<span class=3Dapple-style-span>insmod vga</span><br>
<span class=3Dapple-style-span>set gfxmode=3D640x480</span><br>
<span class=3Dapple-style-span>insmod png</span><br>
<br>
<span class=3Dapple-style-span>set root=3D(hd0,3)</span><br>
<span class=3Dapple-style-span>if background_image =
/grub/images/ESEIG.png ; then</span><br>
<span class=3Dapple-style-span>&nbsp;&nbsp; set =
menu_color_normal=3Dwhite/black</span><br>
<span class=3Dapple-style-span>&nbsp;&nbsp; set =
menu_color_highlight=3Dwhite/green</span><br>
<span class=3Dapple-style-span>else</span><br>
<span class=3Dapple-style-span>&nbsp;&nbsp; set =
menu_color_normal=3Dred/black</span><br>
<span class=3Dapple-style-span>&nbsp;&nbsp; set =
menu_color_highlight=3Dred/green</span><br>
<span class=3Dapple-style-span>fi</span><br>
<br>
<span class=3Dapple-style-span>terminal gfxterm</span><br>
<br>
<span class=3Dapple-style-span>menuentry &quot;GNU/Linux, linux
2.6.25-14.fc9.i686&quot; {</span><br>
<span class=3Dapple-style-span>&nbsp;&nbsp; linux
(hd0,3)/vmlinuz-2.6.25-14.fc9.i686 root=3D/dev/sda5 ro</span><span
class=3Dapple-converted-space>&nbsp;</span><br>
<span class=3Dapple-style-span>&nbsp;&nbsp; initrd
(hd0,3)/initrd-2.6.25-14.fc9.i686.img</span><br>
<span class=3Dapple-style-span>}</span><br>
<span class=3Dapple-style-span>menuentry &quot;Windows XP =
Proffessional&quot; {</span><br>
<span class=3Dapple-style-span>&nbsp;&nbsp; set =
root=3D(hd0,1)</span><br>
<span class=3Dapple-style-span>&nbsp;&nbsp; chainloader +1</span><br>
<span class=3Dapple-style-span>}</span><br>
<br>
<span =
class=3Dapple-style-span>################################<o:p></o:p></spa=
n></span></p>

<p class=3DMsoNormal style=3D'text-indent:35.4pt'><span =
class=3Dapple-style-span><span
lang=3DEN-US =
style=3D'font-size:10.0pt;font-family:"Verdana","sans-serif";
color:black'><o:p>&nbsp;</o:p></span></span></p>

<p class=3DMsoNormal style=3D'text-indent:35.4pt'><span =
class=3Dapple-style-span><span
lang=3DEN-US =
style=3D'font-size:10.0pt;font-family:"Verdana","sans-serif";
color:black'>Appreciate any help<o:p></o:p></span></span></p>

<p class=3DMsoNormal style=3D'text-indent:35.4pt'><span =
class=3Dapple-style-span><span
lang=3DEN-US =
style=3D'font-size:10.0pt;font-family:"Verdana","sans-serif";
color:black'><o:p>&nbsp;</o:p></span></span></p>

<p class=3DMsoNormal style=3D'text-indent:35.4pt'><span =
class=3Dapple-style-span><span
lang=3DEN-US =
style=3D'font-size:10.0pt;font-family:"Verdana","sans-serif";
color:black'>Jose Campos</span></span><o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

</div>

</body>

</html>

------=_NextPart_000_002B_01C93442.85D8BEB0--



