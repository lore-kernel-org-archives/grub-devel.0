Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TKsFW-0003Z7-94
	for mharc-grub-devel@gnu.org; Sun, 07 Oct 2012 10:54:34 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56444)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michael-lists@physcip.uni-stuttgart.de>)
	id 1TKsFU-0003Z1-Ft
	for grub-devel@gnu.org; Sun, 07 Oct 2012 10:54:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michael-lists@physcip.uni-stuttgart.de>)
	id 1TKsFT-00056p-I9
	for grub-devel@gnu.org; Sun, 07 Oct 2012 10:54:32 -0400
Received: from medousa.rus.uni-stuttgart.de ([129.69.1.57]:50582)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michael-lists@physcip.uni-stuttgart.de>)
	id 1TKsFT-00056l-CP
	for grub-devel@gnu.org; Sun, 07 Oct 2012 10:54:31 -0400
Received: from localhost (localhost [127.0.0.1])
	by medousa.rus.uni-stuttgart.de (Postfix) with ESMTP id 7AB5938F0C
	for <grub-devel@gnu.org>; Sun,  7 Oct 2012 16:54:29 +0200 (CEST)
X-Virus-Scanned: by amavisd-new at medousa.rus.uni-stuttgart.de
Received: from medousa.rus.uni-stuttgart.de ([127.0.0.1])
	by localhost (medousa.rus.uni-stuttgart.de [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 9enKi_KFrMyc for <grub-devel@gnu.org>;
	Sun,  7 Oct 2012 16:54:28 +0200 (CEST)
Received: from purple.physcip.uni-stuttgart.de
	(purple.physcip.uni-stuttgart.de [129.69.74.129])
	by medousa.rus.uni-stuttgart.de (Postfix) with ESMTP
	for <grub-devel@gnu.org>; Sun,  7 Oct 2012 16:54:28 +0200 (CEST)
Received: from mkuron-mbp.home.kuron-germany.de
	(hsi-kbw-095-208-149-200.hsi5.kabel-badenwuerttemberg.de
	[95.208.149.200])
	by purple.physcip.uni-stuttgart.de (Postfix) with ESMTPSA id
	037C31FAAC3D
	for <grub-devel@gnu.org>; Sun,  7 Oct 2012 16:54:27 +0200 (CEST)
From: Michael Kuron <michael-lists@physcip.uni-stuttgart.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Subject: hdparm Security Unlock
Message-Id: <74D77075-2601-41CF-A2BA-E1305F751A42@physcip.uni-stuttgart.de>
Date: Sun, 7 Oct 2012 16:54:27 +0200
To: grub-devel@gnu.org
Mime-Version: 1.0 (Mac OS X Mail 6.1 \(1498\))
X-Mailer: Apple Mail (2.1498)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.69.1.57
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
X-List-Received-Date: Sun, 07 Oct 2012 14:54:33 -0000

Is there a reason why hdparm.mod does not currently support issuing the =
ATA SECURITY UNLOCK command to a hard drive?

Looking at hdparm.c, the only change required would be adding write =
support to grub_hdparm_do_ata_cmd() by doing the following. Write =
support is already present in grub_ahci_readwrite_real() and =
grub_pata_readwrite().

@@ -66,7 +66,7 @@
 static grub_err_t
 grub_hdparm_do_ata_cmd (grub_ata_t ata, grub_uint8_t cmd,
 			grub_uint8_t features, grub_uint8_t sectors,
-			void * buffer, int size)
+			void * buffer, int size, int write =3D 0)
 {
   struct grub_disk_ata_pass_through_parms apt;
   grub_memset (&apt, 0, sizeof (apt));
@@ -78,6 +78,7 @@
=20
   apt.buffer =3D buffer;
   apt.size =3D size;
+  apt.write =3D write;
=20
   if (ata->dev->readwrite (ata, &apt, 0))
     return grub_errno;

With that change, doing a Security Unlock should be possible using

#define GRUB_ATA_CMD_SECURITY_UNLOCK 0xf2
grub_uint16_t buf[256];
strncpy(buf+1, "Password", 32);
grub_hdparm_do_ata_cmd (ata, GRUB_ATA_CMD_SECURITY_UNLOCK, 0, 1, buf, =
sizeof (buf));

According to the ATA command specification, buf is 512 bytes long. The =
first byte is set to 0x00 when using the user password and 0x01 when =
using the master password. The second byte is ignored, and starting from =
the third byte we have the password string which has a length of 32 =
characters. According to the spec, the sector field is ignored;  however =
the Linux tool hdparm sets it to 1, so that's what I did above.

The Linux tool hdparm uses the command-line argument --security-unlock =
PWD (it doesn't have a single-letter shorthand form), so maybe we could =
use that here too (assuming the stuff above does actually work).

Regards,
Michael


