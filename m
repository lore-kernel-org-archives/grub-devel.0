Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WDfYu-0005uy-D8
	for mharc-grub-devel@gnu.org; Wed, 12 Feb 2014 14:33:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41514)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WDfYo-0005ot-AV
	for grub-devel@gnu.org; Wed, 12 Feb 2014 14:33:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WDfYj-0001TZ-9G
	for grub-devel@gnu.org; Wed, 12 Feb 2014 14:33:30 -0500
Received: from mga03.intel.com ([143.182.124.21]:28082)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WDfYj-0001TR-2p
	for grub-devel@gnu.org; Wed, 12 Feb 2014 14:33:25 -0500
Received: from fmsmga001.fm.intel.com ([10.253.24.23])
	by azsmga101.ch.intel.com with ESMTP; 12 Feb 2014 11:33:22 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.95,833,1384329600"; d="scan'208";a="474187544"
Received: from orsmsx102.amr.corp.intel.com ([10.22.225.129])
	by fmsmga001.fm.intel.com with ESMTP; 12 Feb 2014 11:33:22 -0800
Received: from orsmsx112.amr.corp.intel.com (10.22.240.13) by
	ORSMSX102.amr.corp.intel.com (10.22.225.129) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Wed, 12 Feb 2014 11:33:21 -0800
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.231]) by
	ORSMSX112.amr.corp.intel.com ([169.254.12.58]) with mapi id
	14.03.0123.003; Wed, 12 Feb 2014 11:33:21 -0800
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>
Subject: RE: [PATCHv2] EFI - PXE - include details from proxy
	(altserviceboot) offer when available (resend)
Thread-Topic: [PATCHv2] EFI - PXE - include details from proxy
	(altserviceboot) offer when available (resend)
Thread-Index: Ac8mz88KE3MR+O6YSraOcbyVsesAnQBfoiYAAAlojIA=
Date: Wed, 12 Feb 2014 19:33:20 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA532978707617C@ORSMSX109.amr.corp.intel.com>
References: <6D165E863E048E4D86C25F15CEA5329787074F32@ORSMSX109.amr.corp.intel.com>
	<20140212195836.73427e66@opensuse.site>
In-Reply-To: <20140212195836.73427e66@opensuse.site>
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
X-Received-From: 143.182.124.21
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
X-List-Received-Date: Wed, 12 Feb 2014 19:33:35 -0000



> From: Andrey Borzenkov [mailto:arvidjaar@gmail.com]
> Sent: Wednesday, February 12, 2014 7:59 AM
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
>=20
> I think these two must be reverted. According to pxe spec, data provided =
by
> DHCP server takes precedent over data provided by DHCP Proxy and this
> patch does the opposite. This should hopefully give client valid address =
again.
>=20

Ok. It is going to require some reworking of grub_net_configure_by_dhcp_ack=
. When I tested loading the proxy offer first, it did not work. If I recall=
 correctly, the IP address got set to 0.0.0.0.

~joe

