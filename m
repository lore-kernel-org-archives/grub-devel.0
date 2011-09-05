Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R0giJ-0007zM-CL
	for mharc-grub-devel@gnu.org; Mon, 05 Sep 2011 17:28:19 -0400
Received: from eggs.gnu.org ([140.186.70.92]:57861)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1R0giH-0007zG-GX
	for grub-devel@gnu.org; Mon, 05 Sep 2011 17:28:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1R0giG-0001xl-GZ
	for grub-devel@gnu.org; Mon, 05 Sep 2011 17:28:17 -0400
Received: from [178.17.94.131] (port=51876 helo=mail.generalnet.cz)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1R0giG-0001xR-BG
	for grub-devel@gnu.org; Mon, 05 Sep 2011 17:28:16 -0400
Received: from [192.168.88.11] (unknown [192.168.200.11])
	by mail.generalnet.cz (Postfix) with ESMTP id 92E7B6814
	for <grub-devel@gnu.org>; Mon,  5 Sep 2011 22:51:08 +0200 (CEST)
Subject: Re: Timeout broken with serial port
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CAOMqctRQKf0e9CpTG4H8GVABWZUwrQb4+8Mos0Wnu5--FVkT-g@mail.gmail.com>
References: <CAOMqctR7bkfgax6nz+K9RLT5pahOUg-ZpWwtFVOQgwZ=uZzWcA@mail.gmail.com>
	<4E54C70A.8050503@gmail.com>
	<CAOMqctRQKf0e9CpTG4H8GVABWZUwrQb4+8Mos0Wnu5--FVkT-g@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 05 Sep 2011 22:51:07 +0200
Message-ID: <1315255867.4616.61.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 178.17.94.131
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
X-List-Received-Date: Mon, 05 Sep 2011 21:28:18 -0000

Hi,

I think it is not GRUB related problem, more probably there is some HW
problem on Your serial port. Try to check idle voltage on RxD pin of
serial port (best with oscilloscope... :-) ). Or You can have some
unwanted "leakage" between pins of connector or wires in cable (check
resistance between wires of cable) etc.

Normal serial port should NEVER do anything if there is nothing
connected to it. According to RS232 (V24) specification there should be
voltage in range from -12V to -3V on RxD pin in idle state (in simplest
case there is some internal pull-up resistor connected from RxD to -Vcc
directly inside UART or something else...).
In this normal case nothing is received by serial port and nothing will
be interpreted as keypress in GRUB, i.e. GRUB will boot normally.

In Your case, probably something causes some noise on RxD pin or there
is bad voltage level on RxD pin (e.g. >=3D +3V or near to 0V etc.) when
nothing is connected - so serial port interprets it as receiving some
character(s).
When You connect Your serial port to another device (notebook in Your
case), RxD is set to correct idle voltage from connected idle TxD, so
the problem is corrected.

From my long praxis with serial ports on different PCs and another
(non-PC) devices, manufacturers very very often don't respect RS232
(V24) specification (mainly for RxD/TxD signals voltage levels). It
often caused bad situations, some of them were in fact the same as Your
case.

Using of DTR line is fine but if You have some HW problem on RxD line,
there could be the same problem also on DTR (RTS, CTS ...) line and
final effect will be the same...
Additionally, lot of devices are working without using any additional
link/modem state signals (i.e., only signals RxD, TxD and GND are used),
it is simplest and almost working solution (and working well - of course
it depends of kind of communication and it also expects that RS232
specification is not violated and all HW is in order...).

Best regards
Ales
=20

Michal Suchanek wrote:
> 2011/8/24 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com=
>:
> > On 24.08.2011 11:16, Michal Suchanek wrote:
> >> Hello,
> >>
> >> I was experiencing a mysterious error with grub. It would not boot
> >> with timeout set.
> >>
> >> It turns out that setting serial IO disables timeout.
> > Check your contacts. Bad contacts are known to send noise on I/O whic=
h
> > GRUB interprets as keypresses.
>=20
> I did not have the cable connected at all at the other end. Connecting
> it to my notebook resolves the problem.
>=20
> Still it is definitely a bug in Grub that it interprets noise as keypre=
sses.
>=20
> Is there not DTR line?
>=20
> If every switch with serial console failed to boot when there is
> nothing connected to it there would be no internet. This is not how a
> serial enabled device should behave.
>=20
> Thanks
>=20
> Michal
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



