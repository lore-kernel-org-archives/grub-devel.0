Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fmzAW-0007WU-Sm
	for mharc-grub-devel@gnu.org; Tue, 07 Aug 2018 06:24:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33694)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1fmzAU-0007LS-3Y
	for grub-devel@gnu.org; Tue, 07 Aug 2018 06:24:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1fmzAP-0002PM-SO
	for grub-devel@gnu.org; Tue, 07 Aug 2018 06:24:46 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:47150)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1fmzAP-0002OK-KZ
	for grub-devel@gnu.org; Tue, 07 Aug 2018 06:24:41 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1fmzAL-002SIZ-Vt>; Tue, 07 Aug 2018 12:24:38 +0200
Received: from z92e7.pia.fu-berlin.de ([87.77.146.231] helo=[10.146.231.3])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1fmzAL-003s8H-6O>; Tue, 07 Aug 2018 12:24:37 +0200
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Eric Snowberg <eric.snowberg@oracle.com>, Alan Modra <amodra@gmail.com>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: GRUB no longer builds on sparc64 after recent binutils changes
Message-ID: <b2105d92-a7ed-1a3e-654f-3b5dc82f1e1d@physik.fu-berlin.de>
Date: Tue, 7 Aug 2018 12:24:37 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.9.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 87.77.146.231
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 130.133.4.66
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
X-List-Received-Date: Tue, 07 Aug 2018 10:24:47 -0000

Hi!

binutils upstream recently dropped support for a.out and COFF on sparc [1]
which now causes GRUB failing to build on sparc64-linux [2]:

if test x0 = x1; then   ../grub-macho2img diskboot.image diskboot.img; else   objcopy  -O binary  --strip-unneeded -R .note -R .comment -R .note.gnu.build-id -R .MIPS.abiflags -R .reginfo -R .rel.dyn -R .note.gnu.gold-version -R .ARM.exidx diskboot.image diskboot.img; fi
objcopy:boot.img: invalid bfd target
make[5]: *** [Makefile:42941: boot.img] Error 1
make[5]: *** Waiting for unfinished jobs....
objcopy:cdboot.img: invalid bfd target
make[5]: *** [Makefile:42950: cdboot.img] Error 1

Does anyone know how we can resolve this issue? Can SPARC's OpenFirmware
handle ELF files?

Aren't COFF or a.out binaries often required by firmware loaders or similar?

Thanks,
Adrian

> [1] https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=commitdiff;h=c9098af41e3246586a30f4f0bdb0ee4367e9a5e7#patch1
> [2] https://buildd.debian.org/status/fetch.php?pkg=grub2&arch=sparc64&ver=2.02%2Bdfsg1-5&stamp=1533001924&raw=0

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

