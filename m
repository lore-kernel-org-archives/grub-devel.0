Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V9bIQ-0003e4-CK
	for mharc-grub-devel@gnu.org; Wed, 14 Aug 2013 09:39:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48730)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V9bIH-0003dA-54
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:39:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V9bIA-0004sq-R2
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:39:21 -0400
Received: from mga11.intel.com ([192.55.52.93]:32666)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V9bIA-0004sH-Gl
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:39:14 -0400
Received: from fmsmga002.fm.intel.com ([10.253.24.26])
	by fmsmga102.fm.intel.com with ESMTP; 14 Aug 2013 06:39:11 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.89,877,1367996400"; 
	d="scan'208,217";a="386215072"
Received: from irsmsx101.ger.corp.intel.com ([163.33.3.153])
	by fmsmga002.fm.intel.com with ESMTP; 14 Aug 2013 06:39:10 -0700
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.157]) by
	IRSMSX101.ger.corp.intel.com ([169.254.1.83]) with mapi id
	14.03.0123.003; Wed, 14 Aug 2013 14:38:49 +0100
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: 'Vladimir 'f-coder/phcoder' Serbinenko' <phcoder@gmail.com>, "'The
	development of GNU GRUB'" <grub-devel@gnu.org>
Subject: Some questions about GRUB
Thread-Topic: Some questions about GRUB
Thread-Index: Ac6Y84dJCrmnPE8AQxyTTSU1/Pt7Hw==
Date: Wed, 14 Aug 2013 13:38:49 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B0D8030@IRSMSX104.ger.corp.intel.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [163.33.239.180]
Content-Type: multipart/alternative;
	boundary="_000_67BFA875989E5748A862DFF55409F2A21B0D8030IRSMSX104gercor_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.93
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
X-List-Received-Date: Wed, 14 Aug 2013 13:39:28 -0000

--_000_67BFA875989E5748A862DFF55409F2A21B0D8030IRSMSX104gercor_
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hello Vladimir,

Again me... This time with more precise info.

I managed to download GNU bazaar bzr and upgrade my Fedora 18 VM with this =
package. Then I executed the command:
bzr branch http://bzr.savannah.gnu.org/r/grub/trunk/grub

And downloaded latest GRUB 5091 source code tree revision, as you pointed t=
o me:
http://bzr.savannah.gnu.org/lh/grub/trunk/grub/changes

I made with script ./autogen.sh and installed autogen configure and makefil=
e.*, then I executed configure as:
[zoran@localhost grub]$ ./configure --with-platform=3Dcoreboot --prefix=3D/=
usr/local --sysconfdir=3D/etc

Then I did make, changed to superuser and did make install. Everything work=
ed as expected (no errors).

Then instead to use install, I used your modified command:
[root@localhost bin]# pwd
/usr/local/bin

[root@localhost bin]# ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -=
O i386-coreboot -o ~/projects/payload.elf --modules=3D'ahci ehci usbms part=
_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs' --fonts=3D --=
themes=3D --locales=3D -d /usr/local/lib/grub/i386-coreboot

omitting --modules-install (in other words installing all modules)

Still, after integrating payload.elf into the coreboot, I was not able to s=
ee grub prompt...??? My IVB stops at Post Code 00F8, since I have rudiment =
of BIOS (SEC + PEI only) -> Coreboot -> GRUB
ME reconfigured to follow properly tiny BIOS + Coreboot. I guess, I am stal=
ling while xfering to GRUB... I was able to boot from Coreboot to BuildRoot=
 (BIOS (SEC + PEI only) -> Coreboot -> BR)!

What I am doing wrong? The target I do this for is INTEL Ivy Bridge CPU.

Any clues?

Best Regards,
Zoran
_______
Most of The Time you should be "intel inside" to be capable to think "out o=
f the box".

Intel GmbH
Dornacher Strasse 1
85622 Feldkirchen/Muenchen, Deutschland
Sitz der Gesellschaft: Feldkirchen bei Muenchen
Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk
Registergericht: Muenchen HRB 47456
Ust.-IdNr./VAT Registration No.: DE129385895
Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052

--_000_67BFA875989E5748A862DFF55409F2A21B0D8030IRSMSX104gercor_
Content-Type: text/html; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii">
<meta name=3D"Generator" content=3D"Microsoft Word 14 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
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
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:"Calibri","sans-serif";
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-family:"Calibri","sans-serif";}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"blue" vlink=3D"purple">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Hello Vladimir,<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Again me&#8230; This time with more precise info.<o:=
p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">I managed to download GNU bazaar bzr and upgrade my =
Fedora 18 VM with this package. Then I executed the command:<o:p></o:p></p>
<p class=3D"MsoNormal">bzr branch http://bzr.savannah.gnu.org/r/grub/trunk/=
grub<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">And downloaded latest GRUB 5091 source code tree rev=
ision, as you pointed to me:<o:p></o:p></p>
<p class=3D"MsoNormal">http://bzr.savannah.gnu.org/lh/grub/trunk/grub/chang=
es<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">I made with script ./autogen.sh and installed autoge=
n configure and makefile.*, then I executed configure as:<o:p></o:p></p>
<p class=3D"MsoNormal">[zoran@localhost grub]$ ./configure --with-platform=
=3Dcoreboot --prefix=3D/usr/local --sysconfdir=3D/etc<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Then I did make, changed to superuser and did make i=
nstall. Everything worked as expected (no errors).<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Then instead to use install, I used your modified co=
mmand:<o:p></o:p></p>
<p class=3D"MsoNormal">[root@localhost bin]# pwd<o:p></o:p></p>
<p class=3D"MsoNormal">/usr/local/bin<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">[root@localhost bin]# ./grub-mkstandalone --grub-mki=
mage=3D./grub-mkimage -O i386-coreboot -o ~/projects/payload.elf --modules=
=3D'ahci ehci usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbd=
ebug cbfs' --fonts=3D --themes=3D --locales=3D
 -d /usr/local/lib/grub/i386-coreboot<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">omitting --modules-install (in other words installin=
g all modules)<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Still, after integrating payload.elf into the corebo=
ot, I was not able to see grub prompt&#8230;??? My IVB stops at Post Code 0=
0F8, since I have rudiment of BIOS (SEC &#43; PEI only) -&gt; Coreboot -&gt=
; GRUB<o:p></o:p></p>
<p class=3D"MsoNormal">ME reconfigured to follow properly tiny BIOS &#43; C=
oreboot. I guess, I am stalling while xfering to GRUB&#8230; I was able to =
boot from Coreboot to BuildRoot (BIOS (SEC &#43; PEI only) -&gt; Coreboot -=
&gt; BR)!<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">What I am doing wrong? The target I do this for is I=
NTEL Ivy Bridge CPU.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Any clues?<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Best Regards,<o:p></o:p></p>
<p class=3D"MsoNormal">Zoran<o:p></o:p></p>
<p class=3D"MsoNormal">_______<o:p></o:p></p>
<p class=3D"MsoNormal">Most of The Time you should be &#8220;intel inside&#=
8221; to be capable to think &#8220;out of the box&#8221;.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
<p>Intel GmbH<br>
Dornacher Strasse 1<br>
85622 Feldkirchen/Muenchen, Deutschland<br>
Sitz der Gesellschaft: Feldkirchen bei Muenchen<br>
Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk<b=
r>
Registergericht: Muenchen HRB 47456<br>
Ust.-IdNr./VAT Registration No.: DE129385895<br>
Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052</p>
</body>
</html>

--_000_67BFA875989E5748A862DFF55409F2A21B0D8030IRSMSX104gercor_--


