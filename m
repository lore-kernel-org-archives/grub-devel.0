Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1St1lZ-0007fn-SF
	for mharc-grub-devel@gnu.org; Sun, 22 Jul 2012 15:24:33 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55331)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1St1lX-0007fg-TE
	for grub-devel@gnu.org; Sun, 22 Jul 2012 15:24:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1St1lW-0002IM-PD
	for grub-devel@gnu.org; Sun, 22 Jul 2012 15:24:31 -0400
Received: from smtp.volny.cz ([62.44.29.27]:52920)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1St1lW-0002I1-IV
	for grub-devel@gnu.org; Sun, 22 Jul 2012 15:24:30 -0400
Received: from [192.168.6.161] (unknown [193.86.90.90])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by smtp.volny.cz (Postfix) with ESMTP id AAD96C0454
	for <grub-devel@gnu.org>; Sun, 22 Jul 2012 21:24:17 +0200 (CEST)
Subject: Re: EHCI driver
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <500C3130.1050705@gmail.com>
References: <CADoB5KHrc-aKeHix6_Sqwvy3enOQV7by6pFHqwbLWiHYLTYJYA@mail.gmail.com>
	<1342625570.2494.11.camel@pracovna>  <500C3130.1050705@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Sun, 22 Jul 2012 21:24:16 +0200
Message-ID: <1342985056.2754.16.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 62.44.29.27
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
X-List-Received-Date: Sun, 22 Jul 2012 19:24:32 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 18.07.2012 17:32, Ale=C5=A1 Nesrsta wrote:
>=20
> > Hi Frank,
> >=20
> > You are probably right - it might be the problem with PCI bus master
> > settings! The same problem was solved in UHCI driver for coreboot by
> > Rock some time ago.
> >=20
> > Try this patch, please:
> >=20
>=20
> Feel free to commit this patch (especially given the confirmation that
> it works). My response time nowadays is long, feel free to commit USB
> patches as you see fit.

Hi Vladimir,

I commited two simple USB patches as trunk revision 4559 (see below).

The first one is the same patch of EHCI which was tested by Frank (and
also by me - in little bit another version of VMware).
The second one is in fact the same correction but in OHCI driver - I
expect there the same problem even nobody reported it yet (probably OHCI
is not so wide used as UHCI/EHCI and nobody tried OHCI with coreboot
yet...).

BR,
Ales

Commited patches:

diff
-purB ./grub/grub-core/bus/usb/ehci.c ./grub_patched/grub-core/bus/usb/eh=
ci.c
--- ./grub/grub-core/bus/usb/ehci.c	2012-07-19 23:05:24.993766000 +0200
+++ ./grub_patched/grub-core/bus/usb/ehci.c	2012-07-19
22:22:48.245011460 +0200
@@ -533,6 +533,11 @@ grub_ehci_pci_iter (grub_pci_device_t de
 			"EHCI grub_ehci_pci_iter: registers above 4G are not supported\n");
 	  return 0;
 	}
+
+      /* Set bus master - needed for coreboot, VMware, broken BIOSes
etc. */
+      addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
+      grub_pci_write_word(addr,
+          GRUB_PCI_COMMAND_BUS_MASTER | grub_pci_read_word(addr));
      =20
       grub_dprintf ("ehci", "EHCI grub_ehci_pci_iter: 32-bit EHCI OK
\n");
     }

diff
-purB ./grub/grub-core/bus/usb/ohci.c ./grub_patched/grub-core/bus/usb/oh=
ci.c
--- ./grub/grub-core/bus/usb/ohci.c	2012-07-19 23:05:24.993766000 +0200
+++ ./grub_patched/grub-core/bus/usb/ohci.c	2012-07-19
22:22:48.269010600 +0200
@@ -270,6 +270,11 @@ grub_ohci_pci_iter (grub_pci_device_t de
 	return 0;
 #endif
=20
+      /* Set bus master - needed for coreboot, VMware, broken BIOSes
etc. */
+      addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
+      grub_pci_write_word(addr,
+          GRUB_PCI_COMMAND_BUS_MASTER | grub_pci_read_word(addr));
+
       grub_dprintf ("ohci", "class=3D0x%02x 0x%02x interface 0x%02x\n",
 		    class, subclass, interf);
     }



