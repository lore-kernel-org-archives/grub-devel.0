Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WD2U3-00085t-VA
	for mharc-grub-devel@gnu.org; Mon, 10 Feb 2014 20:49:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57408)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WD2Tw-00084u-D4
	for grub-devel@gnu.org; Mon, 10 Feb 2014 20:49:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WD2Tq-00073T-7h
	for grub-devel@gnu.org; Mon, 10 Feb 2014 20:49:52 -0500
Received: from mga01.intel.com ([192.55.52.88]:9802)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WD2Tp-00073C-Pm
	for grub-devel@gnu.org; Mon, 10 Feb 2014 20:49:46 -0500
Received: from fmsmga002.fm.intel.com ([10.253.24.26])
	by fmsmga101.fm.intel.com with ESMTP; 10 Feb 2014 17:49:44 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.95,821,1384329600"; 
	d="scan'208,217";a="479368386"
Received: from orsmsx104.amr.corp.intel.com ([10.22.225.131])
	by fmsmga002.fm.intel.com with ESMTP; 10 Feb 2014 17:49:43 -0800
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.231]) by
	ORSMSX104.amr.corp.intel.com ([169.254.3.105]) with mapi id
	14.03.0123.003; Mon, 10 Feb 2014 17:49:43 -0800
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: [PATCHv2] EFI - PXE - include details from proxy (altserviceboot)
	offer when available
Thread-Topic: [PATCHv2] EFI - PXE - include details from proxy
	(altserviceboot) offer when available
Thread-Index: Ac8myeXeA3Tv40mwReatdprqbSXl2Q==
Date: Tue, 11 Feb 2014 01:49:43 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA5329787074ED3@ORSMSX109.amr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.139]
Content-Type: multipart/alternative;
	boundary="_000_6D165E863E048E4D86C25F15CEA5329787074ED3ORSMSX109amrcor_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.88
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
X-List-Received-Date: Tue, 11 Feb 2014 01:49:58 -0000

--_000_6D165E863E048E4D86C25F15CEA5329787074ED3ORSMSX109amrcor_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Updated efi api.h with more of pxe mode structure. Definitions from uEFI sp=
ecification v2.4 errata A.

I had to update the typedef for grub_efi_ip_address_t, but it did not seem =
to be used anywhere at this point.

There is a minor issue that it is still not capturing the file name. It is =
beyond my skill level to track down exactly why and fix it safely.

Please let me know if there is anything more I can do.

~joe

diff -Naur grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c grub-2.02~bet=
a2-bug41488-jtm/grub-core/net/drivers/efi/efinet.c
--- grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c 2013-12-24 11:29:27.=
000000000 -0500
+++ grub-2.02~beta2-bug41488-jtm/grub-core/net/drivers/efi/efinet.c        =
        2014-02-10 20:21:29.342895600 -0500
@@ -250,6 +250,12 @@
                                                                   &pxe_mod=
e->dhcp_ack,
                                                                   sizeof (=
pxe_mode->dhcp_ack),
                                                                   1, devic=
e, path);
+    if (pxe_mode->proxy_offer_received)
+      grub_net_configure_by_dhcp_ack (card->name, card, 0,
+                                                                 (struct g=
rub_net_bootp_packet *)
+                                                                 &pxe_mode=
->proxy_offer,
+                                                                 sizeof (p=
xe_mode->proxy_offer),
+                                                                 1, device=
, path);
     return;
   }
}
diff -Naur grub-2.02~beta2/include/grub/efi/api.h grub-2.02~beta2-bug41488-=
jtm/include/grub/efi/api.h
--- grub-2.02~beta2/include/grub/efi/api.h         2013-12-24 12:04:54.0000=
00000 -0500
+++ grub-2.02~beta2-bug41488-jtm/include/grub/efi/api.h        2014-02-10 2=
0:30:32.754895600 -0500
@@ -526,7 +526,7 @@
typedef grub_uint8_t grub_efi_mac_address_t[32];
typedef grub_uint8_t grub_efi_ipv4_address_t[4];
typedef grub_uint16_t grub_efi_ipv6_address_t[8];
-typedef grub_uint8_t grub_efi_ip_address_t[8] __attribute__ ((aligned(4)))=
;
+typedef grub_uint8_t grub_efi_ip_address_t[16] __attribute__ ((aligned(4))=
);
typedef grub_efi_uint64_t grub_efi_physical_address_t;
typedef grub_efi_uint64_t grub_efi_virtual_address_t;
@@ -1342,12 +1342,33 @@
 typedef struct grub_efi_pxe_mode
{
-  grub_uint8_t unused[52];
+  grub_uint8_t started;
+  grub_uint8_t ipv6_available;
+  grub_uint8_t ipv6_supported;
+  grub_uint8_t using_ipv6;
+  grub_uint8_t bis_supported;
+  grub_uint8_t bis_detected;
+  grub_uint8_t auto_arp;
+  grub_uint8_t send_guid;
+  grub_uint8_t dhcp_discover_valid;
+  grub_uint8_t dhcp_ack_received;
+  grub_uint8_t proxy_offer_received;
+  grub_uint8_t pxe_discover_valid;
+  grub_uint8_t pxe_reply_received;
+  grub_uint8_t pxe_bis_reply_received;
+  grub_uint8_t icmp_error_received;
+  grub_uint8_t tftp_error_received;
+  grub_uint8_t make_callbacks;
+  grub_uint8_t ttl;
+  grub_uint8_t tos;
+  grub_efi_ip_address_t station_ip;
+  grub_efi_ip_address_t subnet_mask;
   grub_efi_pxe_packet_t dhcp_discover;
   grub_efi_pxe_packet_t dhcp_ack;
   grub_efi_pxe_packet_t proxy_offer;
   grub_efi_pxe_packet_t pxe_discover;
   grub_efi_pxe_packet_t pxe_reply;
+  grub_efi_pxe_packet_t pxe_bis_reply;
} grub_efi_pxe_mode_t;
 typedef struct grub_efi_pxe


--_000_6D165E863E048E4D86C25F15CEA5329787074ED3ORSMSX109amrcor_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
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
	color:#0563C1;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:#954F72;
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
<body lang=3D"EN-US" link=3D"#0563C1" vlink=3D"#954F72">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Updated efi api.h with more of pxe mode structure. D=
efinitions from uEFI specification v2.4 errata A.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">I had to update the typedef for grub_efi_ip_address_=
t, but it did not seem to be used anywhere at this point.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">There is a minor issue that it is still not capturin=
g the file name. It is beyond my skill level to track down exactly why and =
fix it safely.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Please let me know if there is anything more I can d=
o.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">~joe<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">diff -Naur grub-2.02~beta2/grub-core/net/drivers/efi=
/efinet.c grub-2.02~beta2-bug41488-jtm/grub-core/net/drivers/efi/efinet.c<o=
:p></o:p></p>
<p class=3D"MsoNormal">--- grub-2.02~beta2/grub-core/net/drivers/efi/efinet=
.c 2013-12-24 11:29:27.000000000 -0500<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&#43;&#43; grub-2.02~beta2-bug41488-jtm/grub-co=
re/net/drivers/efi/efinet.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2014-02-10 20:21:29.342895600 -0=
500<o:p></o:p></p>
<p class=3D"MsoNormal">@@ -250,6 &#43;250,12 @@<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&amp;pxe_mode-&gt;dhcp_ack,<o:=
p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;sizeof (pxe_mode-&gt;dhcp_ack)=
,<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;1, device, path);<o:p></o:p></=
p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; if (pxe_mode-&gt;proxy_offer=
_received)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_net_configu=
re_by_dhcp_ack (card-&gt;name, card, 0,<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (struct grub_net_bootp_packet *)<o:p></o:p=
></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &amp;pxe_mode-&gt;proxy_offer,<o:p></o:p><=
/p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; sizeof (pxe_mode-&gt;proxy_offer),<o:p></o=
:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 1, device, path);<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;&nbsp; return;<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; }<o:p></o:p></p>
<p class=3D"MsoNormal">}<o:p></o:p></p>
<p class=3D"MsoNormal">diff -Naur grub-2.02~beta2/include/grub/efi/api.h gr=
ub-2.02~beta2-bug41488-jtm/include/grub/efi/api.h<o:p></o:p></p>
<p class=3D"MsoNormal">--- grub-2.02~beta2/include/grub/efi/api.h&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2013-12-24 12:04:54.000000000 -0500<=
o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&#43;&#43; grub-2.02~beta2-bug41488-jtm/include=
/grub/efi/api.h&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2014-02-10 20:30:=
32.754895600 -0500<o:p></o:p></p>
<p class=3D"MsoNormal">@@ -526,7 &#43;526,7 @@<o:p></o:p></p>
<p class=3D"MsoNormal">typedef grub_uint8_t grub_efi_mac_address_t[32];<o:p=
></o:p></p>
<p class=3D"MsoNormal">typedef grub_uint8_t grub_efi_ipv4_address_t[4];<o:p=
></o:p></p>
<p class=3D"MsoNormal">typedef grub_uint16_t grub_efi_ipv6_address_t[8];<o:=
p></o:p></p>
<p class=3D"MsoNormal">-typedef grub_uint8_t grub_efi_ip_address_t[8] __att=
ribute__ ((aligned(4)));<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;typedef grub_uint8_t grub_efi_ip_address_t[16] =
__attribute__ ((aligned(4)));<o:p></o:p></p>
<p class=3D"MsoNormal">typedef grub_efi_uint64_t grub_efi_physical_address_=
t;<o:p></o:p></p>
<p class=3D"MsoNormal">typedef grub_efi_uint64_t grub_efi_virtual_address_t=
;<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p></o:p></p>
<p class=3D"MsoNormal">@@ -1342,12 &#43;1342,33 @@<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;typedef struct grub_efi_pxe_mode<o:p></o:p></p=
>
<p class=3D"MsoNormal">{<o:p></o:p></p>
<p class=3D"MsoNormal">-&nbsp; grub_uint8_t unused[52];<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t started;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t ipv6_available;<o:p></o:p><=
/p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t ipv6_supported;<o:p></o:p><=
/p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t using_ipv6;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t bis_supported;<o:p></o:p></=
p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t bis_detected;<o:p></o:p></p=
>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t auto_arp;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t send_guid;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t dhcp_discover_valid;<o:p></=
o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t dhcp_ack_received;<o:p></o:=
p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t proxy_offer_received;<o:p><=
/o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t pxe_discover_valid;<o:p></o=
:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t pxe_reply_received;<o:p></o=
:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t pxe_bis_reply_received;<o:p=
></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t icmp_error_received;<o:p></=
o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t tftp_error_received;<o:p></=
o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t make_callbacks;<o:p></o:p><=
/p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t ttl;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t tos;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_efi_ip_address_t station_ip;<o:p></=
o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_efi_ip_address_t subnet_mask;<o:p><=
/o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; grub_efi_pxe_packet_t dhcp_discover;<o:=
p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; grub_efi_pxe_packet_t dhcp_ack;<o:p></o=
:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; grub_efi_pxe_packet_t proxy_offer;<o:p>=
</o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; grub_efi_pxe_packet_t pxe_discover;<o:p=
></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; grub_efi_pxe_packet_t pxe_reply;<o:p></=
o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_efi_pxe_packet_t pxe_bis_reply;<o:p=
></o:p></p>
<p class=3D"MsoNormal">} grub_efi_pxe_mode_t;<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;typedef struct grub_efi_pxe<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
</body>
</html>

--_000_6D165E863E048E4D86C25F15CEA5329787074ED3ORSMSX109amrcor_--

