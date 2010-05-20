Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OF8Tf-0004CM-3l
	for mharc-grub-devel@gnu.org; Thu, 20 May 2010 12:20:07 -0400
Received: from [140.186.70.92] (port=35051 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OF8TY-0004CB-GQ
	for grub-devel@gnu.org; Thu, 20 May 2010 12:20:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OF8TS-0004ot-NT
	for grub-devel@gnu.org; Thu, 20 May 2010 12:20:00 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:53370)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OF8TS-0004oe-It
	for grub-devel@gnu.org; Thu, 20 May 2010 12:19:54 -0400
Received: by ewy8 with SMTP id 8so2461628ewy.8
	for <grub-devel@gnu.org>; Thu, 20 May 2010 09:19:53 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.213.57.140 with SMTP id c12mr4414513ebh.3.1274372392611; Thu, 
	20 May 2010 09:19:52 -0700 (PDT)
Received: by 10.213.28.76 with HTTP; Thu, 20 May 2010 09:19:52 -0700 (PDT)
X-Originating-IP: [93.203.36.62]
In-Reply-To: <AANLkTil9nLlYpUJV2tdoXrdtREHSehxTTCQ_8Psb0wg9@mail.gmail.com>
References: <AANLkTikUe1KfFG2RPDESO4gyQksic6bpZGRL-b5SqjmJ@mail.gmail.com>
	<AANLkTin9J7QOZKkJfRBwH8M6K_s6sAQ2QNBAX61NSuEj@mail.gmail.com>
	<AANLkTilE-pmPXwkzqasVLGIkVixUF1KmF2sVmk8k4t0I@mail.gmail.com>
	<4BF42759.1010503@gmail.com>
	<AANLkTilM_rdrTmH_NP-TZYGX2vrtnc4XSQ-zse_sKffd@mail.gmail.com>
	<AANLkTik2lzjb6fSQtQxKLT74tZT29E8ED5xf3fwK6wyA@mail.gmail.com>
	<4BF43302.6080106@gmail.com>
	<AANLkTikfVzzQnIUyOKr6SqAuanrDSB_uoHV-3aWLBz8e@mail.gmail.com>
	<4BF43A0A.80801@gmail.com>
	<AANLkTil9nLlYpUJV2tdoXrdtREHSehxTTCQ_8Psb0wg9@mail.gmail.com>
Date: Thu, 20 May 2010 18:19:52 +0200
Message-ID: <AANLkTikPtVNLqYja0lO6KYvwQX_vU6RkTjbWF4CmMHnE@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Are BSD partitions not supported?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 May 2010 16:20:06 -0000

On Wed, May 19, 2010 at 9:41 PM, C. P. Ghost <cpghost@cordula.ws> wrote:
> The next test would be to create two slices on an image,
> and redo the tests on the second slice (which won't start
> at offset 0 of the disk, so we can be sure the logic is
> correct). Will do this tomorrow with the patched grub,
> and report back.

Just a quick followup. I've had success with the patch on
a bigger multislice image too. The BSD slice is located
*after* a DOS slice for good measure:

phenom# fdisk /dev/md5555
******* Working on device /dev/md5555 *******
parameters extracted from in-core disklabel are:
cylinders=63 heads=255 sectors/track=63 (16065 blks/cyl)

parameters to be used for BIOS calculations are:
cylinders=63 heads=255 sectors/track=63 (16065 blks/cyl)

Media sector size is 512
Warning: BIOS sector numbering starts with sector 1
Information from DOS bootblock is:
The data for partition 1 is:
sysid 6 (0x06),(Primary DOS, 16 bit FAT (>= 32MB))
    start 63, size 497952 (243 Meg), flag 0
        beg: cyl 0/ head 1/ sector 1;
        end: cyl 30/ head 254/ sector 63
The data for partition 2 is:
sysid 165 (0xa5),(FreeBSD/NetBSD/386BSD)
    start 498078, size 497952 (243 Meg), flag 80 (active)
        beg: cyl 31/ head 1/ sector 1;
        end: cyl 61/ head 254/ sector 63
The data for partition 3 is:
<UNUSED>
The data for partition 4 is:
<UNUSED>

phenom# bsdlabel /dev/md5555s2
# /dev/md5555s2:
8 partitions:
#        size   offset    fstype   [fsize bsize bps/cpg]
  a:   497936       16    4.2BSD        0     0     0
  c:   497952        0    unused        0     0         # "raw" part, don't edit

phenom# ls -l /dev/md5555*
crw-r-----  1 root  operator    0, 150 May 20 17:59 /dev/md5555
crw-r-----  1 root  operator    0, 153 May 20 17:57 /dev/md5555s1
crw-r-----  1 root  operator    0, 154 May 20 17:55 /dev/md5555s2
crw-r-----  1 root  operator    0, 156 May 20 17:56 /dev/md5555s2a

phenom# grub-install --root-directory=/mnt --modules=ufs2 /dev/md5555
/usr/local/sbin/grub-setup: warn: Your embedding area is unusually
small.  core.img won't fit in it..
/usr/local/sbin/grub-setup: warn: Embedding is not possible.  GRUB can
only be installed in this setup by using blocklists.  However,
blocklists are UNRELIABLE and their use is discouraged..
/usr/local/sbin/grub-setup: error: if you really want blocklists, use --force.

(----> No idea what's going on here... using --force. <----)

phenom# grub-install --force --root-directory=/mnt --modules=ufs2 /dev/md5555
/usr/local/sbin/grub-setup: warn: Your embedding area is unusually
small.  core.img won't fit in it..
/usr/local/sbin/grub-setup: warn: Embedding is not possible.  GRUB can
only be installed in this setup by using blocklists.  However,
blocklists are UNRELIABLE and their use is discouraged..
Installation finished. No error reported.

Now, testing the image:

% qemu -hda bsddisk.img
grub> root (hd0,<TAB>
Possible partitions are:

  Partition hd0,msdos1: Filesystem type fat, UUID 44b3-1913
  Partition hd0,msdos2: Unknown filesystem
  Partition hd0,msdos2,bsd1: Filesystem type ufs2 - Last modification
     time 2010-05-20 15:59:46 Thursday, UUID 4bf55bb9a21a9565

grub> root (hd0,msdos1)
(hd0,msdos1): Filesystem is fat.
grub> ls /
readme
grub> cat /README
This file is on a FAT16 filesystem.

grub> root (hd0,msdos2,bsd1)
(hd0,msdos2,bsd1): Filesystem is ufs2.
grub> ls /
README boot/
grub> cat /README
This file is on a UFS2 filesystem.

grub> halt

So I guess, this second patch solves the problem adequately.
All that remains is the question why --force is needed in grub-install.

Here's the new image, just in case you want to try it. I'll remove
it from that server in a couple of weeks.

http://www.cordula.ws/tempdir/bsddisk_4.7z

Again, thanks for the help. I hope you'll commit that patch soon. ;-)

-cpghost.

-- 
Cordula's Web. http://www.cordula.ws/

