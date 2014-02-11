Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WD2xh-0003Wl-6N
	for mharc-grub-devel@gnu.org; Mon, 10 Feb 2014 21:20:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36396)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WD2xY-0003Wb-DX
	for grub-devel@gnu.org; Mon, 10 Feb 2014 21:20:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WD2xS-0007hG-DJ
	for grub-devel@gnu.org; Mon, 10 Feb 2014 21:20:28 -0500
Received: from mga01.intel.com ([192.55.52.88]:2235)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WD2xS-0007hB-4k
	for grub-devel@gnu.org; Mon, 10 Feb 2014 21:20:22 -0500
Received: from fmsmga002.fm.intel.com ([10.253.24.26])
	by fmsmga101.fm.intel.com with ESMTP; 10 Feb 2014 18:20:21 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.95,822,1384329600"; d="scan'208";a="479379034"
Received: from orsmsx108.amr.corp.intel.com ([10.22.240.6])
	by fmsmga002.fm.intel.com with ESMTP; 10 Feb 2014 18:20:20 -0800
Received: from orsmsx154.amr.corp.intel.com (10.22.226.12) by
	ORSMSX108.amr.corp.intel.com (10.22.240.6) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Mon, 10 Feb 2014 18:20:20 -0800
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.231]) by
	ORSMSX154.amr.corp.intel.com ([169.254.11.187]) with mapi id
	14.03.0123.003; Mon, 10 Feb 2014 18:20:20 -0800
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: [PATCHv2] EFI - PXE - include details from proxy (altserviceboot)
	offer when available (resend)
Thread-Topic: [PATCHv2] EFI - PXE - include details from proxy
	(altserviceboot) offer when available (resend)
Thread-Index: Ac8mz88KE3MR+O6YSraOcbyVsesAnQ==
Date: Tue, 11 Feb 2014 02:20:19 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA5329787074F32@ORSMSX109.amr.corp.intel.com>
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
X-List-Received-Date: Tue, 11 Feb 2014 02:20:34 -0000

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
+++ grub-2.02~beta2-bug41488-jtm/grub-core/net/drivers/efi/efinet.c=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 2014-02-10 20:21:29.342895600 -0500
@@ -250,6 +250,12 @@
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0=A0&pxe_mode->dhcp_ack,
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0=A0sizeof (pxe_mode->dhcp_ack=
),
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0=A01, device, path);
+=A0=A0=A0 if (pxe_mode->proxy_offer_received)
+=A0=A0=A0=A0=A0 grub_net_configure_by_dhcp_ack (card->name, card, 0,
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0 (struct grub_net_bootp_packet *=
)
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0 &pxe_mode->proxy_offer,
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0 sizeof (pxe_mode->proxy_offer),
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0 1, device, path);
=A0=A0=A0=A0 return;
=A0=A0 }
}
diff -Naur grub-2.02~beta2/include/grub/efi/api.h grub-2.02~beta2-bug41488-=
jtm/include/grub/efi/api.h
--- grub-2.02~beta2/include/grub/efi/api.h=A0=A0=A0=A0=A0=A0=A0=A0 2013-12-=
24 12:04:54.000000000 -0500
+++ grub-2.02~beta2-bug41488-jtm/include/grub/efi/api.h=A0=A0=A0=A0=A0=A0=
=A0 2014-02-10 20:30:32.754895600 -0500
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

=A0typedef struct grub_efi_pxe_mode
{
-=A0 grub_uint8_t unused[52];
+=A0 grub_uint8_t started;
+=A0 grub_uint8_t ipv6_available;
+=A0 grub_uint8_t ipv6_supported;
+=A0 grub_uint8_t using_ipv6;
+=A0 grub_uint8_t bis_supported;
+=A0 grub_uint8_t bis_detected;
+=A0 grub_uint8_t auto_arp;
+=A0 grub_uint8_t send_guid;
+=A0 grub_uint8_t dhcp_discover_valid;
+=A0 grub_uint8_t dhcp_ack_received;
+=A0 grub_uint8_t proxy_offer_received;
+=A0 grub_uint8_t pxe_discover_valid;
+=A0 grub_uint8_t pxe_reply_received;
+=A0 grub_uint8_t pxe_bis_reply_received;
+=A0 grub_uint8_t icmp_error_received;
+=A0 grub_uint8_t tftp_error_received;
+=A0 grub_uint8_t make_callbacks;
+=A0 grub_uint8_t ttl;
+=A0 grub_uint8_t tos;
+=A0 grub_efi_ip_address_t station_ip;
+=A0 grub_efi_ip_address_t subnet_mask;
=A0=A0 grub_efi_pxe_packet_t dhcp_discover;
=A0=A0 grub_efi_pxe_packet_t dhcp_ack;
=A0=A0 grub_efi_pxe_packet_t proxy_offer;
=A0=A0 grub_efi_pxe_packet_t pxe_discover;
=A0=A0 grub_efi_pxe_packet_t pxe_reply;
+=A0 grub_efi_pxe_packet_t pxe_bis_reply;
} grub_efi_pxe_mode_t;

=A0typedef struct grub_efi_pxe


