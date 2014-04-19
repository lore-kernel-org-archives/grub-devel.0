Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WbJ7e-0006ZI-4F
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2014 20:27:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45006)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJ7V-00064g-Va
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:27:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJ7F-0003N5-UQ
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:27:01 -0400
Received: from mga02.intel.com ([134.134.136.20]:13949)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJ7F-0003M7-B0
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:26:45 -0400
Received: from orsmga002.jf.intel.com ([10.7.209.21])
	by orsmga101.jf.intel.com with ESMTP; 18 Apr 2014 17:26:43 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,886,1389772800"; 
	d="scan'208,217";a="523663388"
Received: from orsmsx101.amr.corp.intel.com ([10.22.225.128])
	by orsmga002.jf.intel.com with ESMTP; 18 Apr 2014 17:26:43 -0700
Received: from orsmsx116.amr.corp.intel.com (10.22.240.14) by
	ORSMSX101.amr.corp.intel.com (10.22.225.128) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Fri, 18 Apr 2014 17:26:43 -0700
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.79]) by
	ORSMSX116.amr.corp.intel.com ([10.22.240.14]) with mapi id
	14.03.0123.003; Fri, 18 Apr 2014 17:26:43 -0700
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RFC Patch [2/2] PXE Add support for proxy DHCP -- EFI Code
Thread-Topic: RFC Patch [2/2] PXE Add support for proxy DHCP -- EFI Code
Thread-Index: Ac9bZglCNA86CvwGQtueQhfAg4mQzQ==
Date: Sat, 19 Apr 2014 00:26:43 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA5329797665E0E@ORSMSX109.amr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.139]
Content-Type: multipart/alternative;
	boundary="_000_6D165E863E048E4D86C25F15CEA5329797665E0EORSMSX109amrcor_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 134.134.136.20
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
X-List-Received-Date: Sat, 19 Apr 2014 00:27:08 -0000

--_000_6D165E863E048E4D86C25F15CEA5329797665E0EORSMSX109amrcor_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hello:

Here is the uEFI specific portion. I have tested it on three different plat=
forms without issue.

~joe


diff -Naur grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c grub-2.02~bet=
a2-jtm-clean/grub-core/net/drivers/efi/efinet.c
--- grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c 2013-12-24 11:29:27.=
000000000 -0500
+++ grub-2.02~beta2-jtm-clean/grub-core/net/drivers/efi/efinet.c        201=
4-04-18 19:26:44.862208600 -0400
@@ -223,6 +223,7 @@
{
   struct grub_net_card *card;
   grub_efi_device_path_t *dp;
+  struct grub_net_bootp_packet *combined_bootp =3D NULL;
   dp =3D grub_efi_get_device_path (hnd);
   if (! dp)
@@ -245,11 +246,22 @@
     if (! pxe)
       continue;
     pxe_mode =3D pxe->mode;
-    grub_net_configure_by_dhcp_ack (card->name, card, 0,
-                                                                  (struct =
grub_net_bootp_packet *)
-                                                                  &pxe_mod=
e->dhcp_ack,
-                                                                  sizeof (=
pxe_mode->dhcp_ack),
-                                                                  1, devic=
e, path);
+    if (pxe_mode->proxy_offer_received)
+      {
+             combined_bootp =3D grub_zalloc (sizeof (*combined_bootp));
+        grub_net_merge_dhcp_ack (combined_bootp, (struct grub_net_bootp_pa=
cket *) pxe_mode->proxy_offer);
+        grub_net_merge_dhcp_ack (combined_bootp, (struct grub_net_bootp_pa=
cket *) pxe_mode->dhcp_ack);
+        grub_net_configure_by_dhcp_ack (card->name, card, 0,
+                                        combined_bootp,
+                                                                     sizeo=
f (combined_bootp),
+                                                                          =
   1, device, path);
+      }
+    else
+      grub_net_configure_by_dhcp_ack (card->name, card, 0,
+                                                                   (struct=
 grub_net_bootp_packet *)
+                                                                   &pxe_mo=
de->dhcp_ack,
+                                                                   sizeof =
(pxe_mode->dhcp_ack),
+                                                                   1, devi=
ce, path);
     return;
   }
}
diff -Naur grub-2.02~beta2/include/grub/efi/api.h grub-2.02~beta2-jtm-clean=
/include/grub/efi/api.h
--- grub-2.02~beta2/include/grub/efi/api.h         2013-12-24 12:04:54.0000=
00000 -0500
+++ grub-2.02~beta2-jtm-clean/include/grub/efi/api.h 2014-04-18 19:26:44.86=
6208600 -0400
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




--_000_6D165E863E048E4D86C25F15CEA5329797665E0EORSMSX109amrcor_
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
<p class=3D"MsoNormal">Hello:<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Here is the uEFI specific portion. I have tested it =
on three different platforms without issue.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">~joe<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">diff -Naur grub-2.02~beta2/grub-core/net/drivers/efi=
/efinet.c grub-2.02~beta2-jtm-clean/grub-core/net/drivers/efi/efinet.c<o:p>=
</o:p></p>
<p class=3D"MsoNormal">--- grub-2.02~beta2/grub-core/net/drivers/efi/efinet=
.c 2013-12-24 11:29:27.000000000 -0500<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&#43;&#43; grub-2.02~beta2-jtm-clean/grub-core/=
net/drivers/efi/efinet.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2014-04-=
18 19:26:44.862208600 -0400<o:p></o:p></p>
<p class=3D"MsoNormal">@@ -223,6 &#43;223,7 @@<o:p></o:p></p>
<p class=3D"MsoNormal">{<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; struct grub_net_card *card;<o:p></o:p><=
/p>
<p class=3D"MsoNormal">&nbsp;&nbsp; grub_efi_device_path_t *dp;<o:p></o:p><=
/p>
<p class=3D"MsoNormal">&#43;&nbsp; struct grub_net_bootp_packet *combined_b=
ootp =3D NULL;<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;dp =3D grub_efi_get_device_path (h=
nd);<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; if (! dp)<o:p></o:p></p>
<p class=3D"MsoNormal">@@ -245,11 &#43;246,22 @@<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;&nbsp; if (! pxe)<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; continue;<o:p><=
/o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;&nbsp; pxe_mode =3D pxe-&gt;mode;<=
o:p></o:p></p>
<p class=3D"MsoNormal">-&nbsp;&nbsp;&nbsp; grub_net_configure_by_dhcp_ack (=
card-&gt;name, card, 0,<o:p></o:p></p>
<p class=3D"MsoNormal">-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (struct grub_net_bootp_packet *)<o:p></o=
:p></p>
<p class=3D"MsoNormal">-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &amp;pxe_mode-&gt;dhcp_ack,<o:p></o:p></=
p>
<p class=3D"MsoNormal">-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; sizeof (pxe_mode-&gt;dhcp_ack),<o:p></o:=
p></p>
<p class=3D"MsoNormal">-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 1, device, path);<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; if (pxe_mode-&gt;proxy_offer=
_received)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp; combined_bootp =3D grub_zalloc (sizeof (*combined=
_bootp));<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub=
_net_merge_dhcp_ack (combined_bootp, (struct grub_net_bootp_packet *) pxe_m=
ode-&gt;proxy_offer);<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub=
_net_merge_dhcp_ack (combined_bootp, (struct grub_net_bootp_packet *) pxe_m=
ode-&gt;dhcp_ack);<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub=
_net_configure_by_dhcp_ack (card-&gt;name, card, 0,<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; combined_bootp,<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sizeof (combined_b=
ootp),<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1, device, path);<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; else<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_net_configu=
re_by_dhcp_ack (card-&gt;name, card, 0,<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(struct grub_net_bootp_packet =
*)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &amp;pxe_mode-&gt;dhcp_ack,<o:=
p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sizeof (pxe_mode-&gt;dhcp_ack)=
,<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1, device, path);<o:p></o:p></=
p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;&nbsp; return;<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; }<o:p></o:p></p>
<p class=3D"MsoNormal">}<o:p></o:p></p>
<p class=3D"MsoNormal">diff -Naur grub-2.02~beta2/include/grub/efi/api.h gr=
ub-2.02~beta2-jtm-clean/include/grub/efi/api.h<o:p></o:p></p>
<p class=3D"MsoNormal">--- grub-2.02~beta2/include/grub/efi/api.h&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2013-12-24 12:04:54.000000000 -0500<=
o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&#43;&#43; grub-2.02~beta2-jtm-clean/include/gr=
ub/efi/api.h 2014-04-18 19:26:44.866208600 -0400<o:p></o:p></p>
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
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
</body>
</html>

--_000_6D165E863E048E4D86C25F15CEA5329797665E0EORSMSX109amrcor_--

