Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JAL8v-0001a5-6y
	for mharc-grub-devel@gnu.org; Thu, 03 Jan 2008 03:09:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JAL8s-0001Zm-Jq
	for grub-devel@gnu.org; Thu, 03 Jan 2008 03:09:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JAL8q-0001YN-T5
	for grub-devel@gnu.org; Thu, 03 Jan 2008 03:09:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JAL8q-0001YE-QY
	for grub-devel@gnu.org; Thu, 03 Jan 2008 03:09:28 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JAL8q-0001UD-EA
	for grub-devel@gnu.org; Thu, 03 Jan 2008 03:09:28 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 03 Jan 2008 03:09:18 -0500
Received: from pool-71-185-143-225.phlapa.east.verizon.net
	(pool-71-185-143-225.phlapa.east.verizon.net [71.185.143.225]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 03 Jan 2008
	03:09:17 -0500
Message-ID: <20080103030917.jl75lsuhkc8gk4w8@webmail.spamcop.net>
Date: Thu, 03 Jan 2008 03:09:17 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20071231031229.1ilqcnpcwkc0oww8@webmail.spamcop.net>
	<1199090700.15525.17.camel@peder.flower> <1199140655.7332.15.camel@dv>
	<20071231233451.GA6782@thorin>
	<20080102014604.mokv4nr54w48kcg0@webmail.spamcop.net>
	<20080102103218.GB4295@thorin>
In-Reply-To: <20080102103218.GB4295@thorin>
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
X-List-Received-Date: Thu, 03 Jan 2008 08:09:30 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> just take the grub-mkimage.c part of it and try to revert it on CVS HEAD,
> that would confirm it's a grub-mkimage problem.  Then apply the hunks
> selectively untill you find the exact change that broke it.  And finally
> it's just a matter of "looking hard" at that hunk untill it's coerced to
> reveal the problem :-)

OK, here's what I have so far.  The patch tries to make the memory =20
layout more compact.  Two changes are make to the layout.  kernel.elf =20
is loaded at 64k instead of 2M and the modules are loaded at the =20
lowest 4k boundary after kernel.elf rather that at 3M.

Moving the kernel.elf load address is fine.  Moving the modules is not.

The module base address is calculated separately in kernel.elf and in =20
grub-mkimage.  kernel.elf uses the "_end" symbol, whereas grub-mkimage =20
looks for the ELF segment with the highest end address.

One problem in grub-mkimage is the infamous build ID, which is present =20
in kernel.elf.  It is located in a loadable segment starting at =20
0x10000d4 (i.e. just about 256M).  That's what confuses objcopy, and =20
it must be confusing grub-mkimage as well.

I actually doubt that it's the right behavior to go through segments.  =20
The "_end" marker should be located in a specific segment.  And if the =20
search through segments is correct, then maybe grub-mkimage should =20
hardcore the module base into the output, rather than rely on =20
kernel.elf doing the same calculation and getting the same result.

All I need to to do fix the problem is to make kernel.elf and =20
grub-mkimage come to the same value of the module base address.

>> (Not to put any pressure of anyone, but GNU ChangeLog shows its age
>> here - the detailed changes are described, but the motivation behind
>> the whole patch is not, yet the details can be recovered with the
>> version control, whereas the motivation has to be guessed)
>
> Full ack.  But, you didn't mention any alternative.

Linux style description.  The first line is the synopsis.  If it =20
doesn't fit 72 characters, the patch is a candidate for splitting.  =20
Then an empty line.  Then a more detailed description of the patch, =20
including the motivation behind the changes.  The list of the affected =20
files can be generated by the version control system.

The linear ChangeLog with everybody changing it in the same place (in =20
the beginning) doesn't work well with parallel development.

>> Both ide0/disk and cd refer to the CD-ROM.  The messages are not shown
>> if there is a CD in the drive.
>>
>> >What happens if you set debug=3Ddisk ?
>>
>> Typing from another monitor, sorry for possible typos.
>>
>> disk/ieee1275/ofdisk.c:65: Opening `ide1/disk:0'.
>> disk/ieee1275/ofdisk.c:74: Opened `ide1/disk:0' as handle 0xff9d1c00.
>> kern/disk.c:299: Opening `ide1/disk' failed.
>> kern/disk.c:312: Closing `ide1/disk'.
>
> This seems to be contradictory.  If OF returned a handle, why does the
> open fail ?  Looks like GRUB doesn't like something but isn't telling you
> what.  I'd investigate that part;  at the least it can mean our error
> handling isn't good enough.

Actually, there are no "failures" with the version from 2007-02-20.  =20
But maybe it's because in the normal mode with all modules loaded, =20
unlike bare kernel.elf.

--=20
Regards,
Pavel Roskin


