Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLQrb-0003iO-3r
	for mharc-grub-devel@gnu.org; Sat, 02 Feb 2008 17:29:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLQrY-0003fX-LL
	for grub-devel@gnu.org; Sat, 02 Feb 2008 17:29:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLQrX-0003eP-Tg
	for grub-devel@gnu.org; Sat, 02 Feb 2008 17:29:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLQrX-0003e7-QP
	for grub-devel@gnu.org; Sat, 02 Feb 2008 17:29:27 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JLQrX-00020S-HI
	for grub-devel@gnu.org; Sat, 02 Feb 2008 17:29:27 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JLQph-00038E-C9
	for grub-devel@gnu.org; Sat, 02 Feb 2008 23:27:34 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JLQne-0001Lj-W5
	for grub-devel@gnu.org; Sat, 02 Feb 2008 23:25:26 +0100
Date: Sat, 2 Feb 2008 23:25:26 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080202222526.GA3522@thorin>
References: <87ve57cifg.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87ve57cifg.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: PCI+ATA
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
X-List-Received-Date: Sat, 02 Feb 2008 22:29:28 -0000

On Sat, Feb 02, 2008 at 07:38:43PM +0100, Marco Gerards wrote:
> Hi,
> 
> Here is a patch for testing purposes.  I hope people can test this on
> actual hardware.  Testing will help a lot for the development of the
> ATA driver.
> 
> The code to reset the channel was removed, replace with something that
> only queries the channel.  Code for probing IDE Controllers on the PCI
> bus is added.  Channels in compatibility mode were supported and are
> still supported.  Now also more controllers should be used, but I
> don't have boxes to test this on and qemu can't be used for this.  So
> please test.

You forgot to remove the `grub_disk_firmware_is_tainted' hack.  That prevents
biosdisk from working afterwards (but it doesn't affect my test, see below).

> Please tell me (read this before testing!):
> 
> 1) Does it work perfectly (yes/no) as in, all devices are detected and
>    can be accessed.  If no: what's the problem.

Hangs during init.  Messages printed:

disk/ata.c:470: PCI dev (0,6,0) compat=0 rega=0x1f0 regb=0x3f6
disk/ata.c:339: detecting device 0,0 (0x1f0, 0x3f6)
disk/ata.c:376: Registers: 1 1 0 0
disk/ata.c:397: ATA detected
disk/ata.c:212: Serial: 5JXEZS01
disk/ata.c:214: Firmware: 8.01
disk/ata.c:216: Model: ST340014A
disk/ata.c:218: Addressing: 2 #sectors: 78165360
disk/ata.c:339: detecting device 0,1 (0x1f0, 0x3f6)
disk/ata.c:376: Registers: 1 1 0 0
disk/ata.c:397: ATA detected

ctrl-alt-del stops working (scrambled IDT ?)

> 2) Did it work before applying this patch? (yes/no)

It detected my CD drive (ata3), but was unable to access it.  The following
command:

  ls (ata3)/

just hangs, producing no debugging output, and makes ctrl-alt-del stop
working as well.  It _did_ archieve to make the drive spin, though.

> 3) "rmmod ata", "insmod biosdisk" can you still access your disks

N/A

> 4) Same as 3, but before applying this patch

Note: insmodding biosdisk is likely impossible when you can't access the
disks ;-)

When disabling `grub_disk_firmware_is_tainted', and loading both (preloaded
in core.img), I can still access the hard disk via (hd0) (however, note the
hard disk wasn't detected by ata.mod, only the CD).

> 5) If there are problems, use:
> set debug=ata
> insmod ata

In case this helps:

grub> lspci
00:00.0 005e:10de.0 Memory Controller
00:01.0 0050:10de.0 ISA Bridge
00:01.1 0052:10de.1 Serial Bus Controller
00:02.0 005a:10de.0 Serial Bus Controller
00:02.1 005b:10de.1 Serial Bus Controller
00:04.0 0059:10de.0 Multimedia Audio Device
00:06.0 0053:10de.0 IDE Controller
00:07.0 0054:10de.0 IDE Controller
00:08.0 0055:10de.0 IDE Controller
00:09.0 005c:10de.0 PCI-PCI Bridge
00:0a.0 0057:10de.0 Unknown Bridge
00:0b.0 005d:10de.0 PCI-PCI Bridge
00:0c.0 005d:10de.0 PCI-PCI Bridge
00:0d.0 005d:10de.0 PCI-PCI Bridge
00:0e.0 005d:10de.0 PCI-PCI Bridge
00:18.0 1100:1022.0 Host Bridge
00:18.1 1101:1022.1 Host Bridge
00:18.2 1102:1022.2 Host Bridge
00:00.0 94c3:1002.0 VGA Controller
00:00.1 aa10:1002.1 Multimedia device
00:07.0 0002:1102.0 Multimedia Audio Device
00:07.1 7002:1102.1 Unknown Input Device

$ sudo lspci
00:00.0 Memory controller: nVidia Corporation CK804 Memory Controller (rev a3)
00:01.0 ISA bridge: nVidia Corporation CK804 ISA Bridge (rev a3)
00:01.1 SMBus: nVidia Corporation CK804 SMBus (rev a2)
00:02.0 USB Controller: nVidia Corporation CK804 USB Controller (rev a2)
00:02.1 USB Controller: nVidia Corporation CK804 USB Controller (rev a3)
00:04.0 Multimedia audio controller: nVidia Corporation CK804 AC'97 Audio Controller (rev a2)
00:06.0 IDE interface: nVidia Corporation CK804 IDE (rev f2)
00:07.0 IDE interface: nVidia Corporation CK804 Serial ATA Controller (rev f3)
00:08.0 IDE interface: nVidia Corporation CK804 Serial ATA Controller (rev f3)
00:09.0 PCI bridge: nVidia Corporation CK804 PCI Bridge (rev a2)
00:0a.0 Bridge: nVidia Corporation CK804 Ethernet Controller (rev a3)
00:0b.0 PCI bridge: nVidia Corporation CK804 PCIE Bridge (rev a3)
00:0c.0 PCI bridge: nVidia Corporation CK804 PCIE Bridge (rev a3)
00:0d.0 PCI bridge: nVidia Corporation CK804 PCIE Bridge (rev a3)
00:0e.0 PCI bridge: nVidia Corporation CK804 PCIE Bridge (rev a3)
00:18.0 Host bridge: Advanced Micro Devices [AMD] K8 [Athlon64/Opteron] HyperTransport Technology Configuration
00:18.1 Host bridge: Advanced Micro Devices [AMD] K8 [Athlon64/Opteron] Address Map
00:18.2 Host bridge: Advanced Micro Devices [AMD] K8 [Athlon64/Opteron] DRAM Controller
00:18.3 Host bridge: Advanced Micro Devices [AMD] K8 [Athlon64/Opteron] Miscellaneous Control
01:00.0 VGA compatible controller: ATI Technologies Inc Unknown device 94c3
01:00.1 Audio device: ATI Technologies Inc Unknown device aa10
05:07.0 Multimedia audio controller: Creative Labs SB Live! EMU10k1 (rev 04)
05:07.1 Input device controller: Creative Labs SB Live! Game Port (rev 01)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


