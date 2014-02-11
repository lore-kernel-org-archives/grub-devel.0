Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WDH5W-00008o-MH
	for mharc-grub-devel@gnu.org; Tue, 11 Feb 2014 12:25:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55426)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WDH5P-00008E-Nl
	for grub-devel@gnu.org; Tue, 11 Feb 2014 12:25:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WDH5I-0007Nt-8b
	for grub-devel@gnu.org; Tue, 11 Feb 2014 12:25:31 -0500
Received: from mga14.intel.com ([143.182.124.37]:23386)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WDH5H-0007Ne-Uz
	for grub-devel@gnu.org; Tue, 11 Feb 2014 12:25:24 -0500
Received: from fmsmga001.fm.intel.com ([10.253.24.23])
	by azsmga102.ch.intel.com with ESMTP; 11 Feb 2014 09:25:22 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.95,826,1384329600"; d="scan'208";a="473505072"
Received: from orsmsx103.amr.corp.intel.com ([10.22.225.130])
	by fmsmga001.fm.intel.com with ESMTP; 11 Feb 2014 09:25:22 -0800
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.231]) by
	ORSMSX103.amr.corp.intel.com ([169.254.2.166]) with mapi id
	14.03.0123.003; Tue, 11 Feb 2014 09:25:21 -0800
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCHv2] EFI - PXE - include details from proxy
	(altserviceboot) offer when available (resend)
Thread-Topic: [PATCHv2] EFI - PXE - include details from proxy
	(altserviceboot) offer when available (resend)
Thread-Index: Ac8mz88KE3MR+O6YSraOcbyVsesAnQAtnLAAAA5WWCA=
Date: Tue, 11 Feb 2014 17:25:21 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA532978707524C@ORSMSX109.amr.corp.intel.com>
References: <6D165E863E048E4D86C25F15CEA5329787074F32@ORSMSX109.amr.corp.intel.com>
	<20140211200620.31c3459a@opensuse.site>
In-Reply-To: <20140211200620.31c3459a@opensuse.site>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.138]
Content-Type: text/plain; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.182.124.37
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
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
X-List-Received-Date: Tue, 11 Feb 2014 17:25:37 -0000

From: Andrey Borzenkov [mailto:arvidjaar@gmail.com]
Sent: Tuesday, February 11, 2014 8:06 AM
>=20
> =F7 Tue, 11 Feb 2014 02:20:19 +0000
> "Mroczek, Joseph T" <joseph.t.mroczek@intel.com> =D0=C9=DB=C5=D4:
>=20
> > Updated efi api.h with more of pxe mode structure. Definitions from uEF=
I
> specification v2.4 errata A.
> >
> > I had to update the typedef for grub_efi_ip_address_t, but it did not s=
eem
> to be used anywhere at this point.
> >
> > There is a minor issue that it is still not capturing the file name. It=
 is beyond
> my skill level to track down exactly why and fix it safely.
> >
> > Please let me know if there is anything more I can do.
> >
> > ~joe
> >
> > diff -Naur grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c
> > grub-2.02~beta2-bug41488-jtm/grub-core/net/drivers/efi/efinet.c
> > --- grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c 2013-12-24
> > 11:29:27.000000000 -0500
> > +++ grub-2.02~beta2-bug41488-jtm/grub-
> core/net/drivers/efi/efinet.c
> > +++ 2014-02-10 20:21:29.342895600 -0500
> > @@ -250,6 +250,12 @@
> >
> > &pxe_mode->dhcp_ack,
> >
> > sizeof (pxe_mode->dhcp_ack),
> > =9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=
=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=
=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A =9A=9A=9A=9A1,
> > device, path);
> > +=9A=9A=9A if (pxe_mode->proxy_offer_received)
>=20
> Should not preceding grub_net_configure_by_dhcp_ack be made
> conditional on pxe_mode->dhcp_ack_received as well?

That would make sense. It did not perform the check before my change, so I =
saw no reason to add it. As far as I know, there are no issues with it oper=
ating the it does now.=20

I have no insider knowledge of EFI, PXE, or GRUB. I am just a sysadmin who =
took a C class 10 years ago that is very frustrated trying to get a solutio=
n to netboot both Windows and Linux for BIOS, EFI32 and EFI64.

>=20
> > +=9A=9A=9A=9A=9A grub_net_configure_by_dhcp_ack (card->name, card, 0,
> > +
> > +(struct grub_net_bootp_packet *)
> > +
> > +&pxe_mode->proxy_offer,
> > +
> > +sizeof (pxe_mode->proxy_offer),
> > +=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=
=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=
=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A =9A=9A=9A 1,
> > +device, path);
> > =9A=9A=9A=9A return;
> > =9A=9A }
> > }
> > diff -Naur grub-2.02~beta2/include/grub/efi/api.h
> > grub-2.02~beta2-bug41488-jtm/include/grub/efi/api.h
> > --- grub-2.02~beta2/include/grub/efi/api.h=9A=9A=9A=9A=9A=9A=9A=9A 2013=
-12-24
> > 12:04:54.000000000 -0500
> > +++ grub-2.02~beta2-bug41488-jtm/include/grub/efi/api.h
> > +++ 2014-02-10 20:30:32.754895600 -0500
> > @@ -526,7 +526,7 @@
> > typedef grub_uint8_t grub_efi_mac_address_t[32]; typedef grub_uint8_t
> > grub_efi_ipv4_address_t[4]; typedef grub_uint16_t
> > grub_efi_ipv6_address_t[8]; -typedef grub_uint8_t
> > grub_efi_ip_address_t[8] __attribute__ ((aligned(4)));
> > +typedef grub_uint8_t grub_efi_ip_address_t[16] __attribute__
> > +((aligned(4)));
> > typedef grub_efi_uint64_t grub_efi_physical_address_t; typedef
> > grub_efi_uint64_t grub_efi_virtual_address_t;
> >
> > @@ -1342,12 +1342,33 @@
> >
> > =9Atypedef struct grub_efi_pxe_mode
> > {
> > -=9A grub_uint8_t unused[52];
> > +=9A grub_uint8_t started;
> > +=9A grub_uint8_t ipv6_available;
> > +=9A grub_uint8_t ipv6_supported;
> > +=9A grub_uint8_t using_ipv6;
> > +=9A grub_uint8_t bis_supported;
> > +=9A grub_uint8_t bis_detected;
> > +=9A grub_uint8_t auto_arp;
> > +=9A grub_uint8_t send_guid;
> > +=9A grub_uint8_t dhcp_discover_valid;
> > +=9A grub_uint8_t dhcp_ack_received;
> > +=9A grub_uint8_t proxy_offer_received;
> > +=9A grub_uint8_t pxe_discover_valid;
> > +=9A grub_uint8_t pxe_reply_received;
> > +=9A grub_uint8_t pxe_bis_reply_received;
> > +=9A grub_uint8_t icmp_error_received;
> > +=9A grub_uint8_t tftp_error_received;
> > +=9A grub_uint8_t make_callbacks;
> > +=9A grub_uint8_t ttl;
> > +=9A grub_uint8_t tos;
> > +=9A grub_efi_ip_address_t station_ip;
> > +=9A grub_efi_ip_address_t subnet_mask;
> > =9A=9A grub_efi_pxe_packet_t dhcp_discover;
> > =9A=9A grub_efi_pxe_packet_t dhcp_ack;
> > =9A=9A grub_efi_pxe_packet_t proxy_offer;
> > =9A=9A grub_efi_pxe_packet_t pxe_discover;
> > =9A=9A grub_efi_pxe_packet_t pxe_reply;
> > +=9A grub_efi_pxe_packet_t pxe_bis_reply;
> > } grub_efi_pxe_mode_t;
> >
> > =9Atypedef struct grub_efi_pxe
> >


