Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J9xMj-00010T-DV
	for mharc-grub-devel@gnu.org; Wed, 02 Jan 2008 01:46:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J9xMh-0000zy-GI
	for grub-devel@gnu.org; Wed, 02 Jan 2008 01:46:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J9xMc-0000z8-6b
	for grub-devel@gnu.org; Wed, 02 Jan 2008 01:46:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J9xMc-0000z5-2j
	for grub-devel@gnu.org; Wed, 02 Jan 2008 01:46:06 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J9xMb-0000It-Ph
	for grub-devel@gnu.org; Wed, 02 Jan 2008 01:46:05 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 02 Jan 2008 01:46:04 -0500
Received: from pool-71-185-139-43.phlapa.east.verizon.net
	(pool-71-185-139-43.phlapa.east.verizon.net [71.185.139.43]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 02 Jan 2008
	01:46:04 -0500
Message-ID: <20080102014604.mokv4nr54w48kcg0@webmail.spamcop.net>
Date: Wed, 02 Jan 2008 01:46:04 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20071231031229.1ilqcnpcwkc0oww8@webmail.spamcop.net>
	<1199090700.15525.17.camel@peder.flower> <1199140655.7332.15.camel@dv>
	<20071231233451.GA6782@thorin>
In-Reply-To: <20071231233451.GA6782@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
Subject: Re: Testing on PowerMac G4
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
X-List-Received-Date: Wed, 02 Jan 2008 06:46:11 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

>> My guess is kernel.elf doesn't include the necessary code.  It's about
>> 60k long.

Now I'm sure about that.  Unfortunately, grub-mkimage produces images =20
that the OpenFirmware fails to load with "CLAIM failed" (even with =20
just one short module).  Indeed, bad things started with the first =20
commit on 2007-02-21.  I'm afraid I won't be able to figure it out =20
without Hollis.

(Not to put any pressure of anyone, but GNU ChangeLog shows its age =20
here - the detailed changes are described, but the motivation behind =20
the whole patch is not, yet the details can be recovered with the =20
version control, whereas the motivation has to be guessed)

> Sounds like "DISK-LABEL: read of block0 failed" is printed by the firmware
> and not by GRUB.
>
> Also, device enumeration is the same for all devices, so the fact that it
> only appears for some of them hints at a firmware bug.

Both ide0/disk and cd refer to the CD-ROM.  The messages are not shown =20
if there is a CD in the drive.

> What happens if you set debug=3Ddisk ?

Typing from another monitor, sorry for possible typos.

grub rescue> ls
(ide0/disk) kern/disk.c:220: Opening `ide0/disk'...
disk/ieee1275/ofdisk.c:65: Opening `ide0/disk:0'.
DISK-LABEL: read of block0 failed.
kern/disk.c:299: Opening `ide0/disk' failed.
kern/disk.c:312: Closing `ide0/disk'.
(cd) kern/disk.c:220: Opening `cd'...
disk/ieee1275/ofdisk.c:65: Opening `cd:0'.
DISK-LABEL: read of block0 failed.
kern/disk.c:299: Opening `cd' failed.
kern/disk.c:312: Closing `cd'.
(zip) kern/disk.c:220: Opening `zip'...
disk/ieee1275/ofdisk.c:65: Opening `zip:0'.
kern/disk.c:299: Opening `zip' failed.
kern/disk.c:312: Closing `zip'.
(disk/ide1) kern/disk.c:220: Opening `ide1/disk'...
disk/ieee1275/ofdisk.c:65: Opening `ide1/disk:0'.
disk/ieee1275/ofdisk.c:74: Opened `ide1/disk:0' as handle 0xff9d1c00.
kern/disk.c:299: Opening `ide1/disk' failed.
kern/disk.c:312: Closing `ide1/disk'.
(hd) kern/disk.c:220: Opening `hd'...
disk/ieee1275/ofdisk.c:65: Opening `hd:0'.
disk/ieee1275/ofdisk.c:74: Opened `hd:0' as handle 0xff9d1c00.
kern/disk.c:299: Opening `hd' failed.
kern/disk.c:312: Closing `hd'.
(ultra0) kern/disk.c:220: Opening `ultra0'...
disk/ieee1275/ofdisk.c:65: Opening `ultra0:0'.
disk/ieee1275/ofdisk.c:74: Opened `ultra0:0' as handle 0xff9d1c00.
kern/disk.c:299: Opening `ultra0' failed.
kern/disk.c:312: Closing `ultra0'.

error: unknown device
grub rescue>

--=20
Regards,
Pavel Roskin


