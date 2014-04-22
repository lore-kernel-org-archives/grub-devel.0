Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WcOL5-0005IM-B6
	for mharc-grub-devel@gnu.org; Mon, 21 Apr 2014 20:13:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51828)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WcOKy-0005H7-DH
	for grub-devel@gnu.org; Mon, 21 Apr 2014 20:13:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WcOKt-0006hh-9H
	for grub-devel@gnu.org; Mon, 21 Apr 2014 20:13:24 -0400
Received: from mga03.intel.com ([143.182.124.21]:13970)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WcOKs-0006hd-V1
	for grub-devel@gnu.org; Mon, 21 Apr 2014 20:13:19 -0400
Received: from azsmga001.ch.intel.com ([10.2.17.19])
	by azsmga101.ch.intel.com with ESMTP; 21 Apr 2014 17:13:17 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,899,1389772800"; d="scan'208";a="421754608"
Received: from orsmsx104.amr.corp.intel.com ([10.22.225.131])
	by azsmga001.ch.intel.com with ESMTP; 21 Apr 2014 17:13:16 -0700
Received: from orsmsx116.amr.corp.intel.com (10.22.240.14) by
	ORSMSX104.amr.corp.intel.com (10.22.225.131) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Mon, 21 Apr 2014 17:13:15 -0700
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.222]) by
	ORSMSX116.amr.corp.intel.com ([169.254.9.48]) with mapi id
	14.03.0123.003; Mon, 21 Apr 2014 17:13:15 -0700
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>
Subject: RE: RFC Remove classful causing incorrect routing behavior
Thread-Topic: RFC Remove classful causing incorrect routing behavior
Thread-Index: AQHPXYj1y9A2lWDG+kGs3T9q/s1LN5scv7dA
Date: Tue, 22 Apr 2014 00:13:15 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA532979767843D@ORSMSX109.amr.corp.intel.com>
References: <6D165E863E048E4D86C25F15CEA5329797665E90@ORSMSX109.amr.corp.intel.com>
	<5353D667.5040600@gmail.com>
	<6D165E863E048E4D86C25F15CEA532979766FD0E@ORSMSX109.amr.corp.intel.com>
	<20140421214134.22a5efdf@opensuse.site>
In-Reply-To: <20140421214134.22a5efdf@opensuse.site>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.139]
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
X-List-Received-Date: Tue, 22 Apr 2014 00:13:29 -0000

> From: Andrey Borzenkov [mailto:arvidjaar@gmail.com]
> Sent: Monday, April 21, 2014 10:42 AM
>=20
> =F7 Mon, 21 Apr 2014 15:56:07 +0000
> "Mroczek, Joseph T" <joseph.t.mroczek@intel.com> =D0=C9=DB=C5=D4:
> >
> > > From: Behalf Of Vladimir 'f-coder/phcoder' Serbinenko On 19.04.2014
> > > 02:48, Mroczek, Joseph T wrote:
> > > > Hello:
> > > >
> > > > Currently, the DHCP logic assumes that if a gateway is received in
> > > > the DHCP
> > > packet the boot server is on a remote network. Given that CIDR is
> > > now over
> > > 20 years old, I think it is a safe assumption that a netmask will be
> > > offered in DHCP options.
> > > >
> > > > Can this be removed? Or is there still a need to cover the classful=
 case?
> > > >
> > > Please detail the failure scenario.
> > > Current code follows standard behaviour for PXE clients and changing
> > > it would break any installation which relies on it.
> >
>=20
> Hmm ... re-reading RFC2131 I ask myself what are conditions when
> *client* is supposed to use gateway_ip at all. According to RFC, giaddr i=
s set
> by DHCP relay when it forwards request from client so server knows where
> to send reply to. DHCP relay then forwards reply on local subnet accordin=
g to
> standard rules. RFC does not say anything about client usage of this fiel=
d.
> Actually there is no requirement that DHCP relay also functions as normal
> router.

Use of giaddr as a gateway dates back to RFC951. At that point in time we d=
id not have DHCP options, so this was a way to dynamicially learn the gatew=
ay.

> PXE spec indeed mentions giaddr as possible source for gateway to connect
> to TFTP server, without going into much details how stack selects between=
	=20
> multiple gateways if present. But grub does not call PXE TFTP, right?

I have not seen any instances of it. All the tftp code I have seen uses tft=
p.c, which does not seem to leverage PXE TFTP functions. Just packet send/r=
eceive.
=20
> > The failure will occur in most if not all cases where the DHCP sends a
> > gateway when the boot server is on the same subnet as the client,
>=20
> In view of the above, how is it possible? DHCP server is not supposed to =
set
> this field at all - at the most it simply replies back to relay with same=
 value of
> giaddr it got. If giaddr is set it is already indication that server and =
client are on
> different subnets.

For my case, DHCP server is on different subnet but boot/TFTP server is on =
same as client.

> >  with the additional condition that the gateway and boot server are on
> > different hosts. There may be some routers that will forward the
> > traffic back on the local subnet, but most routers do not do this. The
> > net result is grub fails to contact the boot server. I am not sure
> > what you mean by standard behavior. Mulitple Intel option ROMs (i386 &
> > EFI), broadcom option ROMs, gPXE, Microsoft WDS, and syslinux/pxelinux
> > all route properly for local boot servers when both netmask and
> > gateway are set.
>=20
> >
>=20
>=20
>=20
> > The only use cases I could see breaking with this change require two
> conditions, one of which I would be very surprised to see. The two condit=
ions
> are that the boot server is on a remote network (not-common but does
> happen), and the DHCP server does not send a subnet mask in options (rare
> to non-existent.) Not sending a subnet mask in this day and age is arguab=
ly
> broken behavior.
> >
> > ~joe
> >
> >
> > > > Thank you for any attention you can pay this matter.
> > > >
> > > > ~joe
> > > >
> > > >
> > > > diff -Naur grub-2.02~beta2/grub-core/net/bootp.c
> > > > grub-2.02~beta2-jtm-
> > > clean/grub-core/net/bootp.c
> > > > --- grub-2.02~beta2/grub-core/net/bootp.c	2013-12-24
> > > 11:40:31.000000000 -0500
> > > > +++ grub-2.02~beta2-jtm-clean/grub-core/net/bootp.c	2014-04-18
> > > 20:38:05.858208600 -0400
> > > > @@ -191,18 +227,6 @@
> > > >    if (bp->gateway_ip)
> > > >      {
> > > >        grub_net_network_level_netaddress_t target;
> > > > -      grub_net_network_level_address_t gw;
> > > > -      char *rname;
> > > > -
> > > > -      target.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4;
> > > > -      target.ipv4.base =3D bp->server_ip;
> > > > -      target.ipv4.masksize =3D 32;
> > > > -      gw.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4;
> > > > -      gw.ipv4 =3D bp->gateway_ip;
> > > > -      rname =3D grub_xasprintf ("%s:gw", name);
> > > > -      if (rname)
> > > > -	grub_net_add_route_gw (rname, target, gw);
> > > > -      grub_free (rname);
> > > >
> > > >        target.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4;
> > > >        target.ipv4.base =3D bp->gateway_ip;
> > > >


