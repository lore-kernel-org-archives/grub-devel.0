Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QwtA7-0008JN-Qk
	for mharc-grub-devel@gnu.org; Fri, 26 Aug 2011 05:57:19 -0400
Received: from eggs.gnu.org ([140.186.70.92]:40265)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1QwtA4-0008JE-K8
	for grub-devel@gnu.org; Fri, 26 Aug 2011 05:57:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1QwtA2-0008Ee-8k
	for grub-devel@gnu.org; Fri, 26 Aug 2011 05:57:16 -0400
Received: from smtp-out3.iol.cz ([194.228.2.91]:55793)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1QwtA1-0008E1-CX
	for grub-devel@gnu.org; Fri, 26 Aug 2011 05:57:14 -0400
Received: from antivir5.iol.cz (unknown [192.168.30.212])
	by smtp-out3.iol.cz (Postfix) with ESMTP id ABFF6BC8299
	for <grub-devel@gnu.org>; Fri, 26 Aug 2011 09:57:09 +0000 (UTC)
Received: from localhost (antivir5.iol.cz [127.0.0.1])
	by antivir5.iol.cz (Postfix) with ESMTP id 94A4B1E80A0
	for <grub-devel@gnu.org>; Fri, 26 Aug 2011 11:57:09 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir5.iol.cz ([127.0.0.1])
	by localhost (antivir5.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id SnzShV745Qe6 for <grub-devel@gnu.org>;
	Fri, 26 Aug 2011 11:57:09 +0200 (CEST)
Received: from port4.iol.cz (unknown [192.168.30.94])
	by antivir5.iol.cz (Postfix) with ESMTP id 327D61E8093
	for <grub-devel@gnu.org>; Fri, 26 Aug 2011 11:57:08 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AjYLAJRtV05VRnXk/2dsb2JhbAAMNoRMeaUKAQEBAQMBAQEgBEcbCRQGKgICJwEFHA4GCgmHdqkfkV2FO4ERBI4SgniTEg
Received: from 228.117.broadband3.iol.cz (HELO [192.168.8.160])
	([85.70.117.228])
	by port4.iol.cz with ESMTP; 26 Aug 2011 11:57:07 +0200
Subject: [PATCH] Re: [Fwd: [Resolved] Grub2 can not detect usb disk]
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4E512DF6.1030807@gmail.com>
References: <1313876741.5634.49.camel@pracovna> <4E512DF6.1030807@gmail.com>
Content-Type: multipart/mixed; boundary="=-iMEnpBmvQpTRI0BBEad5"
Date: Fri, 26 Aug 2011 11:57:06 +0200
Message-ID: <1314352626.2642.10.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
X-Received-From: 194.228.2.91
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
X-List-Received-Date: Fri, 26 Aug 2011 09:57:18 -0000


--=-iMEnpBmvQpTRI0BBEad5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Vladimir,

there is the patch with @Rock changes.

I hope I didn't make some mistake during cleanup/macroify...

You may note some additional cosmetic changes:

1.
...
+  /* Finish HC reset, HC remains disabled */
+  grub_uhci_writereg16(u, GRUB_UHCI_REG_USBCMD, 0);
+  /* Read back to be sure PCI write is done */
+  grub_uhci_readreg16(u, GRUB_UHCI_REG_USBCMD);
...
I think it is more safe to ensure the command is written into PCI
register before executing next code.

2.
-  /* Make sure UHCI is disabled!  */
-  grub_uhci_writereg16 (u, GRUB_UHCI_REG_USBCMD, 0);
-
It is not necessary yet because UHCI is disabled sooner in code which is
listed above in point 1.

3.
-  grub_uhci_writereg16 (u, GRUB_UHCI_REG_USBCMD, 1 | (1 << 7));
+  grub_uhci_writereg16 (u, GRUB_UHCI_REG_USBCMD,
+                        GRUB_UHCI_CMD_RUN_STOP | GRUB_UHCI_CMD_MAXP);
Some very small cleanup of previous code...


I very shortly tested this patch, it seems to be working OK.

Best regards,
Ales

Vladimir '=CF=86-coder/phcoder' Serbinenko p=C3=AD=C5=A1e v Ne 21. 08. 20=
11 v 18:10
+0200:
> On 20.08.2011 23:45, Ale=C5=A1 Nesrsta wrote:
> > Hi everybody,
> >
> > could anybody test changes from Cui Lei (see below) in uhci.c - if th=
ey
> > are generally working and does not have some negative effect on machi=
nes
> > with "normal" BIOS etc. ?
> >
> > Maybe such changes are related only to coreboot and some special use
> > case/platform, but probably they are related to needed change of UHCI
> > controller ownership and should be included into uhci.c code.
> >
> I don't think it is. The difference is that coreboot doesn't use USB
> itself so it's initialised but disabled initially which I expect also t=
o
> happen with some older BIOSes so this code is perfectly ok to be added
> generically.
> @Rock or Ale=C5=A1: Could someone of you clean this up (macroify and co=
mment
> style mainly) and supply as a .diff ?
> > Regards,
> > Ales
> >
> > -------- P=C5=99eposlan=C3=A1 zpr=C3=A1va --------
> > Od: Cui Lei <neverforget_2002@163.com>
> > Komu: Ale=C5=A1 Nesrsta <starous@volny.cz>
> > Kopie: The development of GNU GRUB <grub-devel@gnu.org>
> > P=C5=99edm=C4=9Bt: [Resolved] Grub2 can not detect usb disk
> > Datum: Fri, 19 Aug 2011 10:58:00 +0800
> >
> > Thank you for your help, very much! ^_^
> > This problem have been resolved and I can usb the usb_keyborard under=
=20
> > grub-shell and I can boot ubuntu11.04 from usb disk.
> > My mainboard is via 8595a, the usb controller is uhci.
> > I resolved it by add these code in the grub-core/bus/usb/uhci.c:
> >
> > (1)
> > 182   /*Set bus master*/
> > 183   addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
> > 184   grub_uint16_t val =3D grub_pci_read_word(addr);
> > 185   val =3D (val & ~0) | GRUB_PCI_COMMAND_BUS_MASTER;
> > 186   grub_pci_write_word(addr, val);
> >
> > (2)
> > 203   // Reset PIRQ and SMI
> > 204   addr =3D grub_pci_make_address (dev, 0xC0);      =20
> > //USBLEGSUP               0xc0
> > 205   grub_pci_write_word(addr, 0x8f00);      //USBLEGSUP_RWC      =20
> > 0x8f00  /* the R/WC bits */
> > 206   // Reset the HC
> > 207   grub_uhci_writereg16(u, GRUB_UHCI_REG_USBCMD, 0x0002);=20
> > //USBCMD_HCRESET  0x0002
> > 208   grub_millisleep(5);
> > 209   // Disable interrupts and commands (just to be safe).
> > 210   grub_outw (0, u->iobase + 4);       //USBINTR  4  /*Interrupt=20
> > enable register*/
> > 211   grub_uhci_writereg16 (u, GRUB_UHCI_REG_USBCMD, 0);
> >
> > I don't know whether it is useful to the other one, but may be a refe=
rence.
> >
> > BRs,
> >
> > Rock.
> >
> >> Hi,
> >>
> >> I am afraid, I maybe will not help You too much but I try it:
> >>
> >> I shortly looked into ML to Your posts. As I saw short part of debug
> >> output in one of Your e-mail, GRUB freezes when it wants to get devi=
ce
> >> descriptor - more precisely, when it requests first 8 bytes of devic=
e
> >> descriptor. It is the first thing which is done after address is
> >> assigned to the device.
> >>
> >> So, it looks like device does not set address properly (even if cont=
rol
> >> message Set Address returns success) or happened something else what
> >> prevent device to respond (but I don't know what...).
> >>
> >> For the first try You can increase related delays in usbhub.c:
> >>
> >> ...
> >>    /* Wait "recovery interval", spec. says 2ms */
> >>    grub_millisleep (2);<<<<---- HERE (try 4ms or more)
> >>
> >>    grub_usb_device_attach (dev);
> >> ...
> >>
> >> ...
> >>    /* Enable the port.  */
> >>    err =3D hub->controller->dev->portstatus (hub->controller, portno=
, 1);
> >>    if (err)
> >>      return;
> >>    hub->controller->dev->pending_reset =3D grub_get_time_ms () + 500=
0;
> >>
> >>    grub_millisleep (10);<<<<---- maybe here also
> >>
> >>    /* Enable the port and create a device.  */
> >>    dev =3D grub_usb_hub_add_dev (hub->controller, speed, portno, 0);
> >>    hub->controller->dev->pending_reset =3D 0;
> >>    if (! dev)
> >>      return;
> >> ...
> >>
> >> If this will not help You, I currently have no other idea what could=
 be
> >> the reason of timeout.
> >> I think You don't need EHCI because it looks like Set Address contro=
l
> >> message works (at least it does not return error), i.e. You probably
> >> have OHCI or UHCI USB (companion) controller on computer and Your de=
vice
> >> is working at full or low speed with Your USB controller.
> >>
> >> By the way, for the first look into ML I did not find which USB
> >> controller You have - OHCI/UHCI ? (which driver/module are You using=
 -
> >> ohci/uhci?) - and which machine/architecture is the computer You are
> >> trying to boot with GRUB2 - ?
> >> I sometimes had some unidentified problems on my UHCI/EHCI controlle=
r,
> >> mostly with port powering - UHCI does not have power management but =
EHCI
> >> does and if EHCI is not properly initialized by BIOS (it could be Yo=
ur
> >> case with coreboot, maybe ?) then USB ports are not properly powered=
.
> >> Another BIOS (coreboot?) issue could be improper handling of USB
> >> controller ownership.
> >>
> >> Do You have USB device connected directly into root port or via some=
 USB
> >> hub ? Try to do it in opposite way (i.e. if You are not using the US=
B
> >> hub, try use it and connect USB device via hub - maybe it helps...)
> >>
> >> Hmmm, I remember now one issue which could be related to Your proble=
m.
> >> On my very old machine with OHCI USB controller some devices are not
> >> working "for the first time". I am still not able to debug why it
> >> happened (it does not happened when full debug is active - so it loo=
ks
> >> like it is related to some timing). But I am afraid it will be not Y=
our
> >> case because device stops working after it is recognized, configured=
,
> >> usbms module loaded and GRUB USB device usb0 created.
> >> But - try load ohci/uhci module when USB disk is connected and then
> >> disconnect and connect it again after few seconds. In my case device
> >> becomes working as new usb device (i.e. usb1).
> >>
> >> Additionally, lot of manufacturers does not follow USB or USBMS
> >> specifications, as You can read in Linux source code of USB controll=
ers
> >> and USB mass storage devices and related documentation.
> >> Did You tried more different USB mass storage devices ?
> >> What is manufacturer&  type of Your USB mass storage device ?
> >>
> >> Of course, You can also try EHCI driver, it maybe can solve Your pro=
blem
> >> because of little bit different ports/devices handling. But EHCI dri=
ver
> >> is currently highly experimental, it still exists only as uncorrecte=
d
> >> and not accepted "patch". I have to do some improvement but I don't =
have
> >> sufficient time still, unfortunately...
> >> If You want try to use it, You can get my patch from ML (sent at
> >> 25.6.2011) and use it with related source code trunk branch revision
> >> (maybe also any later or current revision, because USB parts of GRUB=
 are
> >> not frequently changed). Please also read about know issue and anoth=
er
> >> limitations of the "zero version" of EHCI driver - e.g. it may not w=
ork
> >> if Your PC is not x86 machine or USB registers are mapped above 4GB =
etc.
> >>
> >> Sorry if You will wait longer time for my response in future - I don=
't
> >> check the post so often and additionally currently I am (and probabl=
y
> >> will be) longer time too busy - I am not regular GRUB2 contributor, =
I do
> >> something for GRUB2 USB part only time to time...
> >>
> >> BRs,
> >> Ales
> >>
> >>
> >> Cui Lei p=C3=AD=C5=A1e v =C3=9At 09. 08. 2011 v 11:05 +0800:
> >>> Hi Ale=C5=A1,
> >>> I am trying to boot OS from USB  disk, I use coreboot-v4 with grub2=
 as
> >>> payload, but my usb disk can not been
> >>> detect. I try to use usb-keyboard, it is not working.  I know you a=
re
> >>> working on the EHCI driver from Vladimir ,
> >>> could you give me some advices? Vladimir said it may need EHCI driv=
er,
> >>> but I think the usb device should run
> >>> with low-speed or full-speed if no EHCI driver.C
> >>>
> >>> Looking forward to your reply.
> >>> BRs,
> >>> Rock Cui.
> >>>
> >>>
> >
> >
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=-iMEnpBmvQpTRI0BBEad5
Content-Disposition: attachment; filename="usb_patch_uhci_110826_0"
Content-Type: text/x-patch; name="usb_patch_uhci_110826_0"; charset="UTF-8"
Content-Transfer-Encoding: 7bit

diff -purB ./grub/grub-core/bus/usb/uhci.c ./grub_patched/grub-core/bus/usb/uhci.c
--- ./grub/grub-core/bus/usb/uhci.c	2011-08-26 10:21:39.000000000 +0200
+++ ./grub_patched/grub-core/bus/usb/uhci.c	2011-08-26 11:29:52.000000000 +0200
@@ -36,11 +36,33 @@ GRUB_MOD_LICENSE ("GPLv3+");
 typedef enum
   {
     GRUB_UHCI_REG_USBCMD = 0x00,
+    GRUB_UHCI_REG_USBINTR = 0x04,
     GRUB_UHCI_REG_FLBASEADD = 0x08,
     GRUB_UHCI_REG_PORTSC1 = 0x10,
-    GRUB_UHCI_REG_PORTSC2 = 0x12
+    GRUB_UHCI_REG_PORTSC2 = 0x12,
+    GRUB_UHCI_REG_USBLEGSUP = 0xc0
   } grub_uhci_reg_t;
 
+/* R/WC legacy support bits */
+#define GRUB_UHCI_LEGSUP_END_A20GATE (1 << 15)
+#define GRUB_UHCI_TRAP_BY_64H_WSTAT  (1 << 11)
+#define GRUB_UHCI_TRAP_BY_64H_RSTAT  (1 << 10)
+#define GRUB_UHCI_TRAP_BY_60H_WSTAT  (1 <<  9)
+#define GRUB_UHCI_TRAP_BY_60H_RSTAT  (1 <<  8)
+
+/* Reset all legacy support - clear all R/WC bits and all R/W bits */
+#define GRUB_UHCI_RESET_LEGSUP_SMI ( GRUB_UHCI_LEGSUP_END_A20GATE \
+                                     | GRUB_UHCI_TRAP_BY_64H_WSTAT \
+                                     | GRUB_UHCI_TRAP_BY_64H_RSTAT \
+                                     | GRUB_UHCI_TRAP_BY_60H_WSTAT \
+                                     | GRUB_UHCI_TRAP_BY_60H_RSTAT )
+
+/* Some UHCI commands */
+#define GRUB_UHCI_CMD_RUN_STOP (1 << 0)
+#define GRUB_UHCI_CMD_HCRESET  (1 << 1)
+#define GRUB_UHCI_CMD_MAXP     (1 << 7)
+
+/* Important bits in structures */
 #define GRUB_UHCI_LINK_TERMINATE	1
 #define GRUB_UHCI_LINK_QUEUE_HEAD	2
 
@@ -181,6 +203,11 @@ grub_uhci_pci_iter (grub_pci_device_t de
   if (class != 0x0c || subclass != 0x03 || interf != 0x00)
     return 0;
 
+  /* Set bus master - needed for coreboot or broken BIOSes */
+  addr = grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
+  grub_pci_write_word(addr,
+    GRUB_PCI_COMMAND_BUS_MASTER | grub_pci_read_word(addr));
+
   /* Determine IO base address.  */
   addr = grub_pci_make_address (dev, GRUB_PCI_REG_ADDRESS_REG4);
   base = grub_pci_read (addr);
@@ -195,6 +222,19 @@ grub_uhci_pci_iter (grub_pci_device_t de
 
   u->iobase = base & GRUB_UHCI_IOMASK;
 
+  /* Reset PIRQ and SMI */
+  addr = grub_pci_make_address (dev, GRUB_UHCI_REG_USBLEGSUP);       
+  grub_pci_write_word(addr, GRUB_UHCI_RESET_LEGSUP_SMI);
+  /* Reset the HC */
+  grub_uhci_writereg16(u, GRUB_UHCI_REG_USBCMD, GRUB_UHCI_CMD_HCRESET); 
+  grub_millisleep(5);
+  /* Disable interrupts and commands (just to be safe) */
+  grub_uhci_writereg16(u, GRUB_UHCI_REG_USBINTR, 0);
+  /* Finish HC reset, HC remains disabled */
+  grub_uhci_writereg16(u, GRUB_UHCI_REG_USBCMD, 0);
+  /* Read back to be sure PCI write is done */
+  grub_uhci_readreg16(u, GRUB_UHCI_REG_USBCMD);
+
   /* Reserve a page for the frame list.  */
   u->framelist = grub_memalign (4096, 4096);
   if (! u->framelist)
@@ -252,9 +292,6 @@ grub_uhci_pci_iter (grub_pci_device_t de
   u->td[N_TD - 2].linkptr = 0;
   u->tdfree = u->td;
 
-  /* Make sure UHCI is disabled!  */
-  grub_uhci_writereg16 (u, GRUB_UHCI_REG_USBCMD, 0);
-
   /* Setup the frame list pointers.  Since no isochronous transfers
      are and will be supported, they all point to the (same!) queue
      head.  */
@@ -285,7 +322,8 @@ grub_uhci_pci_iter (grub_pci_device_t de
   u->qh[N_QH - 1].linkptr = 1;
 
   /* Enable UHCI again.  */
-  grub_uhci_writereg16 (u, GRUB_UHCI_REG_USBCMD, 1 | (1 << 7));
+  grub_uhci_writereg16 (u, GRUB_UHCI_REG_USBCMD,
+                        GRUB_UHCI_CMD_RUN_STOP | GRUB_UHCI_CMD_MAXP);
 
   /* UHCI is initialized and ready for transfers.  */
   grub_dprintf ("uhci", "UHCI initialized\n");

--=-iMEnpBmvQpTRI0BBEad5--


