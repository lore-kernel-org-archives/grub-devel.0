Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YJUR2-0002xh-UZ
	for mharc-grub-devel@gnu.org; Thu, 05 Feb 2015 16:58:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32835)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.ewanco@genband.com>) id 1YJUQy-0002rx-L3
	for grub-devel@gnu.org; Thu, 05 Feb 2015 16:58:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.ewanco@genband.com>) id 1YJUQv-0001LJ-D7
	for grub-devel@gnu.org; Thu, 05 Feb 2015 16:58:00 -0500
Received: from us-smtp-delivery-181.mimecast.com ([63.128.21.181]:9426)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.ewanco@genband.com>) id 1YJUQv-0001L3-93
	for grub-devel@gnu.org; Thu, 05 Feb 2015 16:57:57 -0500
Received: from owa.genband.com (64.129.37.136 [64.129.37.136]) (Using TLS)
	by us-mta-6.us.mimecast.lan; Thu, 05 Feb 2015 16:57:45 -0500
Received: from GBEX04.genband.com (172.16.21.214) by GBEX01.genband.com
	(172.16.21.148) with Microsoft SMTP Server (TLS) id 14.3.174.1;
	Thu, 5 Feb 2015 15:55:55 -0600
Received: from GBPLMAIL01.genband.com ([fe80::70bf:29d1:2cfe:42b5]) by
	gbex04.genband.com ([::1]) with mapi id 14.03.0195.001; Thu, 5 Feb 2015
	15:55:54 -0600
From: Eric Ewanco <Eric.Ewanco@genband.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: initrd loading, max size, addr_min, and page_align
Thread-Topic: initrd loading, max size, addr_min, and page_align
Thread-Index: AdBBjW+0rVw+NZInTbeCnjFLEYeyzQ==
Date: Thu, 5 Feb 2015 21:55:54 +0000
Message-ID: <66CA070CE60D374FB9F56957F4E00BBA14E22944@gbplmail01.genband.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
x-originating-ip: [172.16.21.173]
MIME-Version: 1.0
X-MC-Unique: baGH1F9OTYG2MgI3tQgAzQ-2
Content-Type: multipart/mixed;
	boundary="_004_66CA070CE60D374FB9F56957F4E00BBA14E22944gbplmail01genba_"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 63.128.21.181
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
X-List-Received-Date: Thu, 05 Feb 2015 21:58:03 -0000

--_004_66CA070CE60D374FB9F56957F4E00BBA14E22944gbplmail01genba_
Content-Type: multipart/alternative;
	boundary="_000_66CA070CE60D374FB9F56957F4E00BBA14E22944gbplmail01genba_"

--_000_66CA070CE60D374FB9F56957F4E00BBA14E22944gbplmail01genba_
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable


Background: I need to use a really large initrd for x86_64 (Linux 3.4.47), =
and I'm near the limit, so I'm studying grub-core/loader/i386/linux.c to fi=
nd out the whys and wherefores of the GRUB 2.00 size limit.

In the process of doing this I noticed a strange behavior.  The code has a =
ceiling (addr_max) and a floor (addr_min) for the initrd.  The initrd is lo=
aded high, so that it ends at the ceiling and grows toward the floor as the=
 size of the initrd increases.  The odd behavior, or at least the one that =
I don't understand, is that the floor grows upward toward the ceiling at th=
e same time.  The lines in question:

  addr_min =3D (grub_addr_t) prot_mode_target + prot_init_space
             + page_align (size);

  /* Put the initrd as high as possible, 4KiB aligned.  */
  addr =3D (addr_max - size) & ~0xFFF;

page_align(size) returns a rounded-up alignment of size; i.e., if size is 0=
x2335b728, it returns 0x2335c000.  Consequently, if the initrd size doubles=
, the distance between the ceiling and the first byte doubles (expected), A=
ND the distance between the floor and the first byte halves because both ar=
e proportional to the size.  I would expect the floor to remain relatively =
constant based on the memory map.  Maybe be adjusted between 1-4k bytes for=
 alignment, but not by the whole size of the initrd.

I'm wondering if this is a bug, or if my modest and cursory understanding o=
f the code is incorrect.

If I am incorrect, can someone explain the page_align calculus, and also ex=
plain how the value of GRUB_LINUX_INITRD_MAX_ADDRESS (0x37FFFFFF) was deter=
mined, whether it is hard or might be revisable upward on some systems, and=
 what the implications are of changing it (i.e. will it either work or not =
boot at all, or whether I might silently hose something).

Thanks,
Eric Ewanco




--_000_66CA070CE60D374FB9F56957F4E00BBA14E22944gbplmail01genba_
Content-Type: text/html; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:x=3D"urn:schemas-microsoft-com:office:excel" xmlns:dt=3D"uuid:C2F4101=
0-65B3-11d1-A29F-00AA00C14882" xmlns:m=3D"http://schemas.microsoft.com/offi=
ce/2004/12/omml" xmlns=3D"http://www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 14 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
=09{font-family:Calibri;
=09panose-1:2 15 5 2 2 2 4 3 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
=09{margin:0in;
=09margin-bottom:.0001pt;
=09font-size:11.0pt;
=09font-family:"Calibri","sans-serif";}
a:link, span.MsoHyperlink
=09{mso-style-priority:99;
=09color:blue;
=09text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
=09{mso-style-priority:99;
=09color:purple;
=09text-decoration:underline;}
span.EmailStyle17
=09{mso-style-type:personal-compose;
=09font-family:"Calibri","sans-serif";
=09color:windowtext;}
.MsoChpDefault
=09{mso-style-type:export-only;
=09font-family:"Calibri","sans-serif";}
@page WordSection1
=09{size:8.5in 11.0in;
=09margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
=09{page:WordSection1;}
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
<p class=3D"MsoNormal">Background: I need to use a really large initrd for =
x86_64 (Linux 3.4.47), and I&#8217;m near the limit, so I&#8217;m studying =
grub-core/loader/i386/linux.c to find out the whys and wherefores of the GR=
UB 2.00 size limit.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">In the process of doing this I noticed a strange beh=
avior.&nbsp; The code has a ceiling (addr_max) and a floor (addr_min) for t=
he initrd.&nbsp; The initrd is loaded high, so that it ends at the ceiling =
and grows toward the floor as the size of the
 initrd increases.&nbsp; The odd behavior, or at least the one that I don&#=
8217;t understand, is that the floor grows upward toward the ceiling at the=
 same time.&nbsp; The lines in question:<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">&nbsp; addr_min =3D (grub_addr_t) prot_mode_target &=
#43; prot_init_space<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; &#43; page_align (size);<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">&nbsp; /* Put the initrd as high as possible, 4KiB a=
ligned.&nbsp; */<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp; addr =3D (addr_max - size) &amp; ~0xFFF;<o:p>=
</o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">page_align(size) returns a rounded-up alignment of s=
ize; i.e., if size is 0x2335b728, it returns 0x2335c000.&nbsp; Consequently=
, if the initrd size doubles, the distance between the ceiling and the firs=
t byte doubles (expected), AND the distance
 between the floor and the first byte halves because both are proportional =
to the size.&nbsp; I would expect the floor to remain relatively constant b=
ased on the memory map.&nbsp; Maybe be adjusted between 1-4k bytes for alig=
nment, but not by the whole size of the initrd.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">I&#8217;m wondering if this is a bug, or if my modes=
t and cursory understanding of the code is incorrect.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">If I am incorrect, can someone explain the page_alig=
n calculus, and also explain how the value of GRUB_LINUX_INITRD_MAX_ADDRESS=
 (0x37FFFFFF) was determined, whether it is hard or might be revisable upwa=
rd on some systems, and what the implications
 are of changing it (i.e. will it either work or not boot at all, or whethe=
r I might silently hose something).<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Thanks,<o:p></o:p></p>
<p class=3D"MsoNormal">Eric Ewanco<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
</body>
</html>



--_000_66CA070CE60D374FB9F56957F4E00BBA14E22944gbplmail01genba_--




--_004_66CA070CE60D374FB9F56957F4E00BBA14E22944gbplmail01genba_
Content-Type: text/x-vcard; name="Eric J Ewanco.vcf"
Content-Description: Eric J Ewanco.vcf
Content-Disposition: attachment; filename="Eric J Ewanco.vcf"; size=3815;
	creation-date="Thu, 05 Feb 2015 21:55:53 GMT";
	modification-date="Thu, 05 Feb 2015 21:55:53 GMT"
Content-Transfer-Encoding: base64

QkVHSU46VkNBUkQNClZFUlNJT046Mi4xDQpYLU1TLVNJR05BVFVSRTpZRVMNCk47TEFOR1VBR0U9
ZW4tdXM6RXdhbmNvO0VyaWM7Sg0KRk46RXJpYyBKIEV3YW5jbw0KT1JHOkdFTkJBTkQ7MjAyMiBQ
cm9kdWN0IFNlc3Npb24gJiBTZWN1cml0eQ0KVElUTEU6U2VuaW9yIERlc2lnbmVyDQpURUw7V09S
SztWT0lDRTorMSAoOTc4KSA5NDctMzQxMg0KVEVMO0NFTEw7Vk9JQ0U6KzEgKDUwOCkgNDEwLTA0
NzANClgtTVMtVEVMO1ZPSUNFO0NPTVBBTlk6NjItNzM0MTINCkFEUjtXT1JLO1BSRUY6OzszIEZl
ZGVyYWwgU3Q7QmlsbGVyaWNhO01BOzAxODIxO1VuaXRlZCBTdGF0ZXMgb2YgQW1lcmljYQ0KTEFC
RUw7V09SSztQUkVGO0VOQ09ESU5HPVFVT1RFRC1QUklOVEFCTEU6MyBGZWRlcmFsIFN0PTBEPTBB
PQ0KQmlsbGVyaWNhIE1BIDAxODIxDQpYLU1TLU9MLURFRkFVTFQtUE9TVEFMLUFERFJFU1M6Mg0K
VVJMO1dPUks6d3d3LmdlbmJhbmQuY29tDQpFTUFJTDtQUkVGO0lOVEVSTkVUOkVyaWMuRXdhbmNv
QGdlbmJhbmQuY29tDQpYLU1TLUlNQUREUkVTUzplcmljLmV3YW5jb0BnbWFpbC5jb20NClgtTVMt
Q0FSRFBJQ1RVUkU7VFlQRT1KUEVHO0VOQ09ESU5HPUJBU0U2NDoNCiAvOWovNEFBUVNrWkpSZ0FC
QVFFQVlBQmdBQUQvMndCREFBY0ZCUVlGQkFjR0JRWUlCd2NJQ2hFTENna0pDaFVQRUF3UkdCVWEN
CiBHUmdWR0JjYkhpY2hHeDBsSFJjWUlpNGlKU2dwS3l3ckdpQXZNeThxTWljcUt5ci8yd0JEQVFj
SUNBb0pDaFFMQ3hRcUhCZ2MNCiBLaW9xS2lvcUtpb3FLaW9xS2lvcUtpb3FLaW9xS2lvcUtpb3FL
aW9xS2lvcUtpb3FLaW9xS2lvcUtpb3FLaW9xS2lyL3dBQVINCiBDQUFqQUIwREFTSUFBaEVCQXhF
Qi84UUFId0FBQVFVQkFRRUJBUUVBQUFBQUFBQUFBQUVDQXdRRkJnY0lDUW9MLzhRQXRSQUENCiBB
Z0VEQXdJRUF3VUZCQVFBQUFGOUFRSURBQVFSQlJJaE1VRUdFMUZoQnlKeEZES0JrYUVJSTBLeHdS
VlMwZkFrTTJKeWdna0sNCiBGaGNZR1JvbEppY29LU28wTlRZM09EazZRMFJGUmtkSVNVcFRWRlZX
VjFoWldtTmtaV1puYUdscWMzUjFkbmQ0ZVhxRGhJV0cNCiBoNGlKaXBLVGxKV1dsNWlabXFLanBL
V21wNmlwcXJLenRMVzJ0N2k1dXNMRHhNWEd4OGpKeXRMVDFOWFcxOWpaMnVIaTQrVGwNCiA1dWZv
NmVyeDh2UDA5ZmIzK1BuNi84UUFId0VBQXdFQkFRRUJBUUVCQVFBQUFBQUFBQUVDQXdRRkJnY0lD
UW9MLzhRQXRSRUENCiBBZ0VDQkFRREJBY0ZCQVFBQVFKM0FBRUNBeEVFQlNFeEJoSkJVUWRoY1JN
aU1vRUlGRUtSb2JIQkNTTXpVdkFWWW5MUkNoWWsNCiBOT0VsOFJjWUdSb21KeWdwS2pVMk56ZzVP
a05FUlVaSFNFbEtVMVJWVmxkWVdWcGpaR1ZtWjJocGFuTjBkWFozZUhsNmdvT0UNCiBoWWFIaUlt
S2twT1VsWmFYbUptYW9xT2twYWFucUttcXNyTzB0YmEzdUxtNndzUEV4Y2JIeU1uSzB0UFUxZGJY
Mk5uYTR1UGsNCiA1ZWJuNk9ucTh2UDA5ZmIzK1BuNi85b0FEQU1CQUFJUkF4RUFQd0QxcnhINGox
UzYxbytIZkNpS2I0S0d1TGwrVXQxUDlmOEENCiBQMHp2K0ZYMmM0ODN4RnJsNWRYQjZzWlFvejda
eldYbytxM3Ryb2tFV2hvSk5mOEFFRTBsdzhqakloVGV3M0gyR0RqOGZwV3cNCiB2d3gwK1ZSY2VK
ZFd1cjI4Zjd6dk50R2ZRWnlmMXJoL2k2dGMzenNsL3dBRSttLzNQM0l6NU9sMHJ5YldqZmtyM3Rx
UXkrRWQNCiBlOExMOXQ4SjZ0TGVScHk5amNuY0hYL1o3WittRDcxMTNobnhGYitKZElXN2hYeXBG
WXh6UXQxamNkUWE1RzU4TDZwNE1qT3ANCiArRkwrYTh0SXZtbjArZHR3WmU1WEhHY2UyZnIwcm50
VzhUdm8rdFBxZWdCVXQ5WnQ0N2wwYm9yZ3NwL0hJT2ZlbHoreTZXWGINCiBmNW9Udzd4eXNwS1V1
a3JXZm1wTDAxVDhqb0xtRnZDK3Y2Z2RPdC9NdVhodDdYVGd3NEJrZVFuOEFWSlAwclV0L2h0cDky
djINCiBqeEpQY2FyZXlETWtra3pLQWZSUXBHQldoNHVzcHByTzB2TGRTWmJLNVdadGpiVHR3VkpC
d2VnWW5vUndhdFcrbzNDUWdQTkUNCiB4SS81Ym9ZMi9NWlZ2cXZGYXFtbEpwcTY2ZGppbGlxMHFh
blRkcFBSdGI2SmRlM1gxWnpkeHBWeDRDbGp2OUx1cHB0RloxanUNCiA3T1o5M2toamp6RVBzU01q
L0lQRGZoQ3gxQ3d1R3ZvTXh4WGs4ZHVDT2lDUS93QmMxYThTaSsxYXdHbkpJWlB0amlJTEVoalEN
CiBBbmtsamt0Z1pQR0I2K2xkakZHSVlsUkZBQUZPTk9MazFiUkNxNHFyVG9xWE43N2VyVzlsdGZ6
MVpLUnhYTTYvUEpwRWFmMmMNCiA1aERubFJ5T3ZZSElINFVVVnJQNFdjR0hWNXBNMXROZ2pNWXVT
dTZaMUdYWWtuSG9QUWV3NHJRb29xMXNaMWZqWi8vWg0KDQpYLU1TLU9MLURFU0lHTjtDSEFSU0VU
PXV0Zi04OjxjYXJkIHhtbG5zPSJodHRwOi8vc2NoZW1hcy5taWNyb3NvZnQuY29tL29mZmljZS9v
dXRsb29rLzEyL2VsZWN0cm9uaWNidXNpbmVzc2NhcmRzIiB2ZXI9IjEuMCIgbGF5b3V0PSJsZWZ0
IiBiZ2NvbG9yPSJmZmZmZmYiPjxpbWcgeG1sbnM9IiIgYWxpZ249InRsZWZ0IiBhcmVhPSIxNSIg
dXNlPSJjYXJkcGljdHVyZSIvPjxmbGQgeG1sbnM9IiIgcHJvcD0ibmFtZSIgYWxpZ249ImxlZnQi
IGRpcj0ibHRyIiBzdHlsZT0iYiIgY29sb3I9IjAwMDAwMCIgc2l6ZT0iMTAiLz48ZmxkIHhtbG5z
PSIiIHByb3A9InRpdGxlIiBhbGlnbj0ibGVmdCIgZGlyPSJsdHIiIGNvbG9yPSIwMDAwMDAiIHNp
emU9IjgiLz48ZmxkIHhtbG5zPSIiIHByb3A9ImJsYW5rIiBzaXplPSI4Ii8+PGZsZCB4bWxucz0i
IiBwcm9wPSJvcmciIGFsaWduPSJsZWZ0IiBkaXI9Imx0ciIgY29sb3I9IjAwMDAwMCIgc2l6ZT0i
OCIvPjxmbGQgeG1sbnM9IiIgcHJvcD0idGVsd29yayIgYWxpZ249ImxlZnQiIGRpcj0ibHRyIiBj
b2xvcj0iMDAwMDAwIiBzaXplPSI4Ij48bGFiZWwgYWxpZ249ImxlZnQiIGNvbG9yPSI2MjYyNjIi
Pm9mZmljZSA8L2xhYmVsPjwvZmxkPjxmbGQgeG1sbnM9IiIgcHJvcD0idGVsb3JnIiBhbGlnbj0i
bGVmdCIgZGlyPSJsdHIiIGNvbG9yPSIwMDAwMDAiIHNpemU9IjgiPjxsYWJlbCBhbGlnbj0ibGVm
dCIgY29sb3I9IjYyNjI2MiI+YTIgICAgICAgPC9sYWJlbD48L2ZsZD48ZmxkIHhtbG5zPSIiIHBy
b3A9InRlbGNlbGwiIGFsaWduPSJsZWZ0IiBkaXI9Imx0ciIgY29sb3I9IjAwMDAwMCIgc2l6ZT0i
OCI+PGxhYmVsIGFsaWduPSJsZWZ0IiBjb2xvcj0iNjI2MjYyIj5tb2JpbGU8L2xhYmVsPjwvZmxk
PjxmbGQgeG1sbnM9IiIgcHJvcD0iZW1haWwiIGFsaWduPSJsZWZ0IiBkaXI9Imx0ciIgY29sb3I9
IjAwMDAwMCIgc2l6ZT0iOCI+PGxhYmVsIGFsaWduPSJsZWZ0IiBjb2xvcj0iNjI2MjYyIj5lbWFp
bCAgIDwvbGFiZWw+PC9mbGQ+PGZsZCB4bWxucz0iIiBwcm9wPSJpbSIgYWxpZ249ImxlZnQiIGRp
cj0ibHRyIiBjb2xvcj0iMDAwMDAwIiBzaXplPSI4Ij48bGFiZWwgYWxpZ249ImxlZnQiIGNvbG9y
PSI2MjYyNjIiPnRhbGsgICAgIDwvbGFiZWw+PC9mbGQ+PGZsZCB4bWxucz0iIiBwcm9wPSJhZGRy
d29yayIgYWxpZ249ImxlZnQiIGRpcj0ibHRyIiBjb2xvcj0iMDAwMDAwIiBzaXplPSI4Ii8+PGZs
ZCB4bWxucz0iIiBwcm9wPSJ3ZWJ3b3JrIiBhbGlnbj0ibGVmdCIgZGlyPSJsdHIiIGNvbG9yPSIw
MDAwMDAiIHNpemU9IjgiLz48ZmxkIHhtbG5zPSIiIHByb3A9ImRlcHQiIGFsaWduPSJsZWZ0IiBk
aXI9Imx0ciIgY29sb3I9IjAwMDAwMCIgc2l6ZT0iOCIvPjxmbGQgeG1sbnM9IiIgcHJvcD0iYmxh
bmsiIHNpemU9IjgiLz48ZmxkIHhtbG5zPSIiIHByb3A9ImJsYW5rIiBzaXplPSI4Ii8+PGZsZCB4
bWxucz0iIiBwcm9wPSJibGFuayIgc2l6ZT0iOCIvPjxmbGQgeG1sbnM9IiIgcHJvcD0iYmxhbmsi
IHNpemU9IjgiLz48L2NhcmQ+DQpSRVY6MjAxMTA4MDlUMTcwNjI2Wg0KRU5EOlZDQVJEDQo=


--_004_66CA070CE60D374FB9F56957F4E00BBA14E22944gbplmail01genba_--


