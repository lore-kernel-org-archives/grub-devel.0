Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtbrP-00025V-Ev
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 06:33:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48320)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VtbrG-00024r-KN
	for grub-devel@gnu.org; Thu, 19 Dec 2013 06:33:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1Vtbr9-00062q-FA
	for grub-devel@gnu.org; Thu, 19 Dec 2013 06:33:38 -0500
Received: from weald.air.saab.se ([136.163.212.3]:56124)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1Vtbr9-00062Y-5e
	for grub-devel@gnu.org; Thu, 19 Dec 2013 06:33:31 -0500
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id rBJBXT0f030147
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 19 Dec 2013 12:33:29 +0100
Received: from corpappl742.corp.saab.se ([136.163.101.17])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id rBJBXJhn005796
	for <grub-devel@gnu.org>; Thu, 19 Dec 2013 12:33:19 +0100
Received: from CORPAPPL747.corp.saab.se ([169.254.4.221]) by
	corpappl742.corp.saab.se ([136.163.101.17]) with mapi id 14.03.0174.001;
	Thu, 19 Dec 2013 12:33:18 +0100
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH]: xHCI/EHCI - Windows - BIOS bug interaction.
Thread-Topic: [PATCH]: xHCI/EHCI - Windows - BIOS bug interaction.
Thread-Index: Ac78n2jE0i0yH6muTUOJx/wkwYLbKwADmXxw
Date: Thu, 19 Dec 2013 11:33:18 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F9667D1@corpappl747.corp.saab.se>
References: <BBCDB0B9B472124D9EED8CB900AA04CA1F9647AC@corpappl747.corp.saab.se>
In-Reply-To: <BBCDB0B9B472124D9EED8CB900AA04CA1F9647AC@corpappl747.corp.saab.se>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: rBJBXJhn005796
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.793, required 5, PB_NE_FROMS 1.00,
	RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1388057599.88903@Oa+Ux8gTpy2rhYqnycZD2Q
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Thu, 19 Dec 2013 12:33:29 +0100 (CET)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 136.163.212.3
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
X-List-Received-Date: Thu, 19 Dec 2013 11:33:45 -0000

Addition:

Seems to be intel pantherpoint chipset specific.
So the issue is likely far smaller than I initially thought.
Code should probably be enclosed with vendor/product id test.
I'm not an USB expert. :)

Regards,
Christian

> -----Original Message-----
> From: grub-devel-bounces+christian.melki=3Dsaabgroup.com@gnu.org
> [mailto:grub-devel-bounces+christian.melki=3Dsaabgroup.com@gnu.org] On
> Behalf Of Melki Christian (consultant)
> Sent: den 19 december 2013 11:01
> To: grub-devel@gnu.org
> Subject: [PATCH]: xHCI/EHCI - Windows - BIOS bug interaction.
>=20
> Hi.
>=20
> Request for comments (patch is a local repository patch) so far:
>=20
> I noticed on some Dell 7010 machines the following behaviour with GRUB.
>=20
> Machine is cold-booted. - > USB keyboard works in GRUB -> Windows boots -
> > Windows does warm reboot -> USB keyboard does not work in GRUB.
> This only happens in the ports marked superspeed on the machine.
> A quick dig into the subject revealed something of interest that Sarah Sh=
arp
> added to Linux a while ago.
> The problem is that Windows seems to leave the the SS ports in SS mode
> when rebooting and a BIOS bug(?) on warm boot leads to not setting the SS
> ports in 2.0 mode.
> So in the ehci driver I identified the xHCI controller, disabled it and s=
et all
> ports in 2.0 mode in the port routing register, much like Linux does.
> This is a little odd, but I think GRUB needs this because it does not pro=
perly
> handle xHCI yet. GRUB needs to make sure that all ports are available as =
2.0
> mode ports.
> It seems to fix my problems atleast.
>=20
> Index: grub-core/bus/usb/ehci.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
> =3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- grub-core/bus/usb/ehci.c    (revision 6009)
> +++ grub-core/bus/usb/ehci.c    (working copy)
> @@ -41,6 +41,8 @@
>   */
>=20
>  #define GRUB_EHCI_PCI_SBRN_REG  0x60
> +#define GRUB_XHCI_PCI_XUSB2PR   0xD0
> +#define GRUB_XHCI_PCI_USB3_PSSEN 0xD8
>=20
>  /* Capability registers offsets */
>  enum
> @@ -507,6 +509,21 @@
>        subclass =3D (class_code >> 8) & 0xFF;
>        class =3D class_code >> 16;
>=20
> +      /* This is an xHCI controller.
> +       * Since GRUB does not currently handle xHCI we need
> +       * to make sure it is disabled and the ports put in 2.0 mode.
> +       * To be removed when xHCI is properly introduced.
> +       */
> +      if (class =3D=3D 0x0c && subclass =3D=3D 0x03 && interf =3D=3D 0x3=
0)
> +        {
> +          addr =3D grub_pci_make_address (dev, GRUB_XHCI_PCI_USB3_PSSEN)=
;
> +          grub_pci_write_word (addr, 0x0);
> +          grub_pci_read_word(addr);
> +          addr =3D grub_pci_make_address (dev, GRUB_XHCI_PCI_XUSB2PR);
> +          grub_pci_write_word (addr, 0x0);
> +          grub_pci_read_word(addr);
> +        }
> +
>        /* If this is not an EHCI controller, just return.  */
>        if (class !=3D 0x0c || subclass !=3D 0x03 || interf !=3D 0x20)
>         return 0;
>=20
> Regards,
> Christian
>=20


