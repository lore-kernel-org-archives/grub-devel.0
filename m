Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XjGtG-0007GT-ET
	for mharc-grub-devel@gnu.org; Tue, 28 Oct 2014 20:13:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55974)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ning.sun@intel.com>) id 1XjGtB-0007Es-1F
	for grub-devel@gnu.org; Tue, 28 Oct 2014 20:13:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ning.sun@intel.com>) id 1XjGt3-0007op-Og
	for grub-devel@gnu.org; Tue, 28 Oct 2014 20:13:24 -0400
Received: from mga14.intel.com ([192.55.52.115]:32782)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ning.sun@intel.com>) id 1XjGt3-0007oi-EL
	for grub-devel@gnu.org; Tue, 28 Oct 2014 20:13:17 -0400
Received: from fmsmga003.fm.intel.com ([10.253.24.29])
	by fmsmga103.fm.intel.com with ESMTP; 28 Oct 2014 17:07:18 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,862,1389772800"; 
	d="scan'208,217";a="407558678"
Received: from pgsmsx103.gar.corp.intel.com ([10.221.44.82])
	by FMSMGA003.fm.intel.com with ESMTP; 28 Oct 2014 17:05:12 -0700
Received: from pgsmsx106.gar.corp.intel.com (10.221.44.98) by
	PGSMSX103.gar.corp.intel.com (10.221.44.82) with Microsoft SMTP Server
	(TLS) id 14.3.195.1; Wed, 29 Oct 2014 08:11:05 +0800
Received: from shsmsx152.ccr.corp.intel.com (10.239.6.52) by
	pgsmsx106.gar.corp.intel.com (10.221.44.98) with Microsoft SMTP Server
	(TLS) id 14.3.195.1; Wed, 29 Oct 2014 08:11:05 +0800
Received: from shsmsx104.ccr.corp.intel.com ([169.254.5.174]) by
	SHSMSX152.ccr.corp.intel.com ([169.254.6.13]) with mapi id
	14.03.0195.001; Wed, 29 Oct 2014 08:11:03 +0800
From: "Sun, Ning" <ning.sun@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: about an grub 2.00 installation error
Thread-Topic: about an grub 2.00 installation error
Thread-Index: Ac/yRi/GkbRlo0AiTIOerFwO6oWcLwAUpP6AABz1JmA=
Date: Wed, 29 Oct 2014 00:11:03 +0000
Message-ID: <83BE7A8C0111FD48951B68B36BEFDFD40AA06F66@SHSMSX104.ccr.corp.intel.com>
References: <83BE7A8C0111FD48951B68B36BEFDFD40AA05780@SHSMSX104.ccr.corp.intel.com>
	<7D4EC477-9262-447F-A25D-CE4DE355F0F3@colorremedies.com>
In-Reply-To: <7D4EC477-9262-447F-A25D-CE4DE355F0F3@colorremedies.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.239.127.40]
Content-Type: multipart/alternative;
	boundary="_000_83BE7A8C0111FD48951B68B36BEFDFD40AA06F66SHSMSX104ccrcor_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.115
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
X-List-Received-Date: Wed, 29 Oct 2014 00:13:29 -0000

--_000_83BE7A8C0111FD48951B68B36BEFDFD40AA06F66SHSMSX104ccrcor_
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable

Same message printed on the screen when just run grub-install, suspect it i=
s grub 2.0 bug or defect=1B$B!D=1B(B.

Regards=1B$B!$=1B(B
Sun Ning

From: grub-devel-bounces+ning.sun=3Dintel.com@gnu.org [mailto:grub-devel-bo=
unces+ning.sun=3Dintel.com@gnu.org] On Behalf Of Chris Murphy
Sent: Tuesday, October 28, 2014 11:20 AM
To: The development of GNU GRUB
Subject: Re: about an grub 2.00 installation error
Importance: High


On Oct 27, 2014, at 6:34 PM, "Sun, Ning" <ning.sun@intel.com<mailto:ning.su=
n@intel.com>> wrote:


Hi,
I encountered an error when installing grub 2.00 on my Linux system(boot fr=
om EFI BIOS), the error showed =1B$B!H=1B(Bsource_dir doesn't exist. Please=
 specify --target or -directory=1B$B!I=1B(B
The error occurred after I run this command:
#grub-install -boot-directory=3D/boot /dev/sda

On EFI just run grub-install with no options, it finds /boot/efi/EFI and if=
 necessary creates /boot/efi/EFI/grub and puts grubx64.efi there, and also =
writes an entry in NVRAM so it should get used by default instead of gummib=
oot.

Chris Murphy

--_000_83BE7A8C0111FD48951B68B36BEFDFD40AA06F66SHSMSX104ccrcor_
Content-Type: text/html; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-2022-=
jp">
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:SimSun;
	panose-1:2 1 6 0 3 1 1 1 1 1;}
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:"\@SimSun";
	panose-1:2 1 6 0 3 1 1 1 1 1;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	margin-bottom:.0001pt;
	font-size:12.0pt;
	font-family:"Times New Roman","serif";}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:blue;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:purple;
	text-decoration:underline;}
span.apple-converted-space
	{mso-style-name:apple-converted-space;}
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
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,&quot;sans-serif&quot;;color:#1F497D">Same message printed on t=
he screen when just run grub-install, suspect it is grub 2.0 bug or defect=
=1B$B!D=1B(B.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,&quot;sans-serif&quot;;color:#1F497D"><o:p>&nbsp;</o:p></span><=
/p>
<div>
<p class=3D"MsoNormal" style=3D"text-align:justify"><span style=3D"font-siz=
e:10.5pt;font-family:&quot;Calibri&quot;,&quot;sans-serif&quot;;color:#1F49=
7D">Regards</span><span lang=3D"ZH-CN" style=3D"font-size:10.5pt;font-famil=
y:SimSun;color:#1F497D">=1B$B!$=1B(B</span><span style=3D"font-size:10.5pt;=
font-family:&quot;Calibri&quot;,&quot;sans-serif&quot;;color:#1F497D"><o:p>=
</o:p></span></p>
<p class=3D"MsoNormal" style=3D"text-align:justify"><span style=3D"font-siz=
e:10.5pt;font-family:&quot;Calibri&quot;,&quot;sans-serif&quot;;color:#1F49=
7D">Sun Ning<o:p></o:p></span></p>
</div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,&quot;sans-serif&quot;;color:#1F497D"><o:p>&nbsp;</o:p></span><=
/p>
<div>
<div style=3D"border:none;border-top:solid #E1E1E1 1.0pt;padding:3.0pt 0in =
0in 0in">
<p class=3D"MsoNormal"><b><span style=3D"font-size:11.0pt;font-family:&quot=
;Calibri&quot;,&quot;sans-serif&quot;">From:</span></b><span style=3D"font-=
size:11.0pt;font-family:&quot;Calibri&quot;,&quot;sans-serif&quot;"> grub-d=
evel-bounces&#43;ning.sun=3Dintel.com@gnu.org [mailto:grub-devel-bounces&#4=
3;ning.sun=3Dintel.com@gnu.org]
<b>On Behalf Of </b>Chris Murphy<br>
<b>Sent:</b> Tuesday, October 28, 2014 11:20 AM<br>
<b>To:</b> The development of GNU GRUB<br>
<b>Subject:</b> Re: about an grub 2.00 installation error<br>
<b>Importance:</b> High<o:p></o:p></span></p>
</div>
</div>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<div>
<div>
<p class=3D"MsoNormal">On Oct 27, 2014, at 6:34 PM, &quot;Sun, Ning&quot; &=
lt;<a href=3D"mailto:ning.sun@intel.com">ning.sun@intel.com</a>&gt; wrote:<=
o:p></o:p></p>
</div>
<p class=3D"MsoNormal"><br>
<br>
<o:p></o:p></p>
<blockquote style=3D"margin-top:5.0pt;margin-bottom:5.0pt">
<div>
<div>
<p class=3D"MsoNormal"><span style=3D"font-size:10.5pt;font-family:&quot;Ca=
libri&quot;,&quot;sans-serif&quot;">Hi,<o:p></o:p></span></p>
</div>
<div>
<p class=3D"MsoNormal"><span style=3D"font-size:10.5pt;font-family:&quot;Ca=
libri&quot;,&quot;sans-serif&quot;">I encountered an error when installing =
grub 2.00 on my Linux system(boot from EFI BIOS), the error showed =1B$B!H=
=1B(Bsource_dir doesn't exist. Please specify --target or &#8211;directory=
=1B$B!I=1B(B<o:p></o:p></span></p>
</div>
<div>
<p class=3D"MsoNormal"><span style=3D"font-size:10.5pt;font-family:&quot;Ca=
libri&quot;,&quot;sans-serif&quot;">The error occurred after I run this com=
mand:<o:p></o:p></span></p>
</div>
<div>
<p class=3D"MsoNormal"><b><span style=3D"font-size:10.5pt;font-family:&quot=
;Calibri&quot;,&quot;sans-serif&quot;">#grub-install<span class=3D"apple-co=
nverted-space">&nbsp;</span>&#8211;boot-directory=3D/boot /dev/sda</span></=
b><span style=3D"font-size:10.5pt;font-family:&quot;Calibri&quot;,&quot;san=
s-serif&quot;"><o:p></o:p></span></p>
</div>
</div>
</blockquote>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
<div>
<p class=3D"MsoNormal">On EFI just run grub-install with no options, it fin=
ds /boot/efi/EFI and if necessary creates /boot/efi/EFI/grub and puts grubx=
64.efi there, and also writes an entry in NVRAM so it should get used by de=
fault instead of gummiboot.<o:p></o:p></p>
</div>
<div>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
<div>
<p class=3D"MsoNormal">Chris Murphy<o:p></o:p></p>
</div>
</div>
</body>
</html>

--_000_83BE7A8C0111FD48951B68B36BEFDFD40AA06F66SHSMSX104ccrcor_--

