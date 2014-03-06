Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WLNgH-0005Eu-Ki
	for mharc-grub-devel@gnu.org; Wed, 05 Mar 2014 21:05:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50321)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WLNg8-0005B0-WF
	for grub-devel@gnu.org; Wed, 05 Mar 2014 21:05:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WLNg4-0003lE-6I
	for grub-devel@gnu.org; Wed, 05 Mar 2014 21:04:56 -0500
Received: from mga09.intel.com ([134.134.136.24]:62462)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WLNg3-0003lA-KZ
	for grub-devel@gnu.org; Wed, 05 Mar 2014 21:04:52 -0500
Received: from orsmga001.jf.intel.com ([10.7.209.18])
	by orsmga102.jf.intel.com with ESMTP; 05 Mar 2014 18:00:03 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,597,1389772800"; d="scan'208";a="467420607"
Received: from orsmsx104.amr.corp.intel.com ([10.22.225.131])
	by orsmga001.jf.intel.com with ESMTP; 05 Mar 2014 18:04:14 -0800
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.231]) by
	ORSMSX104.amr.corp.intel.com ([169.254.3.105]) with mapi id
	14.03.0123.003; Wed, 5 Mar 2014 18:04:14 -0800
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCHv3] EFI - PXE - include details from proxy
	(altserviceboot)	offer when available - Bug 41488
Thread-Topic: [PATCHv3] EFI - PXE - include details from proxy
	(altserviceboot)	offer when available - Bug 41488
Thread-Index: Ac8pKFLh0WEX/u4LRi2Bk4BOdUUIKQPt9qBQ
Date: Thu, 6 Mar 2014 02:04:14 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA5329787084624@ORSMSX109.amr.corp.intel.com>
References: <6D165E863E048E4D86C25F15CEA532978707724B@ORSMSX109.amr.corp.intel.com>
In-Reply-To: <6D165E863E048E4D86C25F15CEA532978707724B@ORSMSX109.amr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.140]
Content-Type: text/plain; charset="us-ascii"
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
X-List-Received-Date: Thu, 06 Mar 2014 02:05:02 -0000

Has this patch been accepted into the main tree? It looks like addressing t=
he gateway issue will require a change in this code.=20

Should I do a v4 with the change? Or should I just work that one as a separ=
ate patch?

~joe

> -----Original Message-----
> From: grub-devel-bounces+joseph.t.mroczek=3Dintel.com@gnu.org
> [mailto:grub-devel-bounces+joseph.t.mroczek=3Dintel.com@gnu.org] On
> Behalf Of Mroczek, Joseph T
> Sent: Thursday, February 13, 2014 6:05 PM
> To: The development of GNU GRUB
> Subject: [PATCHv3] EFI - PXE - include details from proxy (altserviceboot=
)
> offer when available - Bug 41488
>=20
> Hello:
>=20
> Here is an updated patch. The patch now combines data from both packets
> into a single source before sending to configure_by_dhcp_ack.
>=20
> This patch resolved the issues with not configuring, however it seems to
> have unconvered another issue, where grub uses wrong mac address when
> attempting to communicate with tftp server.
>=20
> As always, please let me know what I can do to help get this issue resolv=
ed.
>=20
> ~joe
>=20
>=20
> diff -Naur grub-2.02~beta2/grub-core/net/bootp.c grub-2.02~beta2-
> bug41488-jtm2/grub-core/net/bootp.c
> --- grub-2.02~beta2/grub-core/net/bootp.c	2013-12-24
> 11:40:31.000000000 -0500
> +++ grub-2.02~beta2-bug41488-jtm2/grub-core/net/bootp.c	2014-02-13
> 17:57:57.402895600 -0500
> @@ -161,6 +161,50 @@
>=20
>  #define OFFSET_OF(x, y) ((grub_size_t)((grub_uint8_t *)((y)->x) -
> (grub_uint8_t *)(y)))
>=20
> +void grub_net_merge_dhcp_ack (struct grub_net_bootp_packet *target,
> +                              struct grub_net_bootp_packet *source) {
> +  grub_uint8_t i;
> +
> +  if (source->opcode)
> +    target->opcode =3D source->opcode;
> +  if (source->hw_type)
> +    target->hw_type =3D source->hw_type;
> +  if (source->hw_len)
> +    target->hw_len =3D source->hw_len;
> +  if (source->gate_hops)
> +    target->gate_hops =3D source->gate_hops;
> +  if (source->ident)
> +    target->ident =3D source->ident;
> +  if (source->seconds)
> +    target->seconds =3D source->seconds;
> +  if (source->flags)
> +    target->flags =3D source->flags;
> +  if (source->client_ip)
> +    target->client_ip =3D source->client_ip;
> +  if (source->your_ip)
> +    target->your_ip =3D source->your_ip;
> +  if (source->server_ip)
> +    target->server_ip =3D source->server_ip;
> +  if (source->gateway_ip)
> +    target->gateway_ip =3D source->gateway_ip;
> +  if (source->mac_addr)
> +    grub_memcpy (&target->mac_addr, &source->mac_addr, 6);
> +  for (i =3D 0 ; i > 64 ; ++i)
> +   if (source->server_name[i])
> +     {
> +       grub_memcpy (&target->server_name, &source->server_name, 64);
> +       break;
> +     }
> +  for (i =3D 0 ; i > 128 ; ++i)
> +   if (source->boot_file[i])
> +     {
> +       grub_memcpy (&target->boot_file, &source->boot_file, 128);
> +       break;
> +     }
> +}
> +
> +
>  struct grub_net_network_level_interface *
> grub_net_configure_by_dhcp_ack (const char *name,
>  				struct grub_net_card *card,
> diff -Naur grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c grub-
> 2.02~beta2-bug41488-jtm2/grub-core/net/drivers/efi/efinet.c
> --- grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c	2013-12-24
> 11:29:27.000000000 -0500
> +++ grub-2.02~beta2-bug41488-jtm2/grub-core/net/drivers/efi/efinet.c
> 	2014-02-13 18:06:05.718895600 -0500
> @@ -223,6 +223,7 @@
>  {
>    struct grub_net_card *card;
>    grub_efi_device_path_t *dp;
> +  struct grub_net_bootp_packet *combined_bootp =3D NULL;
>=20
>    dp =3D grub_efi_get_device_path (hnd);
>    if (! dp)
> @@ -245,11 +246,22 @@
>      if (! pxe)
>        continue;
>      pxe_mode =3D pxe->mode;
> -    grub_net_configure_by_dhcp_ack (card->name, card, 0,
> -				    (struct grub_net_bootp_packet *)
> -				    &pxe_mode->dhcp_ack,
> -				    sizeof (pxe_mode->dhcp_ack),
> -				    1, device, path);
> +    if (pxe_mode->proxy_offer_received)
> +      {
> +        combined_bootp =3D grub_zalloc (sizeof (*combined_bootp));
> +        grub_net_merge_dhcp_ack (combined_bootp, (struct
> grub_net_bootp_packet *) pxe_mode->proxy_offer);
> +        grub_net_merge_dhcp_ack (combined_bootp, (struct
> grub_net_bootp_packet *) pxe_mode->dhcp_ack);
> +        grub_net_configure_by_dhcp_ack (card->name, card, 0,
> +                                        combined_bootp,
> +
> 	 sizeof (combined_bootp),
> +
> 	 1, device, path);
> +      }
> +    else
> +      grub_net_configure_by_dhcp_ack (card->name, card, 0,
> +
> (struct grub_net_bootp_packet *)
> +
> &pxe_mode->dhcp_ack,
> +
> sizeof (pxe_mode->dhcp_ack),
> +									   1,
> device, path);
>      return;
>    }
>  }
> diff -Naur grub-2.02~beta2/include/grub/efi/api.h grub-2.02~beta2-
> bug41488-jtm2/include/grub/efi/api.h
> --- grub-2.02~beta2/include/grub/efi/api.h	2013-12-24
> 12:04:54.000000000 -0500
> +++ grub-2.02~beta2-bug41488-jtm2/include/grub/efi/api.h	2014-02-13
> 12:31:00.026895600 -0500
> @@ -526,7 +526,7 @@
>  typedef grub_uint8_t grub_efi_mac_address_t[32];  typedef grub_uint8_t
> grub_efi_ipv4_address_t[4];  typedef grub_uint16_t
> grub_efi_ipv6_address_t[8]; -typedef grub_uint8_t
> grub_efi_ip_address_t[8] __attribute__ ((aligned(4)));
> +typedef grub_uint8_t grub_efi_ip_address_t[16] __attribute__
> +((aligned(4)));
>  typedef grub_efi_uint64_t grub_efi_physical_address_t;  typedef
> grub_efi_uint64_t grub_efi_virtual_address_t;
>=20
> @@ -1342,12 +1342,33 @@
>=20
>  typedef struct grub_efi_pxe_mode
>  {
> -  grub_uint8_t unused[52];
> +  grub_uint8_t started;
> +  grub_uint8_t ipv6_available;
> +  grub_uint8_t ipv6_supported;
> +  grub_uint8_t using_ipv6;
> +  grub_uint8_t bis_supported;
> +  grub_uint8_t bis_detected;
> +  grub_uint8_t auto_arp;
> +  grub_uint8_t send_guid;
> +  grub_uint8_t dhcp_discover_valid;
> +  grub_uint8_t dhcp_ack_received;
> +  grub_uint8_t proxy_offer_received;
> +  grub_uint8_t pxe_discover_valid;
> +  grub_uint8_t pxe_reply_received;
> +  grub_uint8_t pxe_bis_reply_received;
> +  grub_uint8_t icmp_error_received;
> +  grub_uint8_t tftp_error_received;
> +  grub_uint8_t make_callbacks;
> +  grub_uint8_t ttl;
> +  grub_uint8_t tos;
> +  grub_efi_ip_address_t station_ip;
> +  grub_efi_ip_address_t subnet_mask;
>    grub_efi_pxe_packet_t dhcp_discover;
>    grub_efi_pxe_packet_t dhcp_ack;
>    grub_efi_pxe_packet_t proxy_offer;
>    grub_efi_pxe_packet_t pxe_discover;
>    grub_efi_pxe_packet_t pxe_reply;
> +  grub_efi_pxe_packet_t pxe_bis_reply;
>  } grub_efi_pxe_mode_t;
>=20
>  typedef struct grub_efi_pxe
> diff -Naur grub-2.02~beta2/include/grub/net.h grub-2.02~beta2-bug41488-
> jtm2/include/grub/net.h
> --- grub-2.02~beta2/include/grub/net.h	2013-12-24
> 11:40:31.000000000 -0500
> +++ grub-2.02~beta2-bug41488-jtm2/include/grub/net.h	2014-02-13
> 17:54:05.774895600 -0500
> @@ -436,6 +436,10 @@
>      GRUB_NET_BOOTP_END =3D 0xff
>    };
>=20
> +void
> +grub_net_merge_dhcp_ack (struct grub_net_bootp_packet *target,
> +			 struct grub_net_bootp_packet *source);
> +
>  struct grub_net_network_level_interface *
> grub_net_configure_by_dhcp_ack (const char *name,
>  				struct grub_net_card *card,
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

