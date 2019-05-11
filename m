Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hPXuj-0002i6-LW
	for mharc-grub-devel@gnu.org; Sat, 11 May 2019 15:44:09 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51494)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1hPXuh-0002hy-3E
	for grub-devel@gnu.org; Sat, 11 May 2019 15:44:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1hPXuf-0000mh-Qa
	for grub-devel@gnu.org; Sat, 11 May 2019 15:44:07 -0400
Received: from mout.gmx.net ([212.227.17.22]:48765)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <scdbackup@gmx.net>) id 1hPXuf-0000lo-Ff
	for grub-devel@gnu.org; Sat, 11 May 2019 15:44:05 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
	s=badeba3b8450; t=1557603843;
	bh=P10Kgg0n+TkUwcgufPmUgw0NDFwRa6kYd+GNILWiAn8=;
	h=X-UI-Sender-Class:Date:From:To:Subject:References:In-Reply-To;
	b=VORqG7NEqkJspoHUVpw0h+21gEXSUItKk+4khtu4THFIqeASJ1/+a7/0nU31AlsPs
	SYl03LtPCOmjQad7cZaRGuEFvGRLA+wR4Xc5+FM5IiV/O9LamanAvteozWEyeu4FBK
	hSD+L3TiFvHcZnoik3YqLuN7G9kFLS+1YJGEf3Uw=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from scdbackup.webframe.org ([79.222.46.132]) by mail.gmx.com
	(mrgmx103 [212.227.17.168]) with ESMTPSA (Nemesis) id
	0MLNeQ-1hOzgG3p5O-000cya for <grub-devel@gnu.org>;
	Sat, 11 May 2019 21:44:02 +0200
Date: Sat, 11 May 2019 21:42:26 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Content-Type: text/plain; charset="utf-8"
References: <ba42d1e3-4e98-93a4-69b8-e51951f92c2b@gmx.de>
In-Reply-To: <ba42d1e3-4e98-93a4-69b8-e51951f92c2b@gmx.de>
Message-Id: <16655678563486501500@scdbackup.webframe.org>
X-Provags-ID: V03:K1:XTiN5ODc9lEAqnI+VANS6lMzDa5nwoG61qJvKqLxkJD70Y2jUtL
	Snpf+vG8Nkot558qkXDNn7b4MzSRabUoi+1HrPJ/iUW+T7Vyo3BSbTlFZqSzGZqzth3kcUJ
	UX9/eyrIF9ZJtEX2s7rrJxejht8DBn3ClLqcMlqhkgJ6rF5+XpYUW9+GpfvMllnogEqY5xg
	tmu8xmeTCzEkx053JBaIw==
X-UI-Out-Filterresults: notjunk:1;V03:K0:HaUW21X88bU=:eSXvLEJlvsaj8eZSmX/ofZ
	sxizNvpmrhgC7fMIlSv8VZ3kfOjqvXsERSerKHMyNj/nrAe5QjMtgURcEdwvQMlZlekd+BQW/
	PB6004/uN3SrDTPof8ZrDs48ql8u6l4dBrP5eV3lZJ3IvNwfK5zi9kmi70fRpP6xl2BfbPuDz
	Dwpi6KTJBj79oi4af3TfAhDNLjT4tEeLwBuobKOMlQ5pLiRcYtJwmyR4tJSrGA3SlGyfxJZ0D
	xVTJG0qMDYGLswKoSkcVHrk41++s/7OKhw0T5tP+L9kcMp/OmmSs1cI/zgjlc+OAktEcNMWXL
	hGQUxMDouSYLlDpNNIcWDToaHXWVlifUAgf3vwNzk1dkaVoE9nVwjHNyQyl76KEwfLhksjs0P
	/0eqOZ5RZKF8gHTtPaY6iJvpdlzaeajYsQM7wXxKR21oQEH0JyDKvpDLXxT2ict/Br7mGTO3w
	/x08T3lZfMyUUwGW7NKs2IlAxJIS2BQtlokDyeo4vP1KO+GpHEOSsfTkOqFCRf80UdoU9L511
	jN/Ff07g5FgrOcGfMv9+AHZjrVRkUurpO0thKwX8s61b2eOnPivlS7qZNzc5o7CJRw1wj0P9w
	/TnZAGBBoxeGhnPwvHRuJfAXlr38lMe3aHyzVsA60zpGAuheU5u30I3CywGIGAtuBZ56+VfnA
	dYXI/8L6vUhzduY4wv8Cz4VJ60FfXvp/DWBkIQv7vuVg+pXXHRy0wlv0yj7ptJU5uooGfA0JS
	qG7xYOxhTq2JSJj4Zu7xMtOjvE7IFwh9oB7Io2MrPZ+/Zlr80yuKOI67Nt9ewHlfiwpqDrdyJ
	IJUc1eWLpizOF6uyYRV5eMn84laHN7ibLMHtgZ0U+VXuJy5UOUCvvZf+VdCvHB14ChGg9he8x
	fnhqh6cQQ67ngeRMZ5PuM+6Sx2K7yUYGwVIzXJceeONYD5Da5GBsWed6+0Q0KwXIGuqMyiZ09
	oP5sO3MB8CA==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.17.22
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 11 May 2019 19:44:08 -0000

Hi,

> On the other hand, in the Windows world this rarely causes any confusion
> since no Windows version I've encountered so far contains native tools
> to write an ISO (or any other image file) to a USB stick as Unix' "dd"
> command would.

A Wallace Line for ISO-zooa. This explains a lot.


> that "just dd it to a USB key" feature of isohybrid is
> mainly useful to people who already have some kind of Unix running.

Rufus has a "DD" mode, meanwhile with auto-detection of worthy ISOs:
  https://github.com/pbatard/rufus/issues/1148


> [Disk Management GUI refusal ...]
> That may be another reason that dd-able ISOhybrid files are mostly
> used for Linux installs (since Linux does not have that restriction) and
> not used for Windows install media.

Actually in GNU/Linux and similar systems it is darn dangerous to dd
an ISO onto a USB stick. You normally need privileges which suffice to
overwrite your system disk.

I wonder whether it was Vladimir Serbinenko or H. Peter Anvin who
first had the idea to let MBR x86 boot code hop onto the El Torito
no-emulation boot image. I guess the term "isohybrid" is by hpa.


> On the other hand, all 64-bit EFI firmware versions I encountered so far
> (to be honest, I believe all of them were "designed to run Windows"), do
> EFI boot from the *first* MBR-style partition of an *external* drive
> (e.g. USB), if the partition type is either 0x0B or 0x0C, the partition
> is marked bootable, and it contains a FAT32 filesystem with an
> /EFI/BOOT/BOOTX64.EFI file on it.

This is quite what the rumors say, if i replace their riddling details
by yours.
It also matches what Florian reports about his USB stick's partitioning.

In contrast, UEFI 2.4, 5.2.1 Legacy Master Boot Record (MBR):

  "Table 14. Legacy MBR Partition Record
   [...]
   BootIndicator : Byte Offset 0 :
   0x80 indicates that this is the bootable legacy partition. Other
   values indicate that this is not a bootable legacy partition.
   This field shall not be used by UEFI firmware.
   [...]
   If an MBR partition has an OSType field of 0xEF (i.e., UEFI System
   Partition), then the firmware must add the UEFI System Partition GUID
   to the handle for the MBR partition using InstallProtocolInterface().
   This allows drivers and applications, including OS loaders,
   to easily search for handles that represent UEFI System Partitions."


> if it did not work, people would complain quickly.

Yeah. This is the reason why i care to learn. Big truck slipstream.
(Even if i afterwards need to get hot water and iodine ...)


> On the other hand, if I partitioned the USB stick in GPT
> mode and used an EFI System Partition as primary partition, Windows
> would not assign a drive letter to it when I attach it, and older OSes
> would not be able to read the stick at all.

I am a big fan of MBR partition table with partition of type 0xEF.
Therefore i provide a script-in-the-middle for grub-mkrescue to be
submitted as option --xorriso=
  https://dev.lovelyhq.com/libburnia/libisoburn/raw/master/frontend/grub-mkrescue-sed.sh
It can let grub-mkrescue produce a partition layout like:

  Device                     Boot Start   End Sectors  Size Id Type
  grub-mkrescue-offst16.iso1 *       64 24171   24108 11.8M 83 Linux
  grub-mkrescue-offst16.iso2      24172 29931    5760  2.8M ef EFI (FAT

(Made with xorriso options -partition_offset 16 -iso_mbr_part_type 0x83)
Partition 1 is mountable as ISO 9660. The whole device too. The latter
claims the full image size including EFI partition as its filesystem size.

------------------------------------------------------------------------

Many thanks for sharing this info. It will help me a lot when next time
i see optimistic proposals about how to make ISOs bootable from USB stick.

If anybody knows a public document where the tolerant firmware habit is
adopted by some standards entity (or market power), then i would be glad
to learn.


Have a nice day :)

Thomas


