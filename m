Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R103I-0000bH-GL
	for mharc-grub-devel@gnu.org; Tue, 06 Sep 2011 14:07:16 -0400
Received: from eggs.gnu.org ([140.186.70.92]:53380)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1R103E-0000UU-KP
	for grub-devel@gnu.org; Tue, 06 Sep 2011 14:07:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1R103A-0003Kl-4N
	for grub-devel@gnu.org; Tue, 06 Sep 2011 14:07:12 -0400
Received: from smtpout.volny.cz ([62.44.29.26]:34954 helo=mxout.mail.volny.cz)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1R1039-0003DG-Ru
	for grub-devel@gnu.org; Tue, 06 Sep 2011 14:07:08 -0400
Received: from webmail2.volny.internal (webmail2.volny.internal
	[172.20.100.62])
	by mxout.mail.volny.cz (Postfix) with ESMTP id 2A4141E106E
	for <grub-devel@gnu.org>; Tue,  6 Sep 2011 20:07:01 +0200 (CEST)
Received: from webmail2.volny.internal (localhost.localdomain [127.0.0.1])
	by webmail2.volny.internal (8.13.8/8.13.8) with ESMTP id p86I706K026322
	for <grub-devel@gnu.org>; Tue, 6 Sep 2011 20:07:00 +0200
Received: (from apache@localhost)
	by webmail2.volny.internal (8.13.8/8.13.8/Submit) id p86I70T7026320;
	Tue, 6 Sep 2011 20:07:00 +0200
Received: from 40.116.broadband.iol.cz (40.116.broadband.iol.cz
	[80.188.116.40])
	by mail2.volny.cz (mail2.volny.cz [62.44.29.42]) with HTTP;
	Tue, 06 Sep 2011 20:07:00 +0200 (CEST)
MIME-Version: 1.0
Subject: =?iso-8859-2?Q?Re:_Timeout_broken_with_serial_port?=
From: starous@volny.cz
X-Originating-Account: starous/volny.cz
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Tue, 06 Sep 2011 20:07:00 +0200 (CEST)
Message-ID: <20f730fbef1cdebaf8704b2a401436ff@mail2.volny.cz>
X-Mailer: Volny.cz Webmail2 2.147
X-Originating-Ip: 80.188.116.40
X-Originating-Agent: Mozilla/4.0 (compatible; MSIE 7.0; Windows NT 5.1;
	.NET CLR 2.0.50727; .NET CLR 3.0.4506.2152; .NET CLR 3.5.30729;
	.NET CLR 1.1.4322; MS-RTC LM 8)
X-Webmail2-Origin: starous/volny.cz [80.188.116.40]
X-Priority: 3
In-Reply-To: <CAOMqctRO0XoW-RsNVABzYQV38KJpyJusC-ZYqAoBNze2n3iqoA@mail.gmail.com>
References: <CAOMqctR7bkfgax6nz+K9RLT5pahOUg-ZpWwtFVOQgwZ=uZzWcA@mail.gmail.com>
	<4E54C70A.8050503@gmail.com>
	<CAOMqctRQKf0e9CpTG4H8GVABWZUwrQb4+8Mos0Wnu5--FVkT-g@mail.gmail.com>
	<1315255867.4616.61.camel@pracovna>
	<CAOMqctRO0XoW-RsNVABzYQV38KJpyJusC-ZYqAoBNze2n3iqoA@mail.gmail.com>
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 62.44.29.26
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
X-List-Received-Date: Tue, 06 Sep 2011 18:07:14 -0000

<Michal Suchanek"> wrote:
> On 5 September 2011 22:51, Ale=B9 Nesrsta
> <starous@volny.cz> wrote:
> > Hi,
> >
> > I think it is not GRUB related problem, more
> > probably there is some HW
> > > problem on Your serial port. Try to check idle
> > voltage on RxD pin of
> > > serial port (best with oscilloscope... :-) ). Or
> > You can have some
> > > unwanted "leakage" between pins of connector or
> > wires in cable (check
> > > resistance between wires of cable) etc.
> >
> > Normal serial port should NEVER do anything if
> > there is nothing
> > > connected to it. According to RS232 (V24)
> > specification there should be
> > > voltage in range from -12V to -3V on RxD pin in
> > idle state (in simplest
> > > case there is some internal pull-up resistor
> > connected from RxD to -Vcc
> > > directly inside UART or something else...).
> > In this normal case nothing is received by
> > serial port and nothing will
> > > be interpreted as keypress in GRUB, i.e. GRUB
> > will boot normally.
> > >
> > In Your case, probably something causes some
> > noise on RxD pin or there
> > > is bad voltage level on RxD pin (e.g. >=3D +3V or
> > near to 0V etc.) when
> > > nothing is connected - so serial port interprets
> > it as receiving some
> > > character(s).
> > When You connect Your serial port to another
> > device (notebook in Your
> > > case), RxD is set to correct idle voltage from
> > connected idle TxD, so
> > > the problem is corrected.
> >
> > From my long praxis with serial ports on
> > different PCs and another
> > > (non-PC) devices, manufacturers very very often
> > don't respect RS232
> > > (V24) specification (mainly for RxD/TxD signals
> > voltage levels). It
> > > often caused bad situations, some of them were
> > in fact the same as Your
> > > case.
> >
> > Using of DTR line is fine but if You have some
> > HW problem on RxD line,
> > > there could be the same problem also on DTR
> > (RTS, CTS ...) line and
> > > final effect will be the same...
> > Additionally, lot of devices are working without
> > using any additional
> > > link/modem state signals (i.e., only signals
> > RxD, TxD and GND are used),
> > > it is simplest and almost working solution (and
> > working well - of course
> > > it depends of kind of communication and it also
> > expects that RS232
> > > specification is not violated and all HW is in
> > order...).
> > >
>=20
> FWIW I am using
>=20
> description: Motherboard
> product: DQ45CB
> vendor: Intel Corporation
> physical id: 0
> version: AAE30148-302
>=20
> Since the BIOS does not support serial boot it is
> not tested for this
> I guess. I don't have an oscilloscope so I can't
> tell what is going on
> on the wires.

If You can, try at least simply measure voltage between pins 2 (RxD)
and 5 (GND) - if You have commonly used 9 pins connector on PC.
Common ("minus" - often black color) measuring wire should be
connected to pin 5 (GND). If You will measure voltage  outside the
range approx. <-12..-3V> then most probably there is something wrong
with Your serial port - from HW point of view.

There is also question (but maybe I don't understand Your original
post) - why do You use serial module in GRUB when You don't need
serial port ?
I think, if serial module will not be loaded in GRUB, You should
don't care about serial port even if it is broken or buggy...

>=20
> Is there some alternative to using the onboard
> port? Does Grub support
> some serial addon cards?

AFAIK, GRUB supports at least USB serial port converter.
Or probably any addon card which looks from HW side as standard COM
port...

>=20
> Also since this seems to be a common problem with
> PC hardware perhaps
> a warning in the manual and the configuration file
> should be added.

Hm, why not, it is maybe not bad idea - but I am not maintainer of
related GRUB parts (serial port nor configuration etc.), maybe
somebody else will discuse it with You...
But, generally, there could be many partially or fully broken HW
parts on PC and it is impossible to warn everybody against all of
them... :-)

BR,
Ales

>=20
> Thanks
>=20
> Michal


>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20


--=20
U=BEite=E8n=E9 rady a tipy pro studenty i jejich rodi=E8e a bl=EDzk=E9 =E8t=
=ECte ve
speci=E1lu port=E1lu VOLN=DD.cz =A9kola vol=E1.
http://web.volny.cz/data/click.php?id=3D1267


