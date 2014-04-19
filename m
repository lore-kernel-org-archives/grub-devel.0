Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WbJ7X-0006CZ-R2
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2014 20:27:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44981)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJ7Q-0005wC-8r
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:27:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJ7F-0003Mg-4u
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:26:56 -0400
Received: from mga02.intel.com ([134.134.136.20]:13949)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJ7E-0003M7-Lp
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:26:45 -0400
Received: from orsmga002.jf.intel.com ([10.7.209.21])
	by orsmga101.jf.intel.com with ESMTP; 18 Apr 2014 17:26:42 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,886,1389772800"; 
	d="scan'208,217";a="523663386"
Received: from orsmsx109.amr.corp.intel.com ([10.22.240.7])
	by orsmga002.jf.intel.com with ESMTP; 18 Apr 2014 17:26:42 -0700
Received: from orsmsx114.amr.corp.intel.com (10.22.240.10) by
	ORSMSX109.amr.corp.intel.com (10.22.240.7) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Fri, 18 Apr 2014 17:26:42 -0700
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.79]) by
	ORSMSX114.amr.corp.intel.com ([10.22.240.10]) with mapi id
	14.03.0123.003; Fri, 18 Apr 2014 17:26:42 -0700
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RFC Patch [1/2] PXE Add support for proxy DHCP -- Common Code
Thread-Topic: RFC Patch [1/2] PXE Add support for proxy DHCP -- Common Code
Thread-Index: Ac9bZghmHHNO8KqCQJq39Qurr9v5qA==
Date: Sat, 19 Apr 2014 00:26:42 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA5329797665E04@ORSMSX109.amr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.139]
Content-Type: multipart/alternative;
	boundary="_000_6D165E863E048E4D86C25F15CEA5329797665E04ORSMSX109amrcor_"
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
X-List-Received-Date: Sat, 19 Apr 2014 00:27:02 -0000

--_000_6D165E863E048E4D86C25F15CEA5329797665E04ORSMSX109amrcor_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hello:

This patch adds support for merging data from 2 different dhcp packets into=
 a single source with precedence based on PXE and uEFI specs.

~joe


diff -Naur grub-2.02~beta2/grub-core/net/bootp.c grub-2.02~beta2-jtm-clean/=
grub-core/net/bootp.c
--- grub-2.02~beta2/grub-core/net/bootp.c        2013-12-24 11:40:31.000000=
000 -0500
+++ grub-2.02~beta2-jtm-clean/grub-core/net/bootp.c                2014-04-=
18 19:26:44.862208600 -0400
@@ -161,6 +161,42 @@
 #define OFFSET_OF(x, y) ((grub_size_t)((grub_uint8_t *)((y)->x) - (grub_ui=
nt8_t *)(y)))
+void grub_net_merge_dhcp_ack (struct grub_net_bootp_packet *target,
+                              struct grub_net_bootp_packet *source)
+{
+  if (source->opcode)
+    target->opcode =3D source->opcode;
+  if (source->hw_type)
+    target->hw_type =3D source->hw_type;
+  if (source->hw_len)
+    target->hw_len =3D source->hw_len;
+  if (source->gate_hops)
+    target->gate_hops =3D source->gate_hops;
+  if (source->ident)
+    target->ident =3D source->ident;
+  if (source->seconds)
+    target->seconds =3D source->seconds;
+  if (source->flags)
+    target->flags =3D source->flags;
+  if (source->client_ip)
+    target->client_ip =3D source->client_ip;
+  if (source->your_ip)
+    target->your_ip =3D source->your_ip;
+  if (source->server_ip)
+    target->server_ip =3D source->server_ip;
+  if (source->gateway_ip)
+    target->gateway_ip =3D source->gateway_ip;
+  if (source->mac_addr)
+    grub_memcpy (&target->mac_addr, &source->mac_addr, 6);
+  if (source->server_name[0])
+    grub_memcpy (&target->server_name, &source->server_name, 64);
+  if (source->boot_file[0])
+    grub_memcpy (&target->boot_file, &source->boot_file, 128);
+  if (source->vendor[0])
+    grub_memcpy (&target->vendor, &source->vendor, 60);
+}
+
+
struct grub_net_network_level_interface *
grub_net_configure_by_dhcp_ack (const char *name,
                                                               struct grub_=
net_card *card,
diff -Naur grub-2.02~beta2/include/grub/net.h grub-2.02~beta2-jtm-clean/inc=
lude/grub/net.h
--- grub-2.02~beta2/include/grub/net.h               2013-12-24 11:40:31.00=
0000000 -0500
+++ grub-2.02~beta2-jtm-clean/include/grub/net.h       2014-04-18 19:26:44.=
866208600 -0400
@@ -415,7 +415,7 @@
   grub_net_bootp_mac_addr_t mac_addr;
   char server_name[64];
   char boot_file[128];
-  grub_uint8_t vendor[0];
+  grub_uint8_t vendor[60];
} GRUB_PACKED;
 #define               GRUB_NET_BOOTP_RFC1048_MAGIC_0              0x63
@@ -436,6 +436,10 @@
     GRUB_NET_BOOTP_END =3D 0xff
   };
+void
+grub_net_merge_dhcp_ack (struct grub_net_bootp_packet *target,
+                                             struct grub_net_bootp_packet =
*source);
+
struct grub_net_network_level_interface *
grub_net_configure_by_dhcp_ack (const char *name,
                                                               struct grub_=
net_card *card,


--_000_6D165E863E048E4D86C25F15CEA5329797665E04ORSMSX109amrcor_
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
<p class=3D"MsoNormal">This patch adds support for merging data from 2 diff=
erent dhcp packets into a single source with precedence based on PXE and uE=
FI specs.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">~joe<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">diff -Naur grub-2.02~beta2/grub-core/net/bootp.c gru=
b-2.02~beta2-jtm-clean/grub-core/net/bootp.c<o:p></o:p></p>
<p class=3D"MsoNormal">--- grub-2.02~beta2/grub-core/net/bootp.c&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2013-12-24 11:40:31.000000000 -0500<o:p></o=
:p></p>
<p class=3D"MsoNormal">&#43;&#43;&#43; grub-2.02~beta2-jtm-clean/grub-core/=
net/bootp.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp; 2014-04-18 19:26:44.862208600 -0400<o:p></o:p></=
p>
<p class=3D"MsoNormal">@@ -161,6 &#43;161,42 @@<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;#define OFFSET_OF(x, y) ((grub_size_t)((grub_u=
int8_t *)((y)-&gt;x) - (grub_uint8_t *)(y)))<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p></o:p></p>
<p class=3D"MsoNormal">&#43;void grub_net_merge_dhcp_ack (struct grub_net_b=
ootp_packet *target,<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struct grub_net_bootp_=
packet *source)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;{<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;opcode)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; target-&gt;opcode =3D source=
-&gt;opcode;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;hw_type)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; target-&gt;hw_type =3D sourc=
e-&gt;hw_type;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;hw_len)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; target-&gt;hw_len =3D source=
-&gt;hw_len;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;gate_hops)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; target-&gt;gate_hops =3D sou=
rce-&gt;gate_hops;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;ident)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; target-&gt;ident =3D source-=
&gt;ident;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;seconds)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; target-&gt;seconds =3D sourc=
e-&gt;seconds;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;flags)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; target-&gt;flags =3D source-=
&gt;flags;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;client_ip)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; target-&gt;client_ip =3D sou=
rce-&gt;client_ip;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;your_ip)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; target-&gt;your_ip =3D sourc=
e-&gt;your_ip;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;server_ip)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; target-&gt;server_ip =3D sou=
rce-&gt;server_ip;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;gateway_ip)<o:p></o:p></p=
>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; target-&gt;gateway_ip =3D so=
urce-&gt;gateway_ip;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;mac_addr)<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; grub_memcpy (&amp;target-&gt=
;mac_addr, &amp;source-&gt;mac_addr, 6);<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;server_name[0])<o:p></o:p=
></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; grub_memcpy (&amp;target-&gt=
;server_name, &amp;source-&gt;server_name, 64);<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;boot_file[0])<o:p></o:p><=
/p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; grub_memcpy (&amp;target-&gt=
;boot_file, &amp;source-&gt;boot_file, 128);<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; if (source-&gt;vendor[0])<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp; grub_memcpy (&amp;target-&gt=
;vendor, &amp;source-&gt;vendor, 60);<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;}<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;<o:p></o:p></p>
<p class=3D"MsoNormal">struct grub_net_network_level_interface *<o:p></o:p>=
</p>
<p class=3D"MsoNormal">grub_net_configure_by_dhcp_ack (const char *name,<o:=
p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; struct grub_net_card *card,<o:p></o:p></p>
<p class=3D"MsoNormal">diff -Naur grub-2.02~beta2/include/grub/net.h grub-2=
.02~beta2-jtm-clean/include/grub/net.h<o:p></o:p></p>
<p class=3D"MsoNormal">--- grub-2.02~beta2/include/grub/net.h&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2013=
-12-24 11:40:31.000000000 -0500<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&#43;&#43; grub-2.02~beta2-jtm-clean/include/gr=
ub/net.h&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2014-04-18 19:26:44.866208600 =
-0400<o:p></o:p></p>
<p class=3D"MsoNormal">@@ -415,7 &#43;415,7 @@<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; grub_net_bootp_mac_addr_t mac_addr;<o:p=
></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; char server_name[64];<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; char boot_file[128];<o:p></o:p></p>
<p class=3D"MsoNormal">-&nbsp; grub_uint8_t vendor[0];<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_uint8_t vendor[60];<o:p></o:p></p>
<p class=3D"MsoNormal">} GRUB_PACKED;<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;#define&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GRUB_NET_BOOTP_RFC1048_MAGIC_=
0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp; 0x63<o:p></o:p></p>
<p class=3D"MsoNormal">@@ -436,6 &#43;436,10 @@<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;&nbsp; GRUB_NET_BOOTP_END =3D 0xff=
<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp; };<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p></o:p></p>
<p class=3D"MsoNormal">&#43;void <o:p></o:p></p>
<p class=3D"MsoNormal">&#43;grub_net_merge_dhcp_ack (struct grub_net_bootp_=
packet *target,<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struct =
grub_net_bootp_packet *source);<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;<o:p></o:p></p>
<p class=3D"MsoNormal">struct grub_net_network_level_interface *<o:p></o:p>=
</p>
<p class=3D"MsoNormal">grub_net_configure_by_dhcp_ack (const char *name,<o:=
p></o:p></p>
<p class=3D"MsoNormal">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; struct grub_net_card *card,<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
</body>
</html>

--_000_6D165E863E048E4D86C25F15CEA5329797665E04ORSMSX109amrcor_--

