Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1dmE-0003k5-Ne
	for mharc-grub-devel@gnu.org; Thu, 29 May 2008 04:46:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1dmC-0003jl-6Y
	for grub-devel@gnu.org; Thu, 29 May 2008 04:46:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1dmB-0003jY-CL
	for grub-devel@gnu.org; Thu, 29 May 2008 04:46:23 -0400
Received: from [199.232.76.173] (port=41393 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1dmB-0003jT-3X
	for grub-devel@gnu.org; Thu, 29 May 2008 04:46:23 -0400
Received: from mx20.gnu.org ([199.232.41.8]:55609)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Guenter.Ebermann@elektrobit.com>)
	id 1K1dmA-0003hP-NN
	for grub-devel@gnu.org; Thu, 29 May 2008 04:46:22 -0400
Received: from smtpgw2us.elektrobit.com ([207.170.229.72])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Guenter.Ebermann@elektrobit.com>) id 1K1dki-0006Zv-V0
	for grub-devel@gnu.org; Thu, 29 May 2008 04:46:22 -0400
Received: from usrdes01.ebgroup.elektrobit.com
	(usrdes01.us.ebgroup.elektrobit.com [172.18.145.16])
	by smtpgw2us.elektrobit.com (8.13.8/8.13.6) with ESMTP id
	m4T8fXWO003954
	for <grub-devel@gnu.org>; Thu, 29 May 2008 01:41:33 -0700
Received: from deeres01.ebgroup.elektrobit.com ([10.1.1.176]) by
	usrdes01.ebgroup.elektrobit.com with Microsoft
	SMTPSVC(5.0.2195.6713); Thu, 29 May 2008 01:41:33 -0700
X-MimeOLE: Produced By Microsoft Exchange V6.5
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="----------=_1212050493-32247-2"
Date: Thu, 29 May 2008 10:41:22 +0200
Message-ID: <03CD1BFAE1C5E943B6268B7A573E96037F25B3@deeres01.ebgroup.elektrobit.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Grub long delays loading
Thread-Index: AcjBZ8Wo5nTPVEr6S2+E9JcSdQPKYw==
From: <Guenter.Ebermann@elektrobit.com>
To: <grub-devel@gnu.org>
X-OriginalArrivalTime: 29 May 2008 08:41:33.0528 (UTC)
	FILETIME=[CC68ED80:01C8C167]
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(smtpgw2us.elektrobit.com [10.127.1.12]);
	Thu, 29 May 2008 01:41:33 -0700 (PDT)
X-Virus-Scanned: at elektrobit.com
X-detected-kernel: by mx20.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Grub long delays loading
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 29 May 2008 08:46:24 -0000

This is a multi-part message in MIME format...

------------=_1212050493-32247-2
Content-class: urn:content-classes:message
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline


Hello,

I'am running Grub on a standard i386 compatible PC. Grub comes pre-compiled
from debian stable distribution. The hard drive where Grub is installed is
Serial ATA.

1. Output of /etc/fstab:
proc		/proc	proc		defaults	0	0
rootfs	 	/	reiserfs	defaults	0	0
/dev/sda1 /mnt/shared reiserfs notail 0 0=20
/dev/sda5 /mnt/second reiserfs noauto 0 0=20
/dev/cdrom /cdrom auto noauto,user,ro 0 0=20
/dev/fd0 /floppy auto noauto,user,sync 0 0

2. Output from fdisk -l /dev/sda:
Disk /dev/sda: 82.3 GB, 82348277760 bytes
255 heads, 63 sectors/track, 10011 cylinders
Units =3D cylinders of 16065 * 512 =3D 8225280 bytes

   Device Boot      Start         End      Blocks   Id  System
/dev/sda1               1         510     4096543+  83  Linux
/dev/sda2             511       10011    76316782+   5  Extended
/dev/sda5             511        1403     7172991   83  Linux
/dev/sda6            1404        2296     7172991   83  Linux
/dev/sda7            2297       10011    61970706   83  Linux

3. We do not use RAID

4. Output of /proc/partitions:
major minor  #blocks  name

   8     0   80418240 sda
   8     1    4096543 sda1
   8     2          1 sda2
   8     5    7172991 sda5
   8     6    7172991 sda6
   8     7   61970706 sda7

Now to the problem, which is not strictly grub-specific:

We are producing a PCI Card (and software) for Bus measurements in automoti=
ve
environments. Sometimes (not always), whenever our PCI Card is plugged into=
 a
special PC it takes long time in the BIOS or at the beginning of the
boot-loader to carry on.

This error only occurs with one type of Mainboard, so we are not even sure =
if
its our fault! However our most important customer uses this kind of mainbo=
ard
with the bootloader grub.

The long timeout takes place after the last BIOS message (what I see every =
time
when I boot another OS ...) and before the first Bootloader Message (GRUB m=
enu)
so it is hard to judge for me where the timeout happens (in the BIOS or in =
the
boot loader).

Following timeouts where measured:
Bootloader Grub: 30 Minutes
Bootloader LILO: 1,5 Minutes

Because the timeout varies between the two bootloaders I suspect the timeou=
t is
produced in the bootloader code, perhaps because of an error or inconsitenc=
y in
the information the BIOS provided. Also in case of an error (long timeout) =
our
PCI-card is fully functional after linux is booted from either grub or lilo
bootloader!

Furthermore I have other hints. The timeout never occurs whenever I do _one=
_ of
the following:
* Boot from a USB stick (I boot a linux with syslinux bootloader from a
  FAT file system)
* Turn off SerialATA Support in the BIOS. What the BIOS then makes is
  the following: It does not show the SerialATA Chip on the PCI bus, it only
  shows a conventional IDE controller for backward compatibility with old O=
Ses.
* Do not use an PCI interrupt line in a PCI controller on our PCI
  expansion board. This is done the following way: We set the interrupt pin
  register to 0 in the config space of our PCI controller. This is an easy =
task
  because our PCI controller is in FPGA.
  Please note that our PCI expansion board has three PCI devices:
  1. Asynchronous PCI to PCI bridge and on the secondary bus side:
  2. One PCI controller in the FPGA (this device can generate an interrupt)
  3. One MPC5200 microcontroller
  I think it is harder for the BIOS code to set up the Interrupt controllers
  because of the fact that the device which generates the interrupt sits be=
hind
  a PCI to PCI bridge, because interrupt lines are interchanges in this cas=
e,
  depending on the device number.
  If we do not set the interrupt pin register to 1 the BIOS does think we do
  not have a PCI interrupt (via the PCI lines INTA# ...) and does not have =
to
  set up the interrupt controllers on the mainboard for our device.

The error is not special to one PCI slot in the mainboard. It happens in all
slots from time to time. Whenever we delete the ESCD info in BIOS the error
occurs more often.
=20=20
We have gone a long way to find the bug:
1. We bought an PCI bus analyzer and logged every access (to our devices) u=
p to
   the timeout whenever the error happens and once when the error did not
   happen, but we did not find one suspicious transaction.
2. We changed the PCI controller in the FPGA from an OpenCore-One to a
   commercial PCI controller IP. This does not change the error behaviour.

Now I am looking for possibilities how i could debug the problem. Perhaps by
instrumenting grub. Perhaps I can set a debug pin (e.g. on paralell port) in
the code which shows us if grub was already started when the timeout happen=
s?
The project I am working on perhaps allows me to look into this problem in
detail and of course eventual grub fixes will be commited back to the
community.

Do you have any further suggestions?

Thanks in advance!
Guenter Ebermann


----------------------------------------------------------------
Please note: This e-mail may contain confidential information
intended solely for the addressee. If you have received this
e-mail in error, please do not disclose it to anyone, notify
the sender promptly, and delete the message from your system.
Thank you.


------------=_1212050493-32247-2--


