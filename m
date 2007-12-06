Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J0Gza-0001Bb-PD
	for mharc-grub-devel@gnu.org; Thu, 06 Dec 2007 08:42:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J0GzX-00016E-ON
	for grub-devel@gnu.org; Thu, 06 Dec 2007 08:42:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J0GzT-00010x-AD
	for grub-devel@gnu.org; Thu, 06 Dec 2007 08:42:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J0GzT-00010g-0e
	for grub-devel@gnu.org; Thu, 06 Dec 2007 08:42:11 -0500
Received: from rv-out-0910.google.com ([209.85.198.186])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1J0GzS-00012T-JO
	for grub-devel@gnu.org; Thu, 06 Dec 2007 08:42:10 -0500
Received: by rv-out-0910.google.com with SMTP id c27so399409rvf
	for <grub-devel@gnu.org>; Thu, 06 Dec 2007 05:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=CZXXFziBoNTiA+djZgt25ruOfqiOSgPSNCe9g5cKjmc=;
	b=axxtAkA0cI3fk7n5Bujpb48uSV3PvLTApUGcKCHrQeIMT+5k6n53NdRbmamdZE0GCGvZCoVngylda4+aMT4oN1d5nFh6n7C6kfFCsMbCQr2vkU0G+FEdmHoyJ0H1gRvB1rCp1Pk9W5Q9JCCJkKOoRWGdWuFmDl4lL+8HU8n4j24=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=YRYVZ3Qs6tZevPkRPJeT1woReNx6wktCIbhUuXJK89MTL6pGwvCbmK2W+FSe2Buq0N5TNRZiPcj3TU0yHzkiZbKvrw1zricMpcfzK1+RbA6B/Ez0JvPqVr3oOJM/ga7eVU5oL4hemRG3Oh6P8JP3H0B9NsEuKVtlKk9p+fU4RvQ=
Received: by 10.141.20.7 with SMTP id x7mr1962085rvi.1196948526843;
	Thu, 06 Dec 2007 05:42:06 -0800 (PST)
Received: by 10.35.123.19 with HTTP; Thu, 6 Dec 2007 05:42:06 -0800 (PST)
Message-ID: <ca0f59980712060542h7b7c67bfi963ddc99953c91e9@mail.gmail.com>
Date: Thu, 6 Dec 2007 21:42:06 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Convert various startup files to linux kernel format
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
X-List-Received-Date: Thu, 06 Dec 2007 13:42:16 -0000

Hi,

I've just written a new tool loadbin for the GRUB Utilities project.
It's used to convert various startup files to linux kernel format, so
that they can be loaded in many boot loaders, such as GRUB Legacy,
GRUB2, GRUB4DOS, syslinux/isolinux/pxelinux, lilo, etc.

For each type of startup file, there is a corresponding header, for
example, ldgrub2.bin is the header for grub2.

There are three ways to use the header:

1, Use the header directly as kernel, and the startup file as initrd:

    kernel ldgrub2.bin
    initrd core.img

2, Combine the header and startup file, to create a single boot file.
To do this, you need the tool mkimage from loadbin:

    mkimage ldgrub2.bin core.img grub2.bin

then you can start grub2 by loading grub2.bin

    kernel grub2.bin

3, First create the boot file just as step 2, then you can load it
using the GRLDR boot sector.

To install boot code to MBR:

    grubinst -b=grub2.bin DEVICE

you also need to copy grub2.bin to the root directory of any
FAT/NTFS/EXT2 partition.

To load it using the NT boot manager, first create a boot file using grubinst:

    grubinst -o -b=grub2.bin grub2.mbr

Then add the following line to the bottom of BOOT.INI:
    C:\grub2.mbr=grub2.bin

Because some boot loader doesn't pass the boot drive in %DL to the
linux kernel, so we need to set it inside the header. You can use
mkimage to confiure this parameter, for example:

    mkimage -x 0x80 ldgrub2.bin core.img grub2.bin

For some system, like GRUB2, you can also set the partition number, for example:

    mkimage -x 0x80,0 ldgrub2.bin core.img grub2.bin

After GRUB2 takes over, it will use (hd0,1) as root device to load
menu file and extra modules.

If you are booting from CDROM, you can use 0xe0 as the device number:

    mkimage -x 0xe0 ldgrub.bin stage2 grub.bin

Then, after GRUB takes over, it can access the files in CDROM using device (cd).

Currently, loadbin support the following startup files:

1, GRUB2
The header is ldgrub2.bin, the correspoding startup file is core.img.

2, GRUB Legcy
The header is ldgrub.bin, the correspoding startup file is stage2.

3, NTLDR and GRUB4DOS
The header is ldntldr.bin, the correspoding startup file is ntldr and grldr.

Support for other startup file, such as io.sys (MSDOS) and kernel.sys
(FreeDOS), might be added later.

You can download the source code and win32 binaries at:

http://download.gna.org/grubutil/

Linux user need to compile using the source code:
	make

-- 
Bean


