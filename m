Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OvuZS-0000HC-TV
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2010 12:10:55 -0400
Received: from [140.186.70.92] (port=45246 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OvuZQ-0000Fc-36
	for grub-devel@gnu.org; Wed, 15 Sep 2010 12:10:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1OvuZL-00056Y-Mn
	for grub-devel@gnu.org; Wed, 15 Sep 2010 12:10:51 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:57625)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1OvuZL-00054l-FX
	for grub-devel@gnu.org; Wed, 15 Sep 2010 12:10:47 -0400
Received: by bwz10 with SMTP id 10so922706bwz.0
	for <grub-devel@gnu.org>; Wed, 15 Sep 2010 09:10:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=cwxiUwMUJeXJJ7lPpELgfXcLRC398twfr0i4q5S7rPg=;
	b=TpZp+XsERrjnIoGRMQCeRfOIP7v1QQus+yS6uYFa2TRdogZh+vhJiSAXKKCpHaEWXb
	5K5KcorZCUNhQgIgWN8XuswpCg9mvBQLZMXoZH5jaDwOooOmLYPfks7+k4nO5NkacU1V
	SHFxs4F4TVLXOY9Ob62d5Tkhm84ail4JVZx5c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=h4hOhVQ4Ayt/xlReWqKGnRx2qXG/7jANkN0bU/fsYR3dVXlGQpTg/KX9uylBigJLIy
	75/AHCcuNL6dwiSWtbhX6MLpkvNNzzI7uh4VDoqwszWFZcGrlVkIxnYTFHtER/B++mVx
	OI1o3eCOfMPj6ofNwhemZo05yD9yeKSyAj/Bk=
MIME-Version: 1.0
Received: by 10.223.108.19 with SMTP id d19mr802251fap.11.1284567045871; Wed,
	15 Sep 2010 09:10:45 -0700 (PDT)
Received: by 10.220.64.201 with HTTP; Wed, 15 Sep 2010 09:10:45 -0700 (PDT)
In-Reply-To: <E1OvsYo-00015O-00.idv1985-mail-ru@f271.mail.ru>
References: <876635.91655.qm@web24108.mail.ird.yahoo.com>
	<E1OvsYo-00015O-00.idv1985-mail-ru@f271.mail.ru>
Date: Thu, 16 Sep 2010 01:40:45 +0930
Message-ID: <AANLkTimkA070i=7Q-Vyz2H5uuK-WCbby5pcHgSqZ+b_q@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: 3. Re: LiveCD bootloader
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
X-List-Received-Date: Wed, 15 Sep 2010 16:10:53 -0000

Hi,

2010/9/15 Dmitry Ilyin <idv1985@mail.ru>:
> I guess it is possible to chainload to real cdrom in your drive same way we chainload to windows partition, you can also use script (grub or lua) to determine that your drive is not empty and show chainload menu entry.
>
> Or if you cannot chainload perhaps you could boot this (maybe with memdisk from syslinux)
> http://btmgr.sourceforge.net/about.html

The problem with "chainloading" a CD-ROM (more correct would be
"emulating El Torito for a CD-ROM") is that often the BIOS only
provides a device number (and support via. "int 0x13") for the CD-ROM
when the BIOS itself has booted the CD-ROM. This means that to
reliably access the CD-ROM you'd need to do device detection (e.g.
scan PCI buses looking for likely controllers), provide drivers for
different types of controllers (ATA, AHCI, 3 or 4 types of USB, lots
of different SCSI, etc, and maybe the legacy proprietory interfaces
you find on ancient sound cards) and drivers for different CD-ROMs
that can be attached to those controllers. In addition to that you'd
need to hook the BIOS's "int 0x13", so that when the boot loader on
the CD-ROM tries to load sectors from CD using the BIOS it works like
it should (with all types of booting from CD - "emulated floppy",
"emulated hard disk" and "no emulation"); and to do that properly
you'd need to steal some RAM from the BIOS (to store GRUB's drivers
in); which is typically done by intercepting the BIOS functions that
are used to get the amount of free memory (e.g. "int 0x15,
eax=0xE820", plus "int 0x12" and the "segment of EBDA" value in the
BIOS data area). Of course after the OS boots there's no way to tell
it that it can use the RAM that GRUB's drivers were using so that RAM
is "lost"; and because OS's tend to make assumptions (like "there's at
least 512 KiB of usable RAM starting at 0x00000000") you'd need to
make sure the drivers are small (e.g. no more than about 64 KiB for
everything). You also wouldn't be able to assume that the boot loader
on the CD doesn't constantly switch between real mode and protected
mode, or use "unreal mode", which means you'd be limited to 16-bit
real mode code, and you couldn't switch to 32-bit code when you want
because there's no way of doing that without trashing CPU state that
the CD's boot loader could be relying on.

Basically it's not impossible, but it is a lot of work, especially if
you don't limit it to "all kinds of IDE ATAPI CD-ROMs" (and
forget/ignore SATA/AHCI, USB, SCSI, etc).


Cheers,

Brendan

