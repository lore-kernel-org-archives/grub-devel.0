Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mhml6-0000qu-NE
	for mharc-grub-devel@gnu.org; Sun, 30 Aug 2009 11:56:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mhml4-0000pz-IZ
	for grub-devel@gnu.org; Sun, 30 Aug 2009 11:55:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mhml4-0000pW-0G
	for grub-devel@gnu.org; Sun, 30 Aug 2009 11:55:58 -0400
Received: from [199.232.76.173] (port=50286 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mhml3-0000pS-JA
	for grub-devel@gnu.org; Sun, 30 Aug 2009 11:55:57 -0400
Received: from hall.aurel32.net ([88.191.82.174]:52118)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <aurelien@aurel32.net>)
	id 1Mhml2-0007Pk-8y
	for grub-devel@gnu.org; Sun, 30 Aug 2009 11:55:57 -0400
Received: from aurel32 by hall.aurel32.net with local (Exim 4.69)
	(envelope-from <aurelien@aurel32.net>) id 1Mhmkx-00039F-2j
	for grub-devel@gnu.org; Sun, 30 Aug 2009 17:55:51 +0200
Resent-From: Aurelien Jarno <aurelien@aurel32.net>
Resent-Date: Sun, 30 Aug 2009 17:55:51 +0200
Resent-Message-ID: <20090830155551.GC11236@hall.aurel32.net>
Resent-To: grub-devel@gnu.org
Date: Sun, 30 Aug 2009 17:51:13 +0200
From: Aurelien Jarno <aurelien@aurel32.net>
To: grub-devel@gnu.org
Message-ID: <20090830155113.GA11236@hall.aurel32.net>
References: <Pine.LNX.4.62.0908301619030.7550@sci.felk.cvut.cz>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-15
Content-Disposition: inline
In-Reply-To: <Pine.LNX.4.62.0908301619030.7550@sci.felk.cvut.cz>
X-Mailer: Mutt 1.5.18 (2008-05-17)
User-Agent: Mutt/1.5.18 (2008-05-17)
Resent-Sender: Aurelien Jarno <aurelien@aurel32.net>
Resent-Date: Sun, 30 Aug 2009 17:55:51 +0200
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Fwd: Bug#544305: load of some acpi.ko leads to panic on GNU/kFreeBSD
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
X-List-Received-Date: Sun, 30 Aug 2009 15:55:58 -0000

Hi all,

I am forwarding this mail from Petr Salinger about a problem with GRUB 2
loading acpi.ko (and probably other modules). 

In short due to recent changes in the toolchain (not yet identified), 
the modules are not page aligned anymore, and contains a .comment 
section. This does not causes any problem when using the original 
FreeBSD loader, but this causes a kernel panic when used with GRUB 2.

This is reported in Debian as bug#544305 [1].

Don't hesitate to ask if you want more details or tests.

Thanks,
Aurelien

[1] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=544305


On Sun, Aug 30, 2009 at 04:40:33PM +0200, Petr Salinger wrote:
> Package: grub2
> User: debian-bsd@lists.debian.org
> Usertags: kfreebsd
> X-Debbugs-CC: debian-bsd@lists.debian.org, grub-devel@gnu.org
>
>
> Hello,
>
> we have some problems with grub2 and loading acpi.ko for FreeBSD kernel.
> With some acpi.ko the kernel panics. The same kernel without acpi.ko
> boots fine. See also thread started by
> http://lists.debian.org/debian-bsd/2009/08/msg00147.html
>
> It is still unclear what the real reason is,
> so far only acpi enable boots are affected.
> It looks like the problem lies in interaction
> between gnu linker and grub bootloader and FreeBSD kernel.
>
> Maybe only GRUB 2 based installation are affected,
> the kfreebsd-loader loads acpi.ko from 7.2-5 fine.
>
> There are 3 different version of acpi.ko,
> compiled by different binutils and/or different linking parameters.
>
> a) acpi_725_fail.ko
> b) acpi_b20090805_fail.ko
> c) acpi_b20090723_works.ko
>
> The only difference between b) and c) is .comment section.
> After "objcopy --remove-section=.comment" it loads also fine.
>
> The interesting might be parts of "readelf -l -S",
> the differences are:
>
> Program Headers:
> a)
>   Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
>   LOAD           0x000000 0x00000000 0x00000000 0x54248 0x54248 R E 0x1000
>   LOAD           0x054248 0x00055248 0x00055248 0x02414 0x03c84 RW  0x1000
>   DYNAMIC        0x054248 0x00055248 0x00055248 0x00078 0x00078 RW  0x4
>   GNU_STACK      0x000000 0x00000000 0x00000000 0x00000 0x00000 RWE 0x4
>
> b), c)
>   Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
>   LOAD           0x000000 0x00000000 0x00000000 0x54008 0x54008 R E 0x1000
>   LOAD           0x055000 0x00055000 0x00055000 0x0241c 0x03c8c RW  0x1000
>   DYNAMIC        0x055000 0x00055000 0x00055000 0x00078 0x00078 RW  0x4
>   GNU_STACK      0x000000 0x00000000 0x00000000 0x00000 0x00000 RWE 0x4
>
> Length and attributes of .comment section
>
> a) [15] .comment          PROGBITS        00000000 05665c 000cd8 01  MS  0   0  1
> b) [15] .comment          PROGBITS        00000000 05741c 000cd8 01  MS  0   0  1
> c) [15] .comment          PROGBITS        00000000 05741c 001cef 00      0   0  1
>
> I will try to attach all acpi.ko to the debian BTS later.
>
> Petr
>
>
>
> -- 
> To UNSUBSCRIBE, email to debian-bsd-REQUEST@lists.debian.org
> with a subject of "unsubscribe". Trouble? Contact listmaster@lists.debian.org
>
>

-- 
Aurelien Jarno	                        GPG: 1024D/F1BCDB73
aurelien@aurel32.net                 http://www.aurel32.net


