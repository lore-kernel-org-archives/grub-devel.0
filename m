Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMA4E-0006IR-Px
	for mharc-grub-devel@gnu.org; Mon, 04 Feb 2008 17:45:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMA4C-0006I7-QK
	for grub-devel@gnu.org; Mon, 04 Feb 2008 17:45:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMA4B-0006Hv-AO
	for grub-devel@gnu.org; Mon, 04 Feb 2008 17:45:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMA4B-0006Hs-5K
	for grub-devel@gnu.org; Mon, 04 Feb 2008 17:45:31 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JMA4A-0000Qm-Sx
	for grub-devel@gnu.org; Mon, 04 Feb 2008 17:45:31 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JMA46-0006ik-R2
	for grub-devel@gnu.org; Mon, 04 Feb 2008 23:45:29 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JMA2M-0007WL-2I
	for grub-devel@gnu.org; Mon, 04 Feb 2008 23:43:38 +0100
Date: Mon, 4 Feb 2008 23:43:38 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080204224338.GC28299@thorin>
References: <1202161005.7223.38.camel@xerces>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1202161005.7223.38.camel@xerces>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub2 and Linux software RAID devices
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
X-List-Received-Date: Mon, 04 Feb 2008 22:45:32 -0000

On Mon, Feb 04, 2008 at 09:36:45PM +0000, Sam Morris wrote:
> Hi there,
> 
> A while ago, I tried grub2 on my Debian system, which has my root
> filesystem on a Linux software RAID-1 array. I ran into some problems,
> and while they were raised here, nothing really came of them. Robert
> Millan suggested I post my problem again to see if anything can be done
> to fix it.
> 
> I think my problems stem from the Promise IDE controller that my second
> disk is connected to. It does not support 48-bit LBA addressing, and so
> any attempt to read the end of the disk using BIOS calls will fail. Of
> course, once an operating system has loaded its own driver for the
> controller, the disk can be read correctly.
> 
> Here's what the two disks look like:
> 
>         Model: Maxtor 6L300R0 (ide)
>         Disk /dev/hdb: 300GB
>         Sector size (logical/physical): 512B/512B
>         Partition Table: msdos
>         
>         Number  Start   End    Size   Type     File system  Flags
>          1      32.3kB  543MB  543MB  primary                    
>          2      543MB   300GB  300GB  primary  ext3         raid 
> 
> The first partition is swap, the second is the root filesystem.
> 
> The first problem is the operation of the grub-probe partition. Debian's
> post-install script runs the following command to determine which
> modules to include in the generated core.img file:
> 
>         grub-probe --target=partmap --device-map=/boot/grub/device.map /boot/grub
> 
> Which fails with the error:
> 
>         grub-probe: error: Cannot detect partition map for md0
> 
> It appears that grub-probe expects to find a partition table inside the
> RAID device, when of course, it is really in its containing
> device, /dev/hdb.

This is a known problem, and I roughly have a solution in mind, but I haven't
been able to reproduce it.  When I try to install Debian with /boot inside an
LVM, the installer hangs.  This option doesn't seem to be supported at all.

Furthermore, how do you boot that system with GRUB Legacy?

If you give me some details on how to reproduce the scheme in which /boot is
behind a lvm/raid abstraction, I could try to get this fixed.

> Debian's post-install script has actually been written to substitute 'pc
> gpt' if the partmap probing fails,

Actually, this was reverted a while ago.

> manually. However, I now hit the second problem: the menu that grub
> presents has no text! It seems to have an entry, however, as there is a
> highlighted line.

Which version did you try?  Is it more recent than 1.96 ?  We fixed bugs
producing this result recently.

> The third problem is that if I press enter, or wait for the timeout to
> finish, or the screen blanks, and I get the message "Booting '". The
> system then freezes and I have to use the hardware reset switch to
> continue (ctrl+alt+del does not work). Pressing 'e', or the up or down
> keys also freeze the system, without the "Booting '" message.

Where does GRUB get its grub.cfg from?  What are its contents? (from the POV
of GRUB;  use 'cat' to determine).

> Jeroen Dekkers previously suggested a patch to suppress the 'out of
> disk' error, at
> <http://www.mail-archive.com/grub-devel@gnu.org/msg02873.html> but no
> one ever committed it.

Ah, I see.  The patch looks correct to me;  only the description you gave
before isn't.

Any objection if I check that in ?  ChangeLog:

	Patch from Jeroen Dekkers.
	* disk/raid.c (grub_raid_scan_device): Reset `grub_errno' on disk
	failure, since succesfuly reading all array members might not be
	required.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


