Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WnWH1-0007Gr-5A
	for mharc-grub-devel@gnu.org; Thu, 22 May 2014 12:55:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60242)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WnWGt-0007GR-LE
	for grub-devel@gnu.org; Thu, 22 May 2014 12:55:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WnWGp-0006rh-54
	for grub-devel@gnu.org; Thu, 22 May 2014 12:55:11 -0400
Received: from mga03.intel.com ([143.182.124.21]:44278)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WnWGo-0006pO-UV
	for grub-devel@gnu.org; Thu, 22 May 2014 12:55:07 -0400
Received: from azsmga001.ch.intel.com ([10.2.17.19])
	by azsmga101.ch.intel.com with ESMTP; 22 May 2014 09:54:41 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.98,888,1392192000"; d="scan'208";a="435630908"
Received: from orsmsx105.amr.corp.intel.com ([10.22.225.132])
	by azsmga001.ch.intel.com with ESMTP; 22 May 2014 09:54:41 -0700
Received: from orsmsx160.amr.corp.intel.com (10.22.226.43) by
	ORSMSX105.amr.corp.intel.com (10.22.225.132) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Thu, 22 May 2014 09:54:40 -0700
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.222]) by
	ORSMSX160.amr.corp.intel.com ([169.254.13.252]) with mapi id
	14.03.0123.003; Thu, 22 May 2014 09:54:40 -0700
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, Andrey Borzenkov
	<arvidjaar@gmail.com>
Subject: RE: RFC Remove classful causing incorrect routing behavior
Thread-Topic: RFC Remove classful causing incorrect routing behavior
Thread-Index: AQHPXdOmRSctTKIVMEGkjUjpNLWwlZsnv8tggCVBaKA=
Date: Thu, 22 May 2014 16:54:40 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA532979768BCF2@ORSMSX109.amr.corp.intel.com>
References: <6D165E863E048E4D86C25F15CEA5329797665E90@ORSMSX109.amr.corp.intel.com>
	<5353D667.5040600@gmail.com>
	<6D165E863E048E4D86C25F15CEA532979766FD0E@ORSMSX109.amr.corp.intel.com>
	<20140421214134.22a5efdf@opensuse.site>
	<6D165E863E048E4D86C25F15CEA532979767843D@ORSMSX109.amr.corp.intel.com>
	<20140422063614.4970abfe@opensuse.site>
	<6D165E863E048E4D86C25F15CEA532979767C550@ORSMSX109.amr.corp.intel.com>
In-Reply-To: <6D165E863E048E4D86C25F15CEA532979767C550@ORSMSX109.amr.corp.intel.com>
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
X-List-Received-Date: Thu, 22 May 2014 16:55:18 -0000



> -----Original Message-----
> From: grub-devel-bounces+joseph.t.mroczek=3Dintel.com@gnu.org
> [mailto:grub-devel-bounces+joseph.t.mroczek=3Dintel.com@gnu.org] On
> Behalf Of Mroczek, Joseph T
> Sent: Monday, April 28, 2014 5:07 PM
> To: Andrey Borzenkov
> Cc: The development of GNU GRUB
> Subject: RE: RFC Remove classful causing incorrect routing behavior
>=20
>=20
>=20
> > From: Andrey Borzenkov [mailto:arvidjaar@gmail.com]
> > Sent: Monday, April 21, 2014 7:36 PM
> >
> > =F7 Tue, 22 Apr 2014 00:13:15 +0000
> > "Mroczek, Joseph T" <joseph.t.mroczek@intel.com> =D0=C9=DB=C5=D4:
> >
> > > > From: Andrey Borzenkov [mailto:arvidjaar@gmail.com]
> > > > Sent: Monday, April 21, 2014 10:42 AM
> > > >
> > > > =F7 Mon, 21 Apr 2014 15:56:07 +0000
> > > > "Mroczek, Joseph T" <joseph.t.mroczek@intel.com> =D0=C9=DB=C5=D4:
> > > > >
> > > > > > From: Behalf Of Vladimir 'f-coder/phcoder' Serbinenko On
> > > > > > 19.04.2014 02:48, Mroczek, Joseph T wrote:
> > > > > > > Hello:
> > > > > > >
> > > > > > > Currently, the DHCP logic assumes that if a gateway is
> > > > > > > received in the DHCP
> > > > > > packet the boot server is on a remote network. Given that CIDR
> > > > > > is now over
> > > > > > 20 years old, I think it is a safe assumption that a netmask
> > > > > > will be offered in DHCP options.
> > > > > > >
> > > > > > > Can this be removed? Or is there still a need to cover the
> > > > > > > classful
> > case?
> > > > > > >
> > > > > > Please detail the failure scenario.
> > > > > > Current code follows standard behaviour for PXE clients and
> > > > > > changing it would break any installation which relies on it.
> > > > >
> > > >
> > > > Hmm ... re-reading RFC2131 I ask myself what are conditions when
> > > > *client* is supposed to use gateway_ip at all. According to RFC,
> > > > giaddr is set by DHCP relay when it forwards request from client
> > > > so server knows where to send reply to. DHCP relay then forwards
> > > > reply on local subnet according to standard rules. RFC does not
> > > > say anything
> > about client usage of this field.
> > > > Actually there is no requirement that DHCP relay also functions as
> > > > normal router.
> > >
> > > Use of giaddr as a gateway dates back to RFC951. At that point in
> > > time we
> > did not have DHCP options, so this was a way to dynamicially learn the
> > gateway.
> > >
> >
> > Oh. Digging further, RFC1542 quite explicitly states the same:
> >
> >    A BOOTP client MUST NOT interpret the 'giaddr' field of a BOOTREPLY
> >    message to be the IP address of an IP router.  A BOOTP client SHOULD
> >    completely ignore the contents of the 'giaddr' field in BOOTREPLY
> >    messages.
> >
>=20
> I saw this. I did not remove all of the use of giaddr field because of re=
gression
> concerns.
>=20
> > > > > The failure will occur in most if not all cases where the DHCP
> > > > > sends a gateway when the boot server is on the same subnet as
> > > > > the client,
> > > >
> > > > In view of the above, how is it possible? DHCP server is not
> > > > supposed to set this field at all - at the most it simply replies
> > > > back to relay with same value of giaddr it got. If giaddr is set
> > > > it is already indication that server and client are on different su=
bnets.
> > >
> > > For my case, DHCP server is on different subnet but boot/TFTP server
> > > is on
> > same as client.
> > >
> >
> > I see. I rather agree with your patch, it looks like semantic of
> > giaddr was settled 20 years ago.
>=20

I don't see this in the list of commits. Is there anything I can do to help=
 this change along?

~joe

