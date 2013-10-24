Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VZPdk-0005VJ-SN
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2013 14:28:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60546)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <roger.cruz@citrix.com>) id 1VZPdd-0005V5-PY
	for grub-devel@gnu.org; Thu, 24 Oct 2013 14:28:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <roger.cruz@citrix.com>) id 1VZPdX-0001Gd-Q1
	for grub-devel@gnu.org; Thu, 24 Oct 2013 14:28:05 -0400
Received: from smtp02.citrix.com ([66.165.176.63]:60408)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <roger.cruz@citrix.com>) id 1VZPdX-0001Ft-J9
	for grub-devel@gnu.org; Thu, 24 Oct 2013 14:27:59 -0400
X-IronPort-AV: E=Sophos;i="4.93,564,1378857600"; d="scan'208,217";a="64437935"
Received: from accessns.citrite.net (HELO FTLPEX01CL03.citrite.net)
	([10.9.154.239])
	by FTLPIPO02.CITRIX.COM with ESMTP; 24 Oct 2013 18:27:57 +0000
Received: from FTLPEX01CL01.citrite.net ([169.254.4.247]) by
	FTLPEX01CL03.citrite.net ([169.254.1.153]) with mapi id 14.02.0342.004;
	Thu, 24 Oct 2013 14:27:57 -0400
From: Roger Cruz <roger.cruz@citrix.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Windows 7 won't boot properly IF keyboard input is made during grub
	boot timeout
Thread-Topic: Windows 7 won't boot properly IF keyboard input is made during
	grub boot timeout
Thread-Index: Ac7Q5VyCsr9hDcnZQXGmjqXLIuUvQQ==
Date: Thu, 24 Oct 2013 18:27:56 +0000
Message-ID: <4BB4E7FB3D5D7B498824D5E3C1D305651B2234@FTLPEX01CL01.citrite.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.204.248.160]
Content-Type: multipart/alternative;
	boundary="_000_4BB4E7FB3D5D7B498824D5E3C1D305651B2234FTLPEX01CL01citri_"
MIME-Version: 1.0
X-DLP: MIA1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.63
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
X-List-Received-Date: Thu, 24 Oct 2013 18:28:11 -0000

--_000_4BB4E7FB3D5D7B498824D5E3C1D305651B2234FTLPEX01CL01citri_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable


I'm seeing a funny behavior which I think is caused by GRUB leaving the HW =
in some state that Windows is not expecting.  Here is the scenario.

In my new Haswell system, I installed an Ubuntu-based custom OS in a dual-b=
oot configuration with the existing Win7 OEM.  The grub menu has Ubuntu 1st=
 and Windows 7 as second choice.   If I power up the machine and use the ar=
row keys to move the highlighter "cursor" from the Ubuntu entry to the Win7=
 entry, Windows will choke during loading.  The graphics will be all garble=
d.  Eventually (many minutes > 10 mins),  windows does boot.   Now, here is=
 the funny thing.  If I boot and don't touch any keys and simply let the gr=
ub boot timer expire and boot the selected entry (which happens to be Windo=
ws 7 since it was the last one I booted), then Windows will boot fine.  Thi=
s is reproducible about 90% of the time.  Any time a key is touched during =
the count down,  Windows will chock up during its booting process.  The oth=
er 10% of the time, Windows will boot normally.

Is this a known problem with my grub version 1.99 (1.99-21ubuntu3.9)?  Any =
suggestions on what I should look to try to fix in the source code?

Thanks in advance.

Roger R. Cruz

--_000_4BB4E7FB3D5D7B498824D5E3C1D305651B2234FTLPEX01CL01citri_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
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
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">I&#8217;m seeing a funny behavior which I think is c=
aused by GRUB leaving the HW in some state that Windows is not expecting.&n=
bsp; Here is the scenario.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">In my new Haswell system, I installed an Ubuntu-base=
d custom OS in a dual-boot configuration with the existing Win7 OEM.&nbsp; =
The grub menu has Ubuntu 1<sup>st</sup> and Windows 7 as second choice.&nbs=
p;&nbsp; If I power up the machine and use the arrow
 keys to move the highlighter &#8220;cursor&#8221; from the Ubuntu entry to=
 the Win7 entry, Windows will choke during loading.&nbsp; The graphics will=
 be all garbled.&nbsp; Eventually (many minutes &gt; 10 mins),&nbsp; window=
s does boot.&nbsp;&nbsp; Now, here is the funny thing. &nbsp;If I boot and =
don&#8217;t
 touch any keys and simply let the grub boot timer expire and boot the sele=
cted entry (which happens to be Windows 7 since it was the last one I boote=
d), then Windows will boot fine.&nbsp; This is reproducible about 90% of th=
e time.&nbsp; Any time a key is touched during
 the count down,&nbsp; Windows will chock up during its booting process.&nb=
sp; The other 10% of the time, Windows will boot normally.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Is this a known problem with my grub version 1.99 (1=
.99-21ubuntu3.9)?&nbsp; Any suggestions on what I should look to try to fix=
 in the source code?<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Thanks in advance.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Roger R. Cruz<o:p></o:p></p>
</div>
</body>
</html>

--_000_4BB4E7FB3D5D7B498824D5E3C1D305651B2234FTLPEX01CL01citri_--

