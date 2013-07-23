Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V1dPQ-0002Iq-BK
	for mharc-grub-devel@gnu.org; Tue, 23 Jul 2013 10:17:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52519)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V1dPG-0002IA-Dg
	for grub-devel@gnu.org; Tue, 23 Jul 2013 10:17:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V1dP6-0007wj-Vb
	for grub-devel@gnu.org; Tue, 23 Jul 2013 10:17:38 -0400
Received: from mga14.intel.com ([143.182.124.37]:44495)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V1dP6-0007wW-5i
	for grub-devel@gnu.org; Tue, 23 Jul 2013 10:17:28 -0400
Received: from azsmga001.ch.intel.com ([10.2.17.19])
	by azsmga102.ch.intel.com with ESMTP; 23 Jul 2013 07:17:25 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.89,728,1367996400"; 
	d="scan'208,217";a="335551523"
Received: from irsmsx101.ger.corp.intel.com ([163.33.3.153])
	by azsmga001.ch.intel.com with ESMTP; 23 Jul 2013 07:17:23 -0700
Received: from irsmsx105.ger.corp.intel.com (163.33.3.28) by
	IRSMSX101.ger.corp.intel.com (163.33.3.153) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Tue, 23 Jul 2013 15:15:49 +0100
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.157]) by
	IRSMSX105.ger.corp.intel.com ([169.254.7.64]) with mapi id
	14.03.0123.003; Tue, 23 Jul 2013 15:15:49 +0100
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: "'grub-devel@gnu.org'" <grub-devel@gnu.org>
Subject: RE: How to make/compile and link Open Source gnu-2.00 package?
Thread-Topic: How to make/compile and link Open Source gnu-2.00 package?
Thread-Index: Ac6DvUscMbR3RnxwReWsrDcZg2AN0AD781vA
Date: Tue, 23 Jul 2013 14:15:49 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B0D42E2@IRSMSX104.ger.corp.intel.com>
References: <67BFA875989E5748A862DFF55409F2A21B0CC310@IRSMSX104.ger.corp.intel.com>
In-Reply-To: <67BFA875989E5748A862DFF55409F2A21B0CC310@IRSMSX104.ger.corp.intel.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [163.33.239.180]
Content-Type: multipart/alternative;
	boundary="_000_67BFA875989E5748A862DFF55409F2A21B0D42E2IRSMSX104gercor_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.182.124.37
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
X-List-Received-Date: Tue, 23 Jul 2013 14:17:46 -0000

--_000_67BFA875989E5748A862DFF55409F2A21B0D42E2IRSMSX104gercor_
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hello to GRUB community,

I continued to explore and read the documentations, and so far I was not ab=
le to boot from my GRUB made and install from original GRUB package.

I had all tools installed in /usr/local/sbin (all relevant tools), and then=
 executed the following command:
grub-install --boot-directory=3D/media/rootfs/boot --directory=3D/usr/local=
/lib/grub/i386-coreboot target=3Dx86_64

It installed for me everything on the target HDD (mounted on /media/rootfs)=
, in the directory /media/rootfs/boot/grub/i386-coreboot (I found there fil=
e core.elf, size 105K).

But I also used the following command from the same /usb/local/sbin:
grub-mkimage --directory=3D/usr/local/lib/grub/i386-coreboot -o /media/root=
fs/boot/grub/core.img -O i386-coreboot

And this command built for me core.img in /media/rootfs/boot/grub of size 2=
7K.

It seems that these two files are identical, till the end of file, where co=
re.img has directory in ascii: /boot/grub

I try to embed both files consecutively in coreboot as payload, in sincere =
hope to boot to MBR and get the grub> prompt.

But I did not succeed, and my IVB platform stopped at Post Code 0x00F8 (PEI=
_RECOVERY_PPI_NOT_FOUND) instead stopping to (0x00A3) DXE IDE Detect.

Any clue what I am doing wrong?

Thank you,
Zoran
_______
Most of The Time you should be "intel inside" to be capable to think "out o=
f the box".

From: Stojsavljevic, Zoran
Sent: Thursday, July 18, 2013 3:48 PM
To: grub-devel@gnu.org
Subject: How to make/compile and link Open Source gnu-2.00 package?

Hello,

I would like to set/configure Open Source gnu-2.00 package (or later) in or=
der to be able to support the following configuration on my target HDD:

Directory /boot:
[zorans@localhost boot]$ ls -al
total 84580
drwxr-xr-x.  3 root root     4096 Jul 12 14:27 .
drwxr-xr-x. 22 root root     4096 Jul 17 15:41 ..
-rw-------.  1 root root      512 Feb  6  2012 backup_mbr
lrwxrwxrwx.  1 root root        1 Feb  6  2012 boot -> .
-rw-r--r--.  1 root root     1236 May 10  2010 boot.readme
-rw-r--r--.  1 root root   107874 May 20  2010 config-2.6.32.12-0.7-default
drwxr-xr-x.  2 root root     4096 Mar 27 15:26 grub
lrwxrwxrwx.  1 root root       28 Feb  6  2012 initrd -> initrd-2.6.32.12-0=
.7-default
-rw-r--r--.  1 root root  6514736 Feb  6  2012 initrd-2.6.32.12-0.7-default=
 -rw-r--r--.  1 root root  6667077 Mar 25 23:14 initrd-3.0.13default2 -rw--=
-----.  1 root root 22243322 Mar 27 14:17 initrd-3.4.37-0.27-default -rw---=
----.  1 root root 22539906 Mar 27 15:17 initrd-3.8.4-0.27-default
-rw-r--r--.  1 root root   435712 Feb  6  2012 message
-rw-r--r--.  1 root root   189729 May 20  2010 symsets-2.6.32.12-0.7-defaul=
t.tar.gz
-rw-r--r--.  1 root root   495291 May 20  2010 symtypes-2.6.32.12-0.7-defau=
lt.gz
-rw-r--r--.  1 root root   178468 May 20  2010 symvers-2.6.32.12-0.7-defaul=
t.gz
-rw-r--r--.  1 root root  1651761 May 20  2010 System.map-2.6.32.12-0.7-def=
ault -rw-r--r--.  1 root root  2332527 Mar 25 23:14 System.map-3.0.13defaul=
t2 -rw-r--r--.  1 root root  2041118 Mar 27 14:17 System.map-3.4.37-0.27-de=
fault -rw-r--r--.  1 root root  2133832 Mar 27 15:17 System.map-3.8.4-0.27-=
default -rw-r--r--.  1 root root  3774506 May 20  2010 vmlinux-2.6.32.12-0.=
7-default.gz
lrwxrwxrwx.  1 root root       29 Feb  6  2012 vmlinuz -> vmlinuz-2.6.32.12=
-0.7-default
-rw-r--r--.  1 root root  3231872 May 20  2010 vmlinuz-2.6.32.12-0.7-defaul=
t -rw-r--r--.  1 root root  4779280 Mar 25 23:14 vmlinuz-3.0.13default2 -rw=
-r--r--.  1 root root  3454320 Mar 27 14:17 vmlinuz-3.4.37-0.27-default -rw=
-r--r--.  1 root root  3635840 Mar 27 15:17 vmlinuz-3.8.4-0.27-default

I would like to have in /boot/grub/ the following (similar) directory on my=
 target HDD as result of the grub-install command (in /usr/local/sbin on my=
 development system):

drwxr-xr-x. 2 root root   4096 Mar 27 15:26 .
drwxr-xr-x. 3 root root   4096 Jul 12 14:27 ..
-rw-------. 1 root root     10 Feb  6  2012 default
-rw-------. 1 root root     47 Feb  6  2012 device.map
-rw-r--r--. 1 root root     46 Feb  6  2012 device.map.old
-rw-r--r--. 1 root root   8576 May 11  2010 e2fs_stage1_5
-rw-r--r--. 1 root root   7840 May 11  2010 fat_stage1_5
-rw-r--r--. 1 root root   7104 May 11  2010 ffs_stage1_5
-rw-r--r--. 1 root root   7104 May 11  2010 iso9660_stage1_5
-rw-r--r--. 1 root root   8576 May 11  2010 jfs_stage1_5
-rw-------. 1 root root   1701 Mar 27 15:26 menu.lst
-rw-------. 1 root root   1694 Feb  6  2012 menu.lst.old
-rw-r--r--. 1 root root   7264 May 11  2010 minix_stage1_5
-rw-r--r--. 1 root root   9600 May 11  2010 reiserfs_stage1_5
-rw-r--r--. 1 root root    512 May 11  2010 stage1
-rw-r--r--. 1 root root 101962 Feb  6  2012 stage2
-rw-r--r--. 1 root root   7456 May 11  2010 ufs2_stage1_5
-rw-r--r--. 1 root root   6656 May 11  2010 vstafs_stage1_5
-rw-r--r--. 1 root root   9288 May 11  2010 xfs_stage1_5

And would be able to jump from Coreboot to start executing stage1 (MBR)?

Actually, I don't mind having *.elf which will somehow jump to /boot/grub (=
?) from Coreboot to see in the /boot all these kernels?

Any GRUB BKM web page for that?

Thank you,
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

--_000_67BFA875989E5748A862DFF55409F2A21B0D42E2IRSMSX104gercor_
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
@font-face
	{font-family:Tahoma;
	panose-1:2 11 6 4 3 5 4 4 2 4;}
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
	{mso-style-type:personal;
	font-family:"Calibri","sans-serif";
	color:windowtext;}
span.EmailStyle18
	{mso-style-type:personal-reply;
	font-family:"Calibri","sans-serif";
	color:#1F497D;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-size:10.0pt;}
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
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">Hello to GRUB communit=
y,<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">I continued to explore=
 and read the documentations, and so far I was not able to boot from my GRU=
B made and install from original GRUB package.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">I had all tools instal=
led in /usr/local/sbin (all relevant tools), and then executed the followin=
g command:<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">grub-install --boot-di=
rectory=3D/media/rootfs/boot --directory=3D/usr/local/lib/grub/i386-coreboo=
t target=3Dx86_64<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">It installed for me ev=
erything on the target HDD (mounted on /media/rootfs), in the directory /me=
dia/rootfs/boot/grub/i386-coreboot (I found there file core.elf, size 105K)=
.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">But I also used the fo=
llowing command from the same /usb/local/sbin:<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">grub-mkimage --directo=
ry=3D/usr/local/lib/grub/i386-coreboot -o /media/rootfs/boot/grub/core.img =
-O i386-coreboot<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">And this command built=
 for me core.img in /media/rootfs/boot/grub of size 27K.<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">It seems that these tw=
o files are identical, till the end of file, where core.img has directory i=
n ascii: /boot/grub<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">I try to embed both fi=
les consecutively in coreboot as payload, in sincere hope to boot to MBR an=
d get the grub&gt; prompt.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">But I did not succeed,=
 and my IVB platform stopped at Post Code 0x00F8 (PEI_RECOVERY_PPI_NOT_FOUN=
D) instead stopping to (0x00A3) DXE IDE Detect.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">Any clue what I am doi=
ng wrong?<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">Thank you,<o:p></o:p><=
/span></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">Zoran<o:p></o:p></span=
></p>
<div>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">_______<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D">Most of The Time you s=
hould be &#8220;intel inside&#8221; to be capable to think &#8220;out of th=
e box&#8221;.<o:p></o:p></span></p>
</div>
<p class=3D"MsoNormal"><span style=3D"color:#1F497D"><o:p>&nbsp;</o:p></spa=
n></p>
<div>
<div style=3D"border:none;border-top:solid #B5C4DF 1.0pt;padding:3.0pt 0in =
0in 0in">
<p class=3D"MsoNormal"><b><span style=3D"font-size:10.0pt;font-family:&quot=
;Tahoma&quot;,&quot;sans-serif&quot;">From:</span></b><span style=3D"font-s=
ize:10.0pt;font-family:&quot;Tahoma&quot;,&quot;sans-serif&quot;"> Stojsavl=
jevic, Zoran
<br>
<b>Sent:</b> Thursday, July 18, 2013 3:48 PM<br>
<b>To:</b> grub-devel@gnu.org<br>
<b>Subject:</b> How to make/compile and link Open Source gnu-2.00 package?<=
o:p></o:p></span></p>
</div>
</div>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Hello,<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">I would like to set/configure Open Source gnu-2.00 p=
ackage (or later) in order to be able to support the following configuratio=
n on my target HDD:<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Directory /boot:<o:p></o:p></p>
<p class=3D"MsoNormal">[zorans@localhost boot]$ ls -al<o:p></o:p></p>
<p class=3D"MsoNormal">total 84580<o:p></o:p></p>
<p class=3D"MsoNormal">drwxr-xr-x.&nbsp; 3 root root&nbsp;&nbsp;&nbsp;&nbsp=
; 4096 Jul 12 14:27 .<o:p></o:p></p>
<p class=3D"MsoNormal">drwxr-xr-x. 22 root root&nbsp;&nbsp;&nbsp;&nbsp; 409=
6 Jul 17 15:41 ..<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-------.&nbsp; 1 root root&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; 512 Feb&nbsp; 6&nbsp; 2012 backup_mbr<o:p></o:p></p>
<p class=3D"MsoNormal">lrwxrwxrwx.&nbsp; 1 root root&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; 1 Feb&nbsp; 6&nbsp; 2012 boot -&gt; .<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--.&nbsp; 1 root root&nbsp;&nbsp;&nbsp;&nbsp=
; 1236 May 10&nbsp; 2010 boot.readme<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--.&nbsp; 1 root root&nbsp;&nbsp; 107874 May=
 20&nbsp; 2010 config-2.6.32.12-0.7-default<o:p></o:p></p>
<p class=3D"MsoNormal">drwxr-xr-x.&nbsp; 2 root root&nbsp;&nbsp;&nbsp;&nbsp=
; 4096 Mar 27 15:26 grub<o:p></o:p></p>
<p class=3D"MsoNormal">lrwxrwxrwx.&nbsp; 1 root root&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; 28 Feb&nbsp; 6&nbsp; 2012 initrd -&gt; initrd-2.6.32.12-0.7-d=
efault<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--.&nbsp; 1 root root&nbsp; 6514736 Feb&nbsp=
; 6&nbsp; 2012 initrd-2.6.32.12-0.7-default -rw-r--r--.&nbsp; 1 root root&n=
bsp; 6667077 Mar 25 23:14 initrd-3.0.13default2 -rw-------.&nbsp; 1 root ro=
ot 22243322 Mar 27 14:17 initrd-3.4.37-0.27-default -rw-------.&nbsp; 1 root
 root 22539906 Mar 27 15:17 initrd-3.8.4-0.27-default<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--.&nbsp; 1 root root&nbsp;&nbsp; 435712 Feb=
&nbsp; 6&nbsp; 2012 message<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--.&nbsp; 1 root root&nbsp;&nbsp; 189729 May=
 20&nbsp; 2010 symsets-2.6.32.12-0.7-default.tar.gz<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--.&nbsp; 1 root root&nbsp;&nbsp; 495291 May=
 20&nbsp; 2010 symtypes-2.6.32.12-0.7-default.gz<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--.&nbsp; 1 root root&nbsp;&nbsp; 178468 May=
 20&nbsp; 2010 symvers-2.6.32.12-0.7-default.gz<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--.&nbsp; 1 root root&nbsp; 1651761 May 20&n=
bsp; 2010 System.map-2.6.32.12-0.7-default -rw-r--r--.&nbsp; 1 root root&nb=
sp; 2332527 Mar 25 23:14 System.map-3.0.13default2 -rw-r--r--.&nbsp; 1 root=
 root&nbsp; 2041118 Mar 27 14:17 System.map-3.4.37-0.27-default -rw-r--r--.=
&nbsp;
 1 root root&nbsp; 2133832 Mar 27 15:17 System.map-3.8.4-0.27-default -rw-r=
--r--.&nbsp; 1 root root&nbsp; 3774506 May 20&nbsp; 2010 vmlinux-2.6.32.12-=
0.7-default.gz<o:p></o:p></p>
<p class=3D"MsoNormal">lrwxrwxrwx.&nbsp; 1 root root&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; 29 Feb&nbsp; 6&nbsp; 2012 vmlinuz -&gt; vmlinuz-2.6.32.12-0.7=
-default<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--.&nbsp; 1 root root&nbsp; 3231872 May 20&n=
bsp; 2010 vmlinuz-2.6.32.12-0.7-default -rw-r--r--.&nbsp; 1 root root&nbsp;=
 4779280 Mar 25 23:14 vmlinuz-3.0.13default2 -rw-r--r--.&nbsp; 1 root root&=
nbsp; 3454320 Mar 27 14:17 vmlinuz-3.4.37-0.27-default -rw-r--r--.&nbsp; 1
 root root&nbsp; 3635840 Mar 27 15:17 vmlinuz-3.8.4-0.27-default<o:p></o:p>=
</p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">I would like to have in /boot/grub/ the following (s=
imilar) directory on my target HDD as result of the grub-install command (i=
n /usr/local/sbin on my development system):<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">drwxr-xr-x. 2 root root&nbsp;&nbsp; 4096 Mar 27 15:2=
6 .<o:p></o:p></p>
<p class=3D"MsoNormal">drwxr-xr-x. 3 root root&nbsp;&nbsp; 4096 Jul 12 14:2=
7 ..<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-------. 1 root root&nbsp;&nbsp;&nbsp;&nbsp; 10 F=
eb&nbsp; 6&nbsp; 2012 default<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-------. 1 root root&nbsp;&nbsp;&nbsp;&nbsp; 47 F=
eb&nbsp; 6&nbsp; 2012 device.map<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root&nbsp;&nbsp;&nbsp;&nbsp; 46 F=
eb&nbsp; 6&nbsp; 2012 device.map.old<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root&nbsp;&nbsp; 8576 May 11&nbsp=
; 2010 e2fs_stage1_5<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root&nbsp;&nbsp; 7840 May 11&nbsp=
; 2010 fat_stage1_5<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root&nbsp;&nbsp; 7104 May 11&nbsp=
; 2010 ffs_stage1_5<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root&nbsp;&nbsp; 7104 May 11&nbsp=
; 2010 iso9660_stage1_5<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root&nbsp;&nbsp; 8576 May 11&nbsp=
; 2010 jfs_stage1_5<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-------. 1 root root&nbsp;&nbsp; 1701 Mar 27 15:2=
6 menu.lst<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-------. 1 root root&nbsp;&nbsp; 1694 Feb&nbsp; 6=
&nbsp; 2012 menu.lst.old<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root&nbsp;&nbsp; 7264 May 11&nbsp=
; 2010 minix_stage1_5<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root&nbsp;&nbsp; 9600 May 11&nbsp=
; 2010 reiserfs_stage1_5<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root&nbsp;&nbsp;&nbsp; 512 May 11=
&nbsp; 2010 stage1<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root 101962 Feb&nbsp; 6&nbsp; 201=
2 stage2<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root&nbsp;&nbsp; 7456 May 11&nbsp=
; 2010 ufs2_stage1_5<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root&nbsp;&nbsp; 6656 May 11&nbsp=
; 2010 vstafs_stage1_5<o:p></o:p></p>
<p class=3D"MsoNormal">-rw-r--r--. 1 root root&nbsp;&nbsp; 9288 May 11&nbsp=
; 2010 xfs_stage1_5<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">And would be able to jump from Coreboot to start exe=
cuting stage1 (MBR)?<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Actually, I don&#8217;t mind having *.elf which will=
 somehow jump to /boot/grub (?) from Coreboot to see in the /boot all these=
 kernels?<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Any GRUB BKM web page for that?<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Thank you,<o:p></o:p></p>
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

--_000_67BFA875989E5748A862DFF55409F2A21B0D42E2IRSMSX104gercor_--


