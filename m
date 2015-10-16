Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zn5X2-00038M-M0
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2015 09:58:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55360)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart.Weaver@datapath.co.uk>) id 1Zn5Ww-0002wV-DD
	for grub-devel@gnu.org; Fri, 16 Oct 2015 09:58:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Stuart.Weaver@datapath.co.uk>) id 1Zn5Wt-0001Ih-4P
	for grub-devel@gnu.org; Fri, 16 Oct 2015 09:58:46 -0400
Received: from mail1.bemta5.messagelabs.com ([195.245.231.150]:29589)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart.Weaver@datapath.co.uk>) id 1Zn5Ws-0001I7-RQ
	for grub-devel@gnu.org; Fri, 16 Oct 2015 09:58:43 -0400
Received: from [85.158.139.51] by server-14.bemta-5.messagelabs.com id
	EF/CC-22142-09201265; Fri, 16 Oct 2015 13:58:40 +0000
X-Env-Sender: Stuart.Weaver@datapath.co.uk
X-Msg-Ref: server-16.tower-180.messagelabs.com!1445003920!29446490!1
X-Originating-IP: [77.107.122.35]
X-StarScan-Received: 
X-StarScan-Version: 6.13.16; banners=datapath.co.uk,-,-
X-VirusChecked: Checked
Received: (qmail 29135 invoked from network); 16 Oct 2015 13:58:40 -0000
Received: from unknown (HELO LEICESTER.internal.datapath.co.uk) (77.107.122.35)
	by server-16.tower-180.messagelabs.com with AES128-SHA encrypted SMTP;
	16 Oct 2015 13:58:40 -0000
Received: from LEICESTER.internal.datapath.co.uk ([::1]) by
	LEICESTER.internal.datapath.co.uk ([::1]) with mapi id 14.03.0248.002;
	Fri, 16 Oct 2015 14:58:40 +0100
From: Stuart Weaver <Stuart.Weaver@datapath.co.uk>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: disk/device enumeration within grub
Thread-Topic: disk/device enumeration within grub
Thread-Index: AdEIGlD+3O4jYSXsT12TFISS7xO8Qw==
Date: Fri, 16 Oct 2015 13:58:39 +0000
Message-ID: <2DCC166D4F5C8443941662E1E67FD5C178724950@LEICESTER.internal.datapath.co.uk>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.20.0.187]
Content-Type: multipart/alternative;
	boundary="_000_2DCC166D4F5C8443941662E1E67FD5C178724950LEICESTERintern_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 195.245.231.150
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
X-List-Received-Date: Fri, 16 Oct 2015 13:58:50 -0000

--_000_2DCC166D4F5C8443941662E1E67FD5C178724950LEICESTERintern_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi all,

My current setup is a device that has eMMC and occasionally a USB both wit=
h GRUB installed on them via Yocto. All are EFI on an x64 system.


1.       When the USB is disconnected the device boots into the eMMC

2.       When the USB is connected and chosen via the BIOS, the device boo=
ts into the USB

3.       When the USB is connected and eMMC is chosen via the BIOS, GRUB i=
s loaded from the eMMC (checked by deleting the bootx64.efi file on USB) b=
ut chooses the USB grub.cfg file and hence boots into USB

4.       When USB boot is disabled in BIOS it will load GRUB from eMMC (ch=
ecked by deleting the bootx64.efi file on USB) but chooses the USB grub.cf=
g file and hence boots into USB

When I go to the grub commandline I can see that:


1.       When USB is disconnected, eMMC appears as (hd0)

2.       When USB is connected, USB appears as (hd0) and eMMC appears as (=
hd1)

I've tried trawling the internet and documentation but can't seem to find =
anything detailing how grub enumerates devices. Obviously I would like gru=
b to look for the grub.cfg file from the device it booted from but can't s=
eem to find a solution at the moment!

Could someone detail/point to the process of how grub does the enumeration=
 (is the information passed through from the BIOS?) and whether USB bootin=
g can be blocked for the grub that is on the eMMC?

Best Regards,
Stuart

______________________________________________________________________
This email has been scanned by the Symantec Email Security.cloud service.
For more information please visit http://www.symanteccloud.com
______________________________________________________________________
--_000_2DCC166D4F5C8443941662E1E67FD5C178724950LEICESTERintern_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-mic=
rosoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word=
" xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"ht=
tp://www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii=
">
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
=09{font-family:"Cambria Math";
=09panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
=09{font-family:Calibri;
=09panose-1:2 15 5 2 2 2 4 3 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
=09{margin:0cm;
=09margin-bottom:.0001pt;
=09font-size:11.0pt;
=09font-family:"Calibri",sans-serif;
=09mso-fareast-language:EN-US;}
a:link, span.MsoHyperlink
=09{mso-style-priority:99;
=09color:#0563C1;
=09text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
=09{mso-style-priority:99;
=09color:#954F72;
=09text-decoration:underline;}
p.MsoListParagraph, li.MsoListParagraph, div.MsoListParagraph
=09{mso-style-priority:34;
=09margin-top:0cm;
=09margin-right:0cm;
=09margin-bottom:0cm;
=09margin-left:36.0pt;
=09margin-bottom:.0001pt;
=09font-size:11.0pt;
=09font-family:"Calibri",sans-serif;
=09mso-fareast-language:EN-US;}
span.EmailStyle17
=09{mso-style-type:personal-compose;
=09font-family:"Calibri",sans-serif;
=09color:windowtext;}
.MsoChpDefault
=09{mso-style-type:export-only;
=09font-family:"Calibri",sans-serif;
=09mso-fareast-language:EN-US;}
@page WordSection1
=09{size:612.0pt 792.0pt;
=09margin:72.0pt 72.0pt 72.0pt 72.0pt;}
div.WordSection1
=09{page:WordSection1;}
/* List Definitions */
@list l0
=09{mso-list-id:195778820;
=09mso-list-type:hybrid;
=09mso-list-template-ids:-515603516 1811597130 134807577 134807579 1348075=
67 134807577 134807579 134807567 134807577 134807579;}
@list l0:level1
=09{mso-level-tab-stop:none;
=09mso-level-number-position:left;
=09margin-left:54.0pt;
=09text-indent:-18.0pt;}
@list l0:level2
=09{mso-level-number-format:alpha-lower;
=09mso-level-tab-stop:none;
=09mso-level-number-position:left;
=09margin-left:90.0pt;
=09text-indent:-18.0pt;}
@list l0:level3
=09{mso-level-number-format:roman-lower;
=09mso-level-tab-stop:none;
=09mso-level-number-position:right;
=09margin-left:126.0pt;
=09text-indent:-9.0pt;}
@list l0:level4
=09{mso-level-tab-stop:none;
=09mso-level-number-position:left;
=09margin-left:162.0pt;
=09text-indent:-18.0pt;}
@list l0:level5
=09{mso-level-number-format:alpha-lower;
=09mso-level-tab-stop:none;
=09mso-level-number-position:left;
=09margin-left:198.0pt;
=09text-indent:-18.0pt;}
@list l0:level6
=09{mso-level-number-format:roman-lower;
=09mso-level-tab-stop:none;
=09mso-level-number-position:right;
=09margin-left:234.0pt;
=09text-indent:-9.0pt;}
@list l0:level7
=09{mso-level-tab-stop:none;
=09mso-level-number-position:left;
=09margin-left:270.0pt;
=09text-indent:-18.0pt;}
@list l0:level8
=09{mso-level-number-format:alpha-lower;
=09mso-level-tab-stop:none;
=09mso-level-number-position:left;
=09margin-left:306.0pt;
=09text-indent:-18.0pt;}
@list l0:level9
=09{mso-level-number-format:roman-lower;
=09mso-level-tab-stop:none;
=09mso-level-number-position:right;
=09margin-left:342.0pt;
=09text-indent:-9.0pt;}
@list l1
=09{mso-list-id:744113455;
=09mso-list-type:hybrid;
=09mso-list-template-ids:-746027846 134807567 134807577 134807579 13480756=
7 134807577 134807579 134807567 134807577 134807579;}
@list l1:level1
=09{mso-level-tab-stop:none;
=09mso-level-number-position:left;
=09text-indent:-18.0pt;}
@list l1:level2
=09{mso-level-number-format:alpha-lower;
=09mso-level-tab-stop:none;
=09mso-level-number-position:left;
=09text-indent:-18.0pt;}
@list l1:level3
=09{mso-level-number-format:roman-lower;
=09mso-level-tab-stop:none;
=09mso-level-number-position:right;
=09text-indent:-9.0pt;}
@list l1:level4
=09{mso-level-tab-stop:none;
=09mso-level-number-position:left;
=09text-indent:-18.0pt;}
@list l1:level5
=09{mso-level-number-format:alpha-lower;
=09mso-level-tab-stop:none;
=09mso-level-number-position:left;
=09text-indent:-18.0pt;}
@list l1:level6
=09{mso-level-number-format:roman-lower;
=09mso-level-tab-stop:none;
=09mso-level-number-position:right;
=09text-indent:-9.0pt;}
@list l1:level7
=09{mso-level-tab-stop:none;
=09mso-level-number-position:left;
=09text-indent:-18.0pt;}
@list l1:level8
=09{mso-level-number-format:alpha-lower;
=09mso-level-tab-stop:none;
=09mso-level-number-position:left;
=09text-indent:-18.0pt;}
@list l1:level9
=09{mso-level-number-format:roman-lower;
=09mso-level-tab-stop:none;
=09mso-level-number-position:right;
=09text-indent:-9.0pt;}
ol
=09{margin-bottom:0cm;}
ul
=09{margin-bottom:0cm;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-GB" link=3D"#0563C1" vlink=3D"#954F72">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Hi all,<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">My current setup is a device that has eMMC and occa=
sionally a USB both with GRUB installed on them via Yocto. All are EFI on =
an x64 system.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-18.0pt;mso-list:l1 lev=
el1 lfo1"><![if !supportLists]><span style=3D"mso-list:Ignore">1.<span sty=
le=3D"font:7.0pt &quot;Times New Roman&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;
</span></span><![endif]>When the USB is disconnected the device boots into=
 the eMMC<o:p></o:p></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-18.0pt;mso-list:l1 lev=
el1 lfo1"><![if !supportLists]><span style=3D"mso-list:Ignore">2.<span sty=
le=3D"font:7.0pt &quot;Times New Roman&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;
</span></span><![endif]>When the USB is connected and chosen via the BIOS,=
 the device boots into the USB<o:p></o:p></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-18.0pt;mso-list:l1 lev=
el1 lfo1"><![if !supportLists]><span style=3D"mso-list:Ignore">3.<span sty=
le=3D"font:7.0pt &quot;Times New Roman&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;
</span></span><![endif]>When the USB is connected and eMMC is chosen via t=
he BIOS, GRUB is loaded from the eMMC (checked by deleting the bootx64.efi=
 file on USB) but chooses the USB grub.cfg file and hence boots into USB<o=
:p></o:p></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-18.0pt;mso-list:l1 lev=
el1 lfo1"><![if !supportLists]><span style=3D"mso-list:Ignore">4.<span sty=
le=3D"font:7.0pt &quot;Times New Roman&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;
</span></span><![endif]>When USB boot is disabled in BIOS it will load GRU=
B from eMMC (checked by deleting the bootx64.efi file on USB) but chooses =
the USB grub.cfg file and hence boots into USB<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">When I go to the grub commandline I can see that:<o=
:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoListParagraph" style=3D"margin-left:54.0pt;text-indent:-18.=
0pt;mso-list:l0 level1 lfo2">
<![if !supportLists]><span style=3D"mso-list:Ignore">1.<span style=3D"font=
:7.0pt &quot;Times New Roman&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
</span></span><![endif]>When USB is disconnected, eMMC appears as (hd0)<o:=
p></o:p></p>
<p class=3D"MsoListParagraph" style=3D"margin-left:54.0pt;text-indent:-18.=
0pt;mso-list:l0 level1 lfo2">
<![if !supportLists]><span style=3D"mso-list:Ignore">2.<span style=3D"font=
:7.0pt &quot;Times New Roman&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
</span></span><![endif]>When USB is connected, USB appears as (hd0) and eM=
MC appears as (hd1)<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">I&#8217;ve tried trawling the internet and document=
ation but can&#8217;t seem to find anything detailing how grub enumerates =
devices. Obviously I would like grub to look for the grub.cfg file from th=
e device it booted from but can&#8217;t seem to find a
 solution at the moment!<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Could someone detail/point to the process of how gr=
ub does the enumeration (is the information passed through from the BIOS?)=
 and whether USB booting can be blocked for the grub that is on the eMMC?
<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Best Regards,<o:p></o:p></p>
<p class=3D"MsoNormal">Stuart<o:p></o:p></p>
</div>
<br clear=3D"both">
______________________________________________________________________<BR>=

This email has been scanned by the Symantec Email Security.cloud service.<=
BR>
For more information please visit http://www.symanteccloud.com<BR>
______________________________________________________________________<BR>=

</body>
</html>

--_000_2DCC166D4F5C8443941662E1E67FD5C178724950LEICESTERintern_--

