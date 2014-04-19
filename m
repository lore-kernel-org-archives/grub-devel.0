Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WbJEx-0001WZ-Rw
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2014 20:34:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45910)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJEq-0001WO-DR
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:34:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJEj-0005xB-9D
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:34:36 -0400
Received: from mga09.intel.com ([134.134.136.24]:47206)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJEi-0005wz-Tx
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:34:29 -0400
Received: from orsmga001.jf.intel.com ([10.7.209.18])
	by orsmga102.jf.intel.com with ESMTP; 18 Apr 2014 17:29:39 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,886,1389772800"; d="scan'208";a="495685279"
Received: from orsmsx101.amr.corp.intel.com ([10.22.225.128])
	by orsmga001.jf.intel.com with ESMTP; 18 Apr 2014 17:34:27 -0700
Received: from orsmsx153.amr.corp.intel.com (10.22.226.247) by
	ORSMSX101.amr.corp.intel.com (10.22.225.128) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Fri, 18 Apr 2014 17:34:27 -0700
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.79]) by
	ORSMSX153.amr.corp.intel.com ([169.254.12.182]) with mapi id
	14.03.0123.003; Fri, 18 Apr 2014 17:34:27 -0700
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RFC Patch [2/2] PXE Add support for proxy DHCP -- EFI Code
Thread-Topic: RFC Patch [2/2] PXE Add support for proxy DHCP -- EFI Code
Thread-Index: Ac9bZglCNA86CvwGQtueQhfAg4mQzQ==
Date: Sat, 19 Apr 2014 00:34:27 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA5329797665E5D@ORSMSX109.amr.corp.intel.com>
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
X-Received-From: 134.134.136.24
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
X-List-Received-Date: Sat, 19 Apr 2014 00:34:42 -0000

Sorry about the HTML in previous message.

Hello:

Here is the uEFI specific portion. I have tested it on three different plat=
forms without issue.

~joe


diff -Naur grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c grub-2.02~bet=
a2-jtm-clean/grub-core/net/drivers/efi/efinet.c
--- grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c 2013-12-24 11:29:27.=
000000000 -0500
+++ grub-2.02~beta2-jtm-clean/grub-core/net/drivers/efi/efinet.c=A0=A0=A0=
=A0=A0=A0=A0 2014-04-18 19:26:44.862208600 -0400
@@ -223,6 +223,7 @@
{
=A0=A0 struct grub_net_card *card;
=A0=A0 grub_efi_device_path_t *dp;
+=A0 struct grub_net_bootp_packet *combined_bootp =3D NULL;

=A0=A0=A0dp =3D grub_efi_get_device_path (hnd);
=A0=A0 if (! dp)
@@ -245,11 +246,22 @@
=A0=A0=A0=A0 if (! pxe)
=A0=A0=A0=A0=A0=A0 continue;
=A0=A0=A0=A0 pxe_mode =3D pxe->mode;
-=A0=A0=A0 grub_net_configure_by_dhcp_ack (card->name, card, 0,
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0 (struct grub_net_bootp_packe=
t *)
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0 &pxe_mode->dhcp_ack,
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0 sizeof (pxe_mode->dhcp_ack),
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0 1, device, path);
+=A0=A0=A0 if (pxe_mode->proxy_offer_received)
+=A0=A0=A0=A0=A0 {
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 combined_bootp =3D grub_zalloc (sizeo=
f (*combined_bootp));
+=A0=A0=A0=A0=A0=A0=A0 grub_net_merge_dhcp_ack (combined_bootp, (struct gru=
b_net_bootp_packet *) pxe_mode->proxy_offer);
+=A0=A0=A0=A0=A0=A0=A0 grub_net_merge_dhcp_ack (combined_bootp, (struct gru=
b_net_bootp_packet *) pxe_mode->dhcp_ack);
+=A0=A0=A0=A0=A0=A0=A0 grub_net_configure_by_dhcp_ack (card->name, card, 0,
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 combined_bootp,
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0 sizeof (combined_bo=
otp),
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0 1, device, path);
+=A0=A0=A0=A0=A0 }
+=A0=A0=A0 else
+=A0=A0=A0=A0=A0 grub_net_configure_by_dhcp_ack (card->name, card, 0,
+=A0 =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0=A0=A0=A0(struct grub_net_bootp_pac=
ket *)
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0=A0=A0 &pxe_mode->dhcp_ack,
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0=A0=A0 sizeof (pxe_mode->dhcp_ac=
k),
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0=A0=A0=A0=A0 1, device, path);
=A0=A0=A0=A0 return;
=A0=A0 }
}
diff -Naur grub-2.02~beta2/include/grub/efi/api.h grub-2.02~beta2-jtm-clean=
/include/grub/efi/api.h
--- grub-2.02~beta2/include/grub/efi/api.h=A0=A0=A0=A0=A0=A0=A0=A0 2013-12-=
24 12:04:54.000000000 -0500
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




