Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I3WEt-0003nx-PE
	for mharc-grub-devel@gnu.org; Wed, 27 Jun 2007 08:03:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I3WEs-0003mz-AF
	for grub-devel@gnu.org; Wed, 27 Jun 2007 08:03:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I3WEo-0003it-Rd
	for grub-devel@gnu.org; Wed, 27 Jun 2007 08:03:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I3WEo-0003iY-Ei
	for grub-devel@gnu.org; Wed, 27 Jun 2007 08:03:10 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I3WEn-0001e6-SC
	for grub-devel@gnu.org; Wed, 27 Jun 2007 08:03:09 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1I3WEk-0006tE-MH; Wed, 27 Jun 2007 14:03:07 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1I3WFw-000554-IA; Wed, 27 Jun 2007 14:04:20 +0200
Date: Wed, 27 Jun 2007 14:04:20 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070627120420.GB19302@aragorn>
References: <20070626090831.2EBD0202@majestix.behrle.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070626090831.2EBD0202@majestix.behrle.dyndns.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Spam-Score: -0.1 (/)
X-detected-kernel: Genre and OS details not recognized.
Cc: 430513@bugs.debian.org, 430513-forwarded@bugs.debian.org,
	Mathias Behrle <mathias.behrle@gmx.de>
Subject: problem with grub-probe on EVMS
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
X-List-Received-Date: Wed, 27 Jun 2007 12:03:14 -0000


Hi grub-devel!

Any idea about this one?

On Tue, Jun 26, 2007 at 11:08:03AM +0200, Mathias Behrle wrote:
> 
> (x86_64)root@obelix:~# grub-probe -v /
> grub-probe: info: changing current directory to /dev
> grub-probe: info: changing current directory to usb
> grub-probe: info: changing current directory to snd
> grub-probe: info: changing current directory to net
> grub-probe: info: changing current directory to loop
> grub-probe: info: changing current directory to shm
> grub-probe: info: changing current directory to pts
> cannot find a GRUB drive for /dev/dm-11.
> (x86_64)root@obelix:~# grub-probe -v /boot
> grub-probe: info: changing current directory to /dev
> grub-probe: info: changing current directory to usb
> grub-probe: info: changing current directory to snd
> grub-probe: info: changing current directory to net
> grub-probe: info: changing current directory to loop
> grub-probe: info: changing current directory to shm
> grub-probe: info: changing current directory to pts
> cannot find a GRUB drive for /dev/dm-12.


On Mon, Jun 25, 2007 at 11:07:35AM +0200, Mathias Behrle wrote:
>
> The boot volume (/dev/sda1 = hd0,1) nevertheless is a evms compatibilty volume,
> i.e. "normal" ext3 volume. The root volume is an evms region on a lvm2
> container.
>
> -- Package-specific info:
>
> *********************** BEGIN /proc/mounts
> rootfs / rootfs rw 0 0
> none /sys sysfs rw,nosuid,nodev,noexec 0 0
> none /proc proc rw,nosuid,nodev,noexec 0 0
> udev /dev tmpfs rw 0 0
> /dev/evms/root64 / xfs rw,noatime 0 0
> /dev/evms/root64 /dev/.static/dev xfs rw 0 0
> tmpfs /lib/init/rw tmpfs rw,nosuid 0 0
> usbfs /proc/bus/usb usbfs rw,nosuid,nodev,noexec 0 0
> tmpfs /dev/shm tmpfs rw,nosuid,nodev 0 0
> devpts /dev/pts devpts rw,nosuid,noexec 0 0
> /dev/evms/sda1 /boot ext3 rw,data=ordered 0 0
> /dev/evms/tmp /tmp ext2 rw 0 0
> /dev/evms/var /var xfs rw,noatime 0 0
> /dev/evms/home /home xfs rw,noatime 0 0
> nfsd /proc/fs/nfsd nfsd rw 0 0
> rpc_pipefs /var/lib/nfs/rpc_pipefs rpc_pipefs rw 0 0
> *********************** END /proc/mounts
>
> *********************** BEGIN /boot/grub/device.map
> (hd0) /dev/sda
> (hd1) /dev/sdb
> *********************** END /boot/grub/device.map

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


