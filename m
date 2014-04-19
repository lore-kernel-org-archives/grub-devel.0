Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WbJEY-0001Iq-KC
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2014 20:34:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45842)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJER-0001Ig-QJ
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:34:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJEL-0005u2-MR
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:34:11 -0400
Received: from mga01.intel.com ([192.55.52.88]:23284)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJEL-0005ts-HJ
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:34:05 -0400
Received: from fmsmga002.fm.intel.com ([10.253.24.26])
	by fmsmga101.fm.intel.com with ESMTP; 18 Apr 2014 17:34:04 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,886,1389772800"; d="scan'208";a="523152070"
Received: from orsmsx102.amr.corp.intel.com ([10.22.225.129])
	by fmsmga002.fm.intel.com with ESMTP; 18 Apr 2014 17:34:04 -0700
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.79]) by
	ORSMSX102.amr.corp.intel.com ([169.254.1.200]) with mapi id
	14.03.0123.003; Fri, 18 Apr 2014 17:34:04 -0700
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RFC Patch [1/2] PXE Add support for proxy DHCP -- Common Code
Thread-Topic: RFC Patch [1/2] PXE Add support for proxy DHCP -- Common Code
Thread-Index: Ac9bZghmHHNO8KqCQJq39Qurr9v5qA==
Date: Sat, 19 Apr 2014 00:34:04 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA5329797665E50@ORSMSX109.amr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.139]
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Sat, 19 Apr 2014 00:34:18 -0000

Sorry about the HTML in previous message.

Hello:

This patch adds support for merging data from 2 different dhcp packets into=
 a single source with precedence based on PXE and uEFI specs.

~joe


diff -Naur grub-2.02~beta2/grub-core/net/bootp.c grub-2.02~beta2-jtm-clean/=
grub-core/net/bootp.c
--- grub-2.02~beta2/grub-core/net/bootp.c=A0=A0=A0=A0=A0=A0=A0 2013-12-24 1=
1:40:31.000000000 -0500
+++ grub-2.02~beta2-jtm-clean/grub-core/net/bootp.c=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 2014-04-18 19:26:44.862208600 -0400
@@ -161,6 +161,42 @@

=A0#define OFFSET_OF(x, y) ((grub_size_t)((grub_uint8_t *)((y)->x) - (grub_=
uint8_t *)(y)))

+void grub_net_merge_dhcp_ack (struct grub_net_bootp_packet *target,
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0 struct grub_net_bootp_packet *source)
+{
+=A0 if (source->opcode)
+=A0=A0=A0 target->opcode =3D source->opcode;
+=A0 if (source->hw_type)
+=A0=A0=A0 target->hw_type =3D source->hw_type;
+=A0 if (source->hw_len)
+=A0=A0=A0 target->hw_len =3D source->hw_len;
+=A0 if (source->gate_hops)
+=A0=A0=A0 target->gate_hops =3D source->gate_hops;
+=A0 if (source->ident)
+=A0=A0=A0 target->ident =3D source->ident;
+=A0 if (source->seconds)
+=A0=A0=A0 target->seconds =3D source->seconds;
+=A0 if (source->flags)
+=A0=A0=A0 target->flags =3D source->flags;
+=A0 if (source->client_ip)
+=A0=A0=A0 target->client_ip =3D source->client_ip;
+=A0 if (source->your_ip)
+=A0=A0=A0 target->your_ip =3D source->your_ip;
+=A0 if (source->server_ip)
+=A0=A0=A0 target->server_ip =3D source->server_ip;
+=A0 if (source->gateway_ip)
+=A0=A0=A0 target->gateway_ip =3D source->gateway_ip;
+=A0 if (source->mac_addr)
+=A0=A0=A0 grub_memcpy (&target->mac_addr, &source->mac_addr, 6);
+=A0 if (source->server_name[0])
+=A0=A0=A0 grub_memcpy (&target->server_name, &source->server_name, 64);
+=A0 if (source->boot_file[0])
+=A0=A0=A0 grub_memcpy (&target->boot_file, &source->boot_file, 128);
+=A0 if (source->vendor[0])
+=A0=A0=A0 grub_memcpy (&target->vendor, &source->vendor, 60);
+}
+
+
struct grub_net_network_level_interface *
grub_net_configure_by_dhcp_ack (const char *name,
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 struct grub_net_card *card,
diff -Naur grub-2.02~beta2/include/grub/net.h grub-2.02~beta2-jtm-clean/inc=
lude/grub/net.h
--- grub-2.02~beta2/include/grub/net.h=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0 2013-12-24 11:40:31.000000000 -0500
+++ grub-2.02~beta2-jtm-clean/include/grub/net.h=A0=A0=A0=A0=A0=A0 2014-04-=
18 19:26:44.866208600 -0400
@@ -415,7 +415,7 @@
=A0=A0 grub_net_bootp_mac_addr_t mac_addr;
=A0=A0 char server_name[64];
=A0=A0 char boot_file[128];
-=A0 grub_uint8_t vendor[0];
+=A0 grub_uint8_t vendor[60];
} GRUB_PACKED;

=A0#define=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 GRUB_NET_BOOTP_RFC1048=
_MAGIC_0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 0x63
@@ -436,6 +436,10 @@
=A0=A0=A0=A0 GRUB_NET_BOOTP_END =3D 0xff
=A0=A0 };

+void=20
+grub_net_merge_dhcp_ack (struct grub_net_bootp_packet *target,
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 struct grub_ne=
t_bootp_packet *source);
+
struct grub_net_network_level_interface *
grub_net_configure_by_dhcp_ack (const char *name,
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 struct grub_net_card *card,


