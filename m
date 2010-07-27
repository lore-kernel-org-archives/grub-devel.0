Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OdcBO-0008Ne-5r
	for mharc-grub-devel@gnu.org; Tue, 27 Jul 2010 00:54:26 -0400
Received: from [140.186.70.92] (port=35265 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OdcBK-0008MN-Em
	for grub-devel@gnu.org; Tue, 27 Jul 2010 00:54:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <eshwar.d@alcatel-lucent.com>) id 1OdcBI-0000qk-W9
	for grub-devel@gnu.org; Tue, 27 Jul 2010 00:54:22 -0400
Received: from ihemail4.lucent.com ([135.245.0.39]:56484)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <eshwar.d@alcatel-lucent.com>) id 1OdcBI-0000qL-R6
	for grub-devel@gnu.org; Tue, 27 Jul 2010 00:54:20 -0400
Received: from inbansmailrelay1.in.alcatel-lucent.com
	(h135-250-11-31.lucent.com [135.250.11.31])
	by ihemail4.lucent.com (8.13.8/IER-o) with ESMTP id o6R4sBgn004554
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Mon, 26 Jul 2010 23:54:14 -0500 (CDT)
Received: from INBANSXCHHUB03.in.alcatel-lucent.com
	(inbansxchhub03.in.alcatel-lucent.com [135.250.12.80])
	by inbansmailrelay1.in.alcatel-lucent.com (8.14.3/8.14.3/GMO) with
	ESMTP id o6R4sAme028603
	(version=TLSv1/SSLv3 cipher=RC4-MD5 bits=128 verify=NOT)
	for <grub-devel@gnu.org>; Tue, 27 Jul 2010 10:24:11 +0530
Received: from INBANSXCHMBSA1.in.alcatel-lucent.com ([135.250.12.50]) by
	INBANSXCHHUB03.in.alcatel-lucent.com ([135.250.12.80]) with mapi;
	Tue, 27 Jul 2010 10:24:10 +0530
From: "D, Eshwar (Eshwar)" <eshwar.d@alcatel-lucent.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Tue, 27 Jul 2010 10:24:09 +0530
Thread-Topic: USB Driver uhci.c legacy mode
Thread-Index: AcsrXEDhh2Ij+DpuR9+g8vqbu/z85AB6yDmg
Message-ID: <7E79416ABDDDFC4E8C85571D0B5CAB3F137CE453A6@INBANSXCHMBSA1.in.alcatel-lucent.com>
References: <AANLkTinNa5Z14lEDVGlQzrQErNNrfD1saC_KBELung2q@mail.gmail.com>
	<4C2E1FCA.2000300@gmail.com> <1278350082.4721.23.camel@pracovna>
	<AANLkTin2uxCW8DljqN4VzXER9jzvzelf_gECviyGPprF@mail.gmail.com>
	<1278359918.4721.131.camel@pracovna>
	<AANLkTikqCyoC25wUWw3IaLxNiyMkHfqg1cs9KPh6an8a@mail.gmail.com>
	<AANLkTikjgeEWMbcdmxFM6MU7blFf9H_Xm1T0qEpUxd6L@mail.gmail.com>
	<1279995315.4817.134.camel@pracovna>
In-Reply-To: <1279995315.4817.134.camel@pracovna>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.57 on 135.245.2.39
X-Scanned-By: MIMEDefang 2.64 on 135.250.11.31
X-detected-operating-system: by eggs.gnu.org: Solaris 9
Subject: RE: USB Driver uhci.c legacy mode
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 27 Jul 2010 04:54:23 -0000

HI,
   I would like to contribute for EHCI driver.. Let me know if any space is=
 available for me... By the way I already spoke to Ales & Vladimir...=20

Regards
Eshwar

> -----Original Message-----
> From: grub-devel-bounces+eshwar.d=3Dalcatel-lucent.com@gnu.org=20
> [mailto:grub-devel-bounces+eshwar.d=3Dalcatel-lucent.com@gnu.org
> ] On Behalf Of Ale=B9 Nesrsta
> Sent: Saturday, July 24, 2010 11:45 PM
> To: The development of GNU GRUB
> Subject: Re: USB Driver uhci.c legacy mode
>=20
> Hi, I am sorry to be late with answer, unfortunately, I have=20
> few time during our school holidays...
> To Your questions, chronologically:
>=20
> > how would i surely know that grub usb driver would not work on this=20
> > platform?
>=20
> None of current USB drivers will work if Your PC is EHCI-only=20
> PC. One way how to find it I described before (via lspci).=20
> But You have to be sure You have properly set USB part in=20
> BIOS (or You should try all possible USB BIOS configurations=20
> etc. ...).
> Another way is for example to find detailed specification of=20
> Your laptop HW. I tried shortly to find something on Internet=20
> but there are specifications like "USB 2.0 compatible" etc.=20
> and the same specifications are often used also for=20
> controllers which includes OHCI/UHCI USB 1.0 too - so, I am not sure.
>=20
> Definitely You can find it by check of HCSPARAMS register of EHCI.
> According EHCI specification, this 32-bit register should be=20
> at USBBASE
> + 08h (USBBASE pointer should be in PCI configuration registers at PCI
> base + 10h).
> Bits 15:12 of HCSPARAMS should be nonzero. If You find zero=20
> there, You have EHCI-only controller (without OHCI/UHCI=20
> companion controllers) in Your PC, i.e., Your USB controller=20
> is currently not directly supported by GRUB :-(
>=20
>=20
> > jonatan perry wrote:
> > i have another question regarding grub usb ehci support - is such=20
> > support under development? is such support are planned to=20
> be? what is=20
> > the current status?
>=20
> Hm, I am not the right person to answer these questions=20
> properly, I am not coordinator... Maybe Vladimir Serbinenko=20
> will answer it better.
>=20
> >From my point of view:
> - Development of EHCI is planned.
> - Current status of EHCI driver development - probably 0%.=20
> AFAIK, nobody is currently working on EHCI support. But I=20
> could be wrong and it can change at any time.
>=20
> I was asked some months ago by Vladimir, if I am interesting=20
> also in EHCI. I answered "no" originally - because I thought=20
> that all EHCI controllers have also companion OHCI/EHCI=20
> controllers and speed of USB
> 1.0/1.1 devices is not critical for GRUB (because it is "only"
> bootloader...).
> I changed point of view from some reasons short time ago. I=20
> wanted, at least, find why some devices are not working on my=20
> EHCI/UHCI port - it looks like problem is on powering of=20
> ports (but UHCI has no power control of its ports - or, at=20
> least, it is not written in UHCI specification...). I think=20
> that this problem is maybe somewhere in EHCI, so I want to=20
> start some experiments with EHCI.
>=20
> But:
> - GRUB USB development is currently focused on enhancement=20
> and debugging of current USB drivers and related code - for=20
> example hot-plugging and hub support. I want to help with=20
> these things first before doing something new (and generate=20
> new bugs...).
> - EHCI is different and more complex than OHCI/UHCI
> - it looks like I will too busy in next weeks/months. So, if=20
> EHCI support will depend only on me, it will take very long=20
> time... Maybe somebody else will start development of EHCI=20
> driver sooner (or maybe it is started?)...?
>=20
> With regards
> Ales
>=20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
> =

