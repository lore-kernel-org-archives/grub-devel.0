Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OVroU-000109-Dg
	for mharc-grub-devel@gnu.org; Mon, 05 Jul 2010 15:58:46 -0400
Received: from [140.186.70.92] (port=45988 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OVroR-0000zC-OC
	for grub-devel@gnu.org; Mon, 05 Jul 2010 15:58:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OVroQ-0004RN-3e
	for grub-devel@gnu.org; Mon, 05 Jul 2010 15:58:43 -0400
Received: from smtp-out3.iol.cz ([194.228.2.91]:51489)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OVroP-0004R8-NX
	for grub-devel@gnu.org; Mon, 05 Jul 2010 15:58:42 -0400
Received: from antivir5.iol.cz (unknown [192.168.30.212])
	by smtp-out3.iol.cz (Postfix) with ESMTP id DAFA2BC8D74
	for <grub-devel@gnu.org>; Mon,  5 Jul 2010 19:58:39 +0000 (UTC)
Received: from localhost (antivir5.iol.cz [127.0.0.1])
	by antivir5.iol.cz (Postfix) with ESMTP id BCE4E1E8031
	for <grub-devel@gnu.org>; Mon,  5 Jul 2010 21:58:39 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir5.iol.cz ([127.0.0.1])
	by localhost (antivir5.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id 52rtN-LhE1jQ for <grub-devel@gnu.org>;
	Mon,  5 Jul 2010 21:58:39 +0200 (CEST)
Received: from port1.iol.cz (unknown [192.168.30.91])
	by antivir5.iol.cz (Postfix) with ESMTP id 794DE1E8032
	for <grub-devel@gnu.org>; Mon,  5 Jul 2010 21:58:39 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: ApoBANrWMUxVRnXk/2dsb2JhbAAHgxWBAcpVkQOBKYMKcgSEG4NJ
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port1.iol.cz with ESMTP; 05 Jul 2010 21:58:39 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTin2uxCW8DljqN4VzXER9jzvzelf_gECviyGPprF@mail.gmail.com>
References: <AANLkTinNa5Z14lEDVGlQzrQErNNrfD1saC_KBELung2q@mail.gmail.com>
	<4C2E1FCA.2000300@gmail.com> <1278350082.4721.23.camel@pracovna>
	<AANLkTin2uxCW8DljqN4VzXER9jzvzelf_gECviyGPprF@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Mon, 05 Jul 2010 21:58:37 +0200
Message-Id: <1278359918.4721.131.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: USB Driver uhci.c legacy mode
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
X-List-Received-Date: Mon, 05 Jul 2010 19:58:44 -0000

jonatan perry wrote:
> Hello Ales,
> Unfortunately, the discussed platform (Lenovo t410 laptop) includes no
> UHCI controller along with the EHCI, as well no BIOS USB 1.0 (UHCI)
> legacy support.
> as I understand from the EHCI specs there are several legacy
> registers, named USBLEGSUP and USBLEGCTLSTS, can I assists those
> registers in order to achieve legacy support?
> I didn't found any source code examples nor additional documentation
> regarding those registers.
>=20
> any help would be most welcome.

Hi,

in this case it looks like You unfortunately cannot use USB devices with
GRUB2 because GRUB2 does not support EHCI controllers yet.

Short and simplified overview - to clarify some things/words/terms:

- GRUB2 currently supports OHCI and UHCI USB controllers only (these
controllers support USB 1.1 devices only - "low speed" and "full
speed").

- EHCI is another kind of USB controller than UHCI or OHCI - it supports
USB 2.0 devices only ("high speed"). Unfortunately, GRUB2 currently does
not have driver module for EHCI.

- According to UHCI/OHCI/EHCI specification, "legacy support" means HW
emulation of USB mouse&keyboard as PS/2 devices. I.e., USB mouse or
keyboard looks like connected via PS/2 port. It is useful for BIOS,
bootloaders and some other software (like old DOS) which does not have
its own USB support.

- Some BIOSes (for example on my computer...) mean by "legacy support"
also booting from USB. In this case is connected USB disk "emulated" as
HD (or FD) by BIOS. Such kind of booting should work also with GRUB2 and
You don't need to use uhci/ohci module.

- "Legacy support" DOES NOT (or, better, should not) mean support of
USB1.1 devices, i.e., You cannot "switch" EHCI to UHCI (or OHCI) via
"legacy support". The only one possible way is to add EHCI support into
GRUB2 (new driver module).

- USB 2.0 devices (USB disks etc.) are mostly backwards compatible, i.e.
they are working also when connected to OHCI/UHCI controllers.

Regards
Ales

>=20
> On Mon, Jul 5, 2010 at 8:14 PM, Ale=C5=A1 Nesrsta <starous@volny.cz> wr=
ote:
>         > On 07/02/2010 12:30 PM, jonatan perry wrote:
>         > > Hi all,
>         > > I am using grub2 uhci.c usb driver for testing new
>         hardware, on some
>         > > occuisions the UHCI signature test fails (can be found on
>         the PCI
>         > > iteration routine), the driver thest if the controller
>         founded by PCI
>         > > has a signature as uhci should have (0x0c0300), on some of
>         my new
>         > > hardwares the signature is as EHCI (usb 2.0) means
>         0x0c0302, if i
>         > > change the signature that the driver searches the rest of
>         the driver
>         > > fails, probably because i need to activate a legacy bit in
>         the
>         > > configuration register in the EHCI Controller.
>         > EHCI is never alone. It must always have a companion
>         controller (UHCI or
>         > OHCI). Also be sure to use either bzr trunk or usb branch.
>        =20
>        =20
>         Note:
>         Unfortunately, according to specification, EHCI can be
>         installed alone
>         (without companion UHCI or OHCI controller(s)) but it is
>         probably very
>         rare computer HW configuration.
>         Try command "lspci" in Linux and search for lines with "USB
>         Controller"
>         - if You will find EHCI only, You really have "EHCI only"
>         computer.
>         But You can have some bad BIOS setting (You should enable USB
>         1.1
>         controller(s) in BIOS.).
>        =20
>        =20
>         > > i have searched EHCI Specs for legacy mode and could not
>         understand
>         > > how to configure legacy mode... and i hope some of you guy
>         could help me.
>         > >
>         > > thanks!
>         > >
>         > >
>         > > _______________________________________________
>         > > Grub-devel mailing list
>         > > Grub-devel@gnu.org
>         > > http://lists.gnu.org/mailman/listinfo/grub-devel
>         > >
>         >
>         >
>         > _______________________________________________
>         > Grub-devel mailing list
>         > Grub-devel@gnu.org
>         > http://lists.gnu.org/mailman/listinfo/grub-devel
>        =20
>        =20
>         _______________________________________________
>         Grub-devel mailing list
>         Grub-devel@gnu.org
>         http://lists.gnu.org/mailman/listinfo/grub-devel
>        =20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


