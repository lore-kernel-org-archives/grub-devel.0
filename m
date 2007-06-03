Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HuxlX-0002Qp-9W
	for mharc-grub-devel@gnu.org; Sun, 03 Jun 2007 17:37:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HuxlV-0002Qj-8F
	for grub-devel@gnu.org; Sun, 03 Jun 2007 17:37:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HuxlT-0002QX-Os
	for grub-devel@gnu.org; Sun, 03 Jun 2007 17:37:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HuxlT-0002QU-MD
	for grub-devel@gnu.org; Sun, 03 Jun 2007 17:37:31 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HuxlT-000227-7h
	for grub-devel@gnu.org; Sun, 03 Jun 2007 17:37:31 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1HuxlP-0003Up-AV; Sun, 03 Jun 2007 23:37:28 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1HuxlO-0002l2-10; Sun, 03 Jun 2007 23:37:26 +0200
Date: Sun, 3 Jun 2007 23:37:25 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070603213725.GA10192@aragorn>
References: <87bqfyhtp7.fsf@gismo.pca.it>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87bqfyhtp7.fsf@gismo.pca.it>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: 427289@bugs.debian.org, Luca Capello <luca@pca.it>,
	427289-forwarded@bugs.debian.org
Subject: more LVM stuff (Re: Bug#427289: grub-probe: error: unknown device
	when / is an encrypted LVM)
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
X-List-Received-Date: Sun, 03 Jun 2007 21:37:33 -0000

merge 425666 427289
thanks

Hi GRUB developers.

Here's another report with issues about LVM.  I notice the device name is
different than previous ones (note: device.map only has /dev/sda).

Luca: if you reply to grub-devel, please consider subscribing first (or your
mail may be rejected).

On Sun, Jun 03, 2007 at 12:34:12AM +0200, Luca Capello wrote:
> gismo:~# grub-probe -v /
> grub-probe: info: the size of hd0 is 195371568
> grub-probe: info: opening the device `/dev/sda'
> grub-probe: info: the size of hd0 is 195371568
> grub-probe: info: opening the device `/dev/sda'
> grub-probe: info: the size of hd0 is 195371568
> grub-probe: info: opening the device `/dev/sda1'
> grub-probe: info: opening the device `/dev/sda1'
> grub-probe: info: the size of hd0 is 195371568
> grub-probe: info: opening the device `/dev/sda2'
> grub-probe: info: the size of hd0 is 195371568
> grub-probe: info: the size of hd0 is 195371568
> grub-probe: info: the size of hd0 is 195371568
> grub-probe: info: opening the device `/dev/sda1'
> grub-probe: info: opening the device `/dev/sda1'
> grub-probe: info: opening the device `/dev/sda1'
> grub-probe: info: the size of hd0 is 195371568
> grub-probe: info: opening the device `/dev/sda2'
> grub-probe: info: changing current directory to /dev/mapper
> grub-probe: info: opening vggismo-lvroot
> grub-probe: error: unknown device
> gismo:~# 
> =====
> 
> I'm here ready to test any patch, if needed :-)
> 
> Thx, bye,
> Gismo / Luca
> 
> -- Package-specific info:
> 
> *********************** BEGIN /proc/mounts
> rootfs / rootfs rw 0 0
> none /sys sysfs rw,nosuid,nodev,noexec 0 0
> none /proc proc rw,nosuid,nodev,noexec 0 0
> udev /dev tmpfs rw 0 0
> /dev/mapper/vggismo-lvroot / ext3 rw,data=ordered 0 0
> /dev/mapper/vggismo-lvroot /dev/.static/dev ext3 rw,data=ordered 0 0
> tmpfs /lib/init/rw tmpfs rw,nosuid 0 0
> varrun /var/run tmpfs rw,nosuid 0 0
> usbfs /proc/bus/usb usbfs rw,nosuid,nodev,noexec 0 0
> tmpfs /dev/shm tmpfs rw,nosuid,nodev 0 0
> devpts /dev/pts devpts rw,nosuid,noexec 0 0
> /dev/sda1 /boot ext3 rw,data=ordered 0 0
> /dev/mapper/vggismo-lvhome /home ext3 rw,data=ordered 0 0
> /dev/mapper/vggismo-lvchroot /mnt/chroot ext3 rw,data=ordered 0 0
> /dev/mapper/vggismo-lvlab /mnt/lab ext3 rw,data=ordered 0 0
> /dev/mapper/vggismo-lvmovies /mnt/movies ext3 rw,data=ordered 0 0
> /dev/mapper/vggismo-lvmusic /mnt/music ext3 rw,data=ordered 0 0
> /dev/mapper/vggismo-lvpictures /mnt/pictures ext3 rw,data=ordered 0 0
> *********************** END /proc/mounts

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


