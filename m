Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GtN2K-0006Vx-Qh
	for mharc-grub-devel@gnu.org; Sun, 10 Dec 2006 06:40:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GtN2J-0006Vm-QM
	for grub-devel@gnu.org; Sun, 10 Dec 2006 06:40:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GtN2I-0006VC-Cx
	for grub-devel@gnu.org; Sun, 10 Dec 2006 06:40:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GtN2I-0006V9-5b
	for grub-devel@gnu.org; Sun, 10 Dec 2006 06:40:02 -0500
Received: from [64.233.182.186] (helo=nf-out-0910.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GtN2H-0005WU-JN
	for grub-devel@gnu.org; Sun, 10 Dec 2006 06:40:01 -0500
Received: by nf-out-0910.google.com with SMTP id d4so1730066nfe
	for <grub-devel@gnu.org>; Sun, 10 Dec 2006 03:40:00 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=pVqjxOubESO2bYY30Rrjmp3UtUEsBHoi2VQSnhf6NO7MbSoErohLziXfO86OsEYfDBLPKDs6PZ3zn9rL7V0jBWcnju25d0lkA7UlmL1bd0hyXi2OwJxeFwe1wW4znTex4C4tPmvongN/i3GnA04BTgWHnyux5V3aPS3M0aOIyiw=
Received: by 10.78.81.20 with SMTP id e20mr2474456hub.1165750799672;
	Sun, 10 Dec 2006 03:39:59 -0800 (PST)
Received: by 10.78.162.20 with HTTP; Sun, 10 Dec 2006 03:39:59 -0800 (PST)
Message-ID: <7daacbbe0612100339p21aa8341s3b6e25566382c872@mail.gmail.com>
Date: Sun, 10 Dec 2006 12:39:59 +0100
From: "Dominique Goncalves" <dominique.goncalves@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Subject: CD not found in grub2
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
X-List-Received-Date: Sun, 10 Dec 2006 11:40:04 -0000

HI,

I'd like to test the grub2.
My goal is to put grub2 on a livecd and be able to choose between boot
FreeBSD or memtest.

So far, I've made a floppy image but qemu (qemu -bood a -fda
/tmp/floppy.img  -cdrom livecd.iso) don't find a cd device.
I also tried to boot this floppy image on my computer without success.
(chainload (<tab> only shows fd0 or hd0)

Step used to create floppy image on FreeBSD:

dd if=/dev/zero of=/tmp/floppy.img count=1440 bs=1024 skip=1440

/tmp/install/bin/grub-mkimage -v -o /tmp/core.img _chain fat iso9660

newfs_msdos -f 1440 /tmp/floppy.img
sudo mdconfig -a -t vnode -f /tmp/floppy.img
sudo mount_msdosfs /dev/md0 /mnt
cd /mnt
sudo mkdir -p /mnt/boot/grub
sudo cp /tmp/core.img boot/grub
sudo cp /tmp/install/lib/grub/i386-pc/boot.img boot/grub
sudo cp /tmp/install/lib/grub/i386-pc/*.mod boot/grub
sudo cp ~/tmp/grub2/grub.cfg boot/grub
echo '(fd0)' /tmp/floppy.img > /tmp/tmp_device.map
sudo /tmp/install/sbin/grub-setup -d /mnt/boot/grub -v -r '(fd0)' -m
/tmp/tmp_device.map '(fd0)'
rm /tmp/tmp_device.map
cd
sudo umount /mnt/
sudo mdconfig -d -u 0

By the way, on the wiki there is only an example for creating a floppy image.
What do I need to create a CD-rom image?

Any help is appreciated, thanks.

Regards.

-- 
There's this old saying: "Give a man a fish, feed him for a day. Teach
a man to fish, feed him for life."


