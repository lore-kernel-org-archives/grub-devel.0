Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vz0ND-0007kS-I4
	for mharc-grub-devel@gnu.org; Fri, 03 Jan 2014 03:44:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35461)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1Vz0N4-0007aW-PP
	for grub-devel@gnu.org; Fri, 03 Jan 2014 03:44:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1Vz0Mx-0004G0-7W
	for grub-devel@gnu.org; Fri, 03 Jan 2014 03:44:46 -0500
Received: from weald.air.saab.se ([136.163.212.3]:56847)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1Vz0Mw-0004E5-U2
	for grub-devel@gnu.org; Fri, 03 Jan 2014 03:44:39 -0500
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id s038iQ2a017709
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 3 Jan 2014 09:44:26 +0100
Received: from corpappl741.corp.saab.se ([136.163.101.16])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id s038iLOA021372
	for <grub-devel@gnu.org>; Fri, 3 Jan 2014 09:44:22 +0100
Received: from CORPAPPL747.corp.saab.se ([169.254.4.221]) by
	corpappl741.corp.saab.se ([136.163.101.16]) with mapi id 14.03.0174.001;
	Fri, 3 Jan 2014 09:44:21 +0100
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH]: xHCI/EHCI - Windows - BIOS bug interaction.
Thread-Topic: [PATCH]: xHCI/EHCI - Windows - BIOS bug interaction.
Thread-Index: Ac78n2jE0i0yH6muTUOJx/wkwYLbKwADmXxwABFzQAAAGCtIcAAX2qCAAqqVTKA=
Date: Fri, 3 Jan 2014 08:44:21 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F968D85@corpappl747.corp.saab.se>
References: <BBCDB0B9B472124D9EED8CB900AA04CA1F9647AC@corpappl747.corp.saab.se>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F9667D1@corpappl747.corp.saab.se>
	<52B35C26.3020009@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F9688A1@corpappl747.corp.saab.se>
	<52B49E6D.4010105@volny.cz>
In-Reply-To: <52B49E6D.4010105@volny.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: s038iLOA021372
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=2.67, required 5, BAYES_50 0.80,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79, TW_XH 0.08)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1389343462.41559@B1w24U3HHMKQJzdzPOH5gg
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Fri, 03 Jan 2014 09:44:26 +0100 (CET)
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
X-List-Received-Date: Fri, 03 Jan 2014 08:44:54 -0000

Ale=B9,

Sorry for the late reply. Holliday vaccation. :)

> Hi Christian,
>=20
> I think - generally, if OS is able to work with this Intel chipset, then
> it should handle change of XUSB2PR and USB3_PSSEN registers state during
> reboot (or sleep/resume).
> In opposite case, when OS is not able to work with this chipset, then OS
> will not touch these registers - and routing to EHCI is the default
> state, so no problem should happen.

Yes. I think this is the case with Windows if Intel drivers are used.
Otherwise I think generic Microsoft xHCI drivers are used, and they don't k=
now anything about Intel specific bugs.

>=20
> But I am little bit confused:
>=20
> I searched XUSB2PR and USB3_PSSEN PCI registers in official xHCI
> specification "eXtensible Host Controller Interafce for Universal Serial
> Bus (xHCI)", Revision 1.0, 5/21/10 (downloaded from www.intel.com) - and
> I didn't find them.
> Additionally, as far as I understood xHCI specification, xHCI concept is
> to avoid such port switching (similar to EHCI ports switching to
> companion OHCI/UHCI controllers).

Maybe I did not clarify my late findings properly.
This is not a xHCI spec problem, but rather an Intel PantherPoint chipset p=
roblem.

 > Then I tried to find datasheet of Intel pantherpoint chipset - and I
> found document "Intel 7 Series / C216 Chipset Family Platform Controller
> Hub (PCH)", June 2012. And this document includes description of XUSB2PR
> and USB3_PSSEN PCI registers.

Ah, yes. Correct. :)

> So:
> Are these PCI registers some only Intel-specific special "non-official"
> extension? (It looks like that - according to comments in Linux kernel
> source.)
> Or are them some new "official" xHCI add-on mentioned in some newer
> version of xHCI specification, unknown for us yet?
> How can I distinguish if xHCI contains these (possibly non-official -
> but very important) special PCI registers or not? Only by Vendor/Device
> IDs? Or is there some system, e.g. similar to PCI Capabilities etc?

These registers are Intel Pantherpoint specific as far as I understand. By =
deviceid only.

I did this before you sent your patch last time. It includes the Panterpoin=
t chipset id.
(local changes only). They still fit better in a separate quirk or xhci-dri=
ver module as you suggested.

Index: grub-core/bus/usb/ehci.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- grub-core/bus/usb/ehci.c    (revision 6012)
+++ grub-core/bus/usb/ehci.c    (revision 6013)
@@ -41,6 +41,9 @@
  */

 #define GRUB_EHCI_PCI_SBRN_REG  0x60
+#define GRUB_XHCI_PCI_XUSB2PR   0xD0
+#define GRUB_XHCI_PCI_USB3_PSSEN 0xD8
+#define GRUB_XHCI_INTEL_PPT_PCIID 0x1e318086

 /* Capability registers offsets */
 enum
@@ -458,6 +461,41 @@
   return GRUB_USB_ERR_NONE;
 }

+static int
+grub_xhci_quirk_fix (grub_pci_device_t dev, grub_pci_id_t pciid,
+                     void *data __attribute__ ((unused)))
+{
+  grub_uint32_t class_code;
+  grub_uint32_t interf;
+  grub_uint32_t subclass;
+  grub_uint32_t class;
+  grub_pci_address_t addr;
+
+  addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
+  class_code =3D grub_pci_read (addr) >> 8;
+  interf =3D class_code & 0xFF;
+  subclass =3D (class_code >> 8) & 0xFF;
+  class =3D class_code >> 16;
+
+  /* This is an Intel Pantherpoint xHCI controller.
+   * Quirk fix to put all ports in 2.0 mode.
+   * To be removed when xHCI is properly introduced.
+   */
+  if (class =3D=3D 0x0c && subclass =3D=3D 0x03 && interf =3D=3D 0x30 &&
+      pciid =3D=3D GRUB_XHCI_INTEL_PPT_PCIID)
+    {
+      grub_dprintf("ehci", "Intel PPT, applying quirk fix.\n");
+      addr =3D grub_pci_make_address (dev, GRUB_XHCI_PCI_USB3_PSSEN);
+      grub_pci_write_word (addr, 0x0);
+      grub_pci_read_word(addr);
+      addr =3D grub_pci_make_address (dev, GRUB_XHCI_PCI_XUSB2PR);
+      grub_pci_write_word (addr, 0x0);
+      grub_pci_read_word(addr);
+    }
+
+  return 0;
+}
+
 /* PCI iteration function... */
 static int
 grub_ehci_pci_iter (grub_pci_device_t dev, grub_pci_id_t pciid,
@@ -1844,6 +1882,12 @@
   grub_pci_iterate (grub_ehci_pci_iter, NULL);
 }

+static void
+grub_xhci_quirk (void)
+{
+  grub_pci_iterate (grub_xhci_quirk_fix, NULL);
+}
+
 static grub_err_t
 grub_ehci_restore_hw (void)
 {
@@ -1967,6 +2011,7 @@
   COMPILE_TIME_ASSERT (sizeof (struct grub_ehci_qh) =3D=3D 96);

   grub_boot_time ("Initing EHCI hardware");
+  grub_xhci_quirk ();
   grub_ehci_inithw ();
   grub_boot_time ("Registering EHCI driver");
   grub_usb_controller_dev_register (&usb_controller);

> Answers of these questions will be important in case when we will try to
> support xHCI in GRUB.

At first I too thought that these vere more xHCI specific than they were.
I have reduced this problem to "nice to have" from by behalf rather than
"must have bugfix".
I think this will only appear on this Intel chipset, possibly BIOS bug(?) s=
elected OS (Win7+) without Intel specific xHCI driver...
Not so many users are likely to get bitten by this.

regards && late season greetings. :)
Christian

> BR,
> Ales
>=20
>=20
> Dne 20.12.2013 08:38, Melki Christian (consultant) napsal(a):
> > Ale=B9,
> >
> > You're right. The code was not meant to be final commit or anything.
> > Just a base for discussion.
> > I have added a filter for the chipset in question in my code, but I'm m=
ore
> curious about odd cases.
> > What happens if BIOS intentionally sets ports to USB 3.0 in the port ro=
uting
> registers of said chipset?
> > Will all OS drivers handle that I have routed the ports to the EHCI
> controller? Or will stuff break, but the other way around?
> > Linux does this on _shutdown_ which means that it assumes, that
> whatever BIOS does it will be beneficial for the OS booting.
> > We do this on boot, after BIOS, which means we could be breaking stuff
> instead.
> >
> > Regards,
> > Christian


