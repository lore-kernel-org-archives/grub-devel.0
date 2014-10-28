Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XjA17-0005Lt-BR
	for mharc-grub-devel@gnu.org; Tue, 28 Oct 2014 12:53:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36522)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ning.sun@intel.com>) id 1XjA10-0005LN-ME
	for grub-devel@gnu.org; Tue, 28 Oct 2014 12:53:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ning.sun@intel.com>) id 1XjA0v-0005T6-Pt
	for grub-devel@gnu.org; Tue, 28 Oct 2014 12:53:02 -0400
Received: from mga03.intel.com ([134.134.136.65]:6972)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ning.sun@intel.com>) id 1XjA0v-0005T0-DI
	for grub-devel@gnu.org; Tue, 28 Oct 2014 12:52:57 -0400
Received: from orsmga002.jf.intel.com ([10.7.209.21])
	by orsmga103.jf.intel.com with ESMTP; 28 Oct 2014 09:50:55 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.04,803,1406617200"; 
	d="scan'208,217";a="627051308"
Received: from pgsmsx101.gar.corp.intel.com ([10.221.44.78])
	by orsmga002.jf.intel.com with ESMTP; 28 Oct 2014 09:52:33 -0700
Received: from shsmsx152.ccr.corp.intel.com (10.239.6.52) by
	PGSMSX101.gar.corp.intel.com (10.221.44.78) with Microsoft SMTP Server
	(TLS) id 14.3.195.1; Wed, 29 Oct 2014 00:52:32 +0800
Received: from shsmsx104.ccr.corp.intel.com ([169.254.5.174]) by
	SHSMSX152.ccr.corp.intel.com ([169.254.6.13]) with mapi id
	14.03.0195.001; Wed, 29 Oct 2014 00:52:31 +0800
From: "Sun, Ning" <ning.sun@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: about an grub 2.00 installation error
Thread-Topic: about an grub 2.00 installation error
Thread-Index: Ac/yRi/GkbRlo0AiTIOerFwO6oWcLwAiTucg
Date: Tue, 28 Oct 2014 16:52:31 +0000
Message-ID: <83BE7A8C0111FD48951B68B36BEFDFD40AA06219@SHSMSX104.ccr.corp.intel.com>
References: <83BE7A8C0111FD48951B68B36BEFDFD40AA05780@SHSMSX104.ccr.corp.intel.com>
In-Reply-To: <83BE7A8C0111FD48951B68B36BEFDFD40AA05780@SHSMSX104.ccr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.239.127.40]
Content-Type: multipart/alternative;
	boundary="_000_83BE7A8C0111FD48951B68B36BEFDFD40AA06219SHSMSX104ccrcor_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 134.134.136.65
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
X-List-Received-Date: Tue, 28 Oct 2014 16:53:07 -0000

--_000_83BE7A8C0111FD48951B68B36BEFDFD40AA06219SHSMSX104ccrcor_
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable

Another hint is that currently my linux system use gummiboot as default boo=
tloader=1B$B!D=1B(B

Regards=1B$B!$=1B(B
Sun Ning

From: grub-devel-bounces+ning.sun=3Dintel.com@gnu.org [mailto:grub-devel-bo=
unces+ning.sun=3Dintel.com@gnu.org] On Behalf Of Sun, Ning
Sent: Monday, October 27, 2014 5:35 PM
To: Grub-devel@gnu.org
Subject: about an grub 2.00 installation error
Importance: High

Hi,
I encountered an error when installing grub 2.00 on my Linux system(boot fr=
om EFI BIOS), the error showed =1B$B!H=1B(Bsource_dir doesn't exist. Please=
 specify --target or -directory=1B$B!I=1B(B
The error occurred after I run this command:
#grub-install -boot-directory=3D/boot /dev/sda

Is there anyone encountered the similar error and have a solution to it?

Regards=1B$B!$=1B(B
Sun Ning




--_000_83BE7A8C0111FD48951B68B36BEFDFD40AA06219SHSMSX104ccrcor_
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
	{font-family:PMingLiU;
	panose-1:2 2 5 0 0 0 0 0 0 0;}
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:"\@SimSun";
	panose-1:2 1 6 0 3 1 1 1 1 1;}
@font-face
	{font-family:"\@PMingLiU";
	panose-1:2 2 5 0 0 0 0 0 0 0;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	margin-bottom:.0001pt;
	font-size:12.0pt;
	font-family:"PMingLiU","serif";
	mso-fareast-language:ZH-TW;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:#0563C1;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:#954F72;
	text-decoration:underline;}
p.emailquote, li.emailquote, div.emailquote
	{mso-style-name:emailquote;
	mso-margin-top-alt:auto;
	margin-right:0in;
	mso-margin-bottom-alt:auto;
	margin-left:1.0pt;
	border:none;
	padding:0in;
	font-size:12.0pt;
	font-family:"PMingLiU","serif";
	mso-fareast-language:ZH-TW;}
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
<body lang=3D"EN-US" link=3D"#0563C1" vlink=3D"#954F72">
<div class=3D"WordSection1">
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,&quot;sans-serif&quot;;color:#1F497D;mso-fareast-language:ZH-CN=
">Another hint is that currently my linux system use gummiboot as default b=
ootloader=1B$B!D=1B(B
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,&quot;sans-serif&quot;;color:#1F497D;mso-fareast-language:ZH-CN=
"><o:p>&nbsp;</o:p></span></p>
<div>
<p class=3D"MsoNormal" style=3D"text-align:justify;text-justify:inter-ideog=
raph"><span style=3D"font-size:10.5pt;font-family:&quot;Calibri&quot;,&quot=
;sans-serif&quot;;color:#1F497D;mso-fareast-language:ZH-CN">Regards</span><=
span lang=3D"ZH-CN" style=3D"font-size:10.5pt;font-family:SimSun;color:#1F4=
97D;mso-fareast-language:ZH-CN">=1B$B!$=1B(B</span><span style=3D"font-size=
:10.5pt;font-family:&quot;Calibri&quot;,&quot;sans-serif&quot;;color:#1F497=
D;mso-fareast-language:ZH-CN"><o:p></o:p></span></p>
<p class=3D"MsoNormal" style=3D"text-align:justify;text-justify:inter-ideog=
raph"><span style=3D"font-size:10.5pt;font-family:&quot;Calibri&quot;,&quot=
;sans-serif&quot;;color:#1F497D;mso-fareast-language:ZH-CN">Sun Ning<o:p></=
o:p></span></p>
</div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,&quot;sans-serif&quot;;color:#1F497D;mso-fareast-language:ZH-CN=
"><o:p>&nbsp;</o:p></span></p>
<div>
<div style=3D"border:none;border-top:solid #E1E1E1 1.0pt;padding:3.0pt 0in =
0in 0in">
<p class=3D"MsoNormal"><b><span style=3D"font-size:11.0pt;font-family:&quot=
;Calibri&quot;,&quot;sans-serif&quot;">From:</span></b><span style=3D"font-=
size:11.0pt;font-family:&quot;Calibri&quot;,&quot;sans-serif&quot;"> grub-d=
evel-bounces&#43;ning.sun=3Dintel.com@gnu.org [mailto:grub-devel-bounces&#4=
3;ning.sun=3Dintel.com@gnu.org]
<b>On Behalf Of </b>Sun, Ning<br>
<b>Sent:</b> Monday, October 27, 2014 5:35 PM<br>
<b>To:</b> Grub-devel@gnu.org<br>
<b>Subject:</b> about an grub 2.00 installation error<br>
<b>Importance:</b> High<o:p></o:p></span></p>
</div>
</div>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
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
mand:
<o:p></o:p></span></p>
</div>
<div>
<p class=3D"MsoNormal"><b><span style=3D"font-size:10.5pt;font-family:&quot=
;Calibri&quot;,&quot;sans-serif&quot;">#grub-install &#8211;boot-directory=
=3D/boot /dev/sda</span></b><span style=3D"font-size:10.5pt;font-family:&qu=
ot;Calibri&quot;,&quot;sans-serif&quot;"><o:p></o:p></span></p>
</div>
<div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ti=
mes New Roman&quot;,&quot;serif&quot;">&nbsp;</span><span style=3D"font-siz=
e:10.5pt;font-family:&quot;Calibri&quot;,&quot;sans-serif&quot;"><o:p></o:p=
></span></p>
</div>
<div>
<p class=3D"MsoNormal"><span style=3D"font-size:10.5pt;font-family:&quot;Ca=
libri&quot;,&quot;sans-serif&quot;">Is there anyone encountered the similar=
 error and have a solution to it?<o:p></o:p></span></p>
</div>
<div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ti=
mes New Roman&quot;,&quot;serif&quot;">&nbsp;</span><span style=3D"font-siz=
e:10.5pt;font-family:&quot;Calibri&quot;,&quot;sans-serif&quot;"><o:p></o:p=
></span></p>
</div>
<p class=3D"MsoNormal" style=3D"text-align:justify;text-justify:inter-ideog=
raph"><span style=3D"font-size:10.5pt;font-family:&quot;Calibri&quot;,&quot=
;sans-serif&quot;">Regards</span><span lang=3D"ZH-TW" style=3D"font-size:10=
.5pt;font-family:SimSun">=1B$B!$=1B(B</span><span style=3D"font-size:10.5pt=
;font-family:&quot;Calibri&quot;,&quot;sans-serif&quot;"><o:p></o:p></span>=
</p>
<p class=3D"MsoNormal" style=3D"text-align:justify;text-justify:inter-ideog=
raph"><span style=3D"font-size:10.5pt;font-family:&quot;Calibri&quot;,&quot=
;sans-serif&quot;">Sun Ning<o:p></o:p></span></p>
<p class=3D"MsoNormal" style=3D"text-align:justify;text-justify:inter-ideog=
raph"><span style=3D"font-size:10.5pt;font-family:&quot;Calibri&quot;,&quot=
;sans-serif&quot;">&nbsp;<o:p></o:p></span></p>
<div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ti=
mes New Roman&quot;,&quot;serif&quot;">&nbsp;</span><span style=3D"font-siz=
e:10.5pt;font-family:&quot;Calibri&quot;,&quot;sans-serif&quot;"><o:p></o:p=
></span></p>
</div>
<div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ti=
mes New Roman&quot;,&quot;serif&quot;">&nbsp;</span><span style=3D"font-siz=
e:10.5pt;font-family:&quot;Calibri&quot;,&quot;sans-serif&quot;"><o:p></o:p=
></span></p>
</div>
</div>
</body>
</html>

--_000_83BE7A8C0111FD48951B68B36BEFDFD40AA06219SHSMSX104ccrcor_--

