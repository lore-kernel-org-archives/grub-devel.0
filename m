Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7NK2-0004zJ-Or
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 03:38:38 -0400
Received: from [140.186.70.92] (port=38360 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7NJy-0004yE-Nd
	for grub-devel@gnu.org; Wed, 06 Apr 2011 03:38:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q7NJv-0001Mk-TJ
	for grub-devel@gnu.org; Wed, 06 Apr 2011 03:38:33 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:46585)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q7NJv-0001Mf-PS
	for grub-devel@gnu.org; Wed, 06 Apr 2011 03:38:31 -0400
Received: by iyf13 with SMTP id 13so1583667iyf.0
	for <grub-devel@gnu.org>; Wed, 06 Apr 2011 00:38:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to:cc
	:content-type; bh=cQQgnCTB2AS/9WpM5KT63bYy1nRfnenYpHfz0oaN6qE=;
	b=BrlXZNIoAx5RDco7eQxyhux2OH4ukyS0cIbDbGFsWKF7MKDL4x5KW54zDOJ6LBlb1t
	GpIzpecfJZb/H84fRBMEOn3WcasuXS4HIve8pFXxca9ZH4dOeIMdGdbMk5ZkE6UIU8oB
	aFhdIpHji0cWvQBmaVejqoAlQI8+a+lp8Na/k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:cc:content-type;
	b=VXjQcF/n+tCCLUT6z8o1quUgdFsNFpcrJi/78OGTboEmH4D5a38x6iepeIyj1djFcP
	imsWMaIuzAtNcnXGooJ2RO8NNhWitl7tQMLF0bSzxX6JIhwXeewbdS3khI3Q3lakiU3b
	Ij/mgdl93tPnNXzghs7CwFslc4C4+z4jlFYz8=
MIME-Version: 1.0
Received: by 10.42.141.196 with SMTP id p4mr1064012icu.180.1302075511186; Wed,
	06 Apr 2011 00:38:31 -0700 (PDT)
Received: by 10.231.141.209 with HTTP; Wed, 6 Apr 2011 00:38:31 -0700 (PDT)
Date: Wed, 6 Apr 2011 13:08:31 +0530
Message-ID: <BANLkTiko0UDYzzxk0Og7Nja1CNgJ9iRQkg@mail.gmail.com>
From: Naresh Bhat <nareshgbhat@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
Cc: nareshgbhat@gmail.com
Subject: With grub.cfg Linux Kernel boot hangs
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
X-List-Received-Date: Wed, 06 Apr 2011 07:38:37 -0000

Hi All,

I am able to boot my machine with linux kernel 2.6.32.28 from EFI
shell after following the instructions
http://grub.enbug.org/TestingOnMacbook

Plug-in the USB stick on EFI firmware/Shell supported x86 32bit target
board. Edit the BIOS and change the boot priority to EFI shell. After
target is booted on EFI shell execute the below commands

Shell> fs1:
fs1:\> cd efi
fs1:\efi> cd grub
fs1:\efi\grub> grub.efi


grub> set debug=video
grub> insmod efi_gop
grub> boot

But when I created a grub.cfg file and try to boot, my machine will show

"video/efi_gop:357: GOP: Sucess"

and hangs......


Any idea what is wrong with grub.cfg file or with my USB disk partitions ?

My grub.cfg file contents are as below

============================================
set debug=video
insmod efi_gop

menuentry "Linux Kernel-2.6.32.28 (Single Image)" {
	linux (hd2,gpt2)/bzImage
}

menuentry "Linux-2.6.32.28 Kernel with custom ramdisk image" {
	linux (hd2,gpt2)/bzImage
	initrd (hd2,gpt2)/ramdisk.img
}
===============================================================================

My USB disk partitions are as below
================================================================================
Lenovo-Y310 nareshbhat # parted /dev/sdb
GNU Parted 2.3
Using /dev/sdb
Welcome to GNU Parted! Type 'help' to view a list of commands.
(parted) p
Model: Kingston DataTraveler G2 (scsi)
Disk /dev/sdb: 2000MB
Sector size (logical/physical): 512B/512B
Partition Table: gpt

Number  Start   End     Size   File system     Name  Flags
 1      1049kB  744MB   743MB  fat32
 2      744MB   1585MB  841MB  ext2
 3      1585MB  1999MB  413MB  linux-swap(v1)

(parted)
==================================================================================

Thanks in Advance!!

-Naresh Bhat

