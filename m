Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RneI1-0000Ry-Cv
	for mharc-grub-devel@gnu.org; Wed, 18 Jan 2012 17:47:33 -0500
Received: from eggs.gnu.org ([140.186.70.92]:39458)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <futur.andy@googlemail.com>) id 1RneHw-0000Nd-OW
	for grub-devel@gnu.org; Wed, 18 Jan 2012 17:47:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <futur.andy@googlemail.com>) id 1RneHv-00038v-I5
	for grub-devel@gnu.org; Wed, 18 Jan 2012 17:47:28 -0500
Received: from mail-bk0-f41.google.com ([209.85.214.41]:41967)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <futur.andy@googlemail.com>) id 1RneHv-00038q-D7
	for grub-devel@gnu.org; Wed, 18 Jan 2012 17:47:27 -0500
Received: by bkbzx1 with SMTP id zx1so2520433bkb.0
	for <grub-devel@gnu.org>; Wed, 18 Jan 2012 14:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	bh=f78+4FLjencBu4RBtJeyL940+c5e8JkVvBKUJUvwi0k=;
	b=GLcoajqasEjnjl9hRxq6ueseXGaldkcynXYdlmD3JMiAhBOZI5B6gtSCWhhaZOlgAr
	WwTyfJljT1p4aa8in2ERinHAxoFS7v7FkMCfLPMtAEpgmyXxWdnN/wyis8rVqrzvCEqh
	QxRymMCbLKiDkDmhV9Vf16eC8xDnxzsFR9R2I=
Received: by 10.205.131.135 with SMTP id hq7mr3145467bkc.133.1326926845978;
	Wed, 18 Jan 2012 14:47:25 -0800 (PST)
Received: from [192.168.178.55] (p5494F1E5.dip.t-dialin.net. [84.148.241.229])
	by mx.google.com with ESMTPS id
	iu2sm57957835bkb.0.2012.01.18.14.47.24
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 18 Jan 2012 14:47:24 -0800 (PST)
Message-ID: <4F174BFA.3030208@googlemail.com>
Date: Wed, 18 Jan 2012 23:47:22 +0100
From: Andreas Born <futur.andy@googlemail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.24) Gecko/20111125 Lightning/1.0b2 Thunderbird/3.1.16
MIME-Version: 1.0
To: GRUB2 Devel <grub-devel@gnu.org>
Subject: Build failure: Error: attempt to move .org backwards
Content-Type: text/plain; charset=ISO-8859-15; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 Jan 2012 22:47:31 -0000

Hello,

having trouble building the latest bzr 3757. This happens with gcc 4.5.2 
on Salix/Slackware 13.37 x86_64 system, but doesn't happen with gcc 
4.6.2 on Arch Linux x86_64.
I also checked recent other reports of such problems, but wasn't able to 
find a solution.

Here's some output:
gcc -Os -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes -Wundef 
-Wstrict-prototypes -g -falign-jumps=1 -falign-loops=1 
-falign-functions=1 -mno-mmx -mno-sse -mno-sse2 -mno-3dnow 
-fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables -m32 
-fno-stack-protector -mno-stack-arg-probe -Werror   -mrtd 
-mregparm=3       -fno-builtin   -m32 -Wl,--build-id=none   -nostdlib 
-Wl,-N,-S -Wl,-N -Wl,-Ttext,0x6000   -o lnxboot.image 
boot/i386/pc/lnxboot_image-lnxboot.o
gcc -DHAVE_CONFIG_H -I. -I..  -Wall -W -I../include -I../include  
-DGRUB_MACHINE_PCBIOS=1 -DGRUB_MACHINE=I386_PC -DGRUB_TARGET_CPU_I386=1 
-m32 -nostdinc -isystem 
/usr/lib64/gcc/x86_64-slackware-linux/4.5.2/include 
-DGRUB_FILE=\"boot/i386/pc/startup_raw.S\" -I. -I. -I.. -I.. 
-I../include -I../include     -g -m32 -DASM_FILE=1     -MT 
boot/i386/pc/lzma_decompress_image-startup_raw.o -MD -MP -MF 
boot/i386/pc/.deps-core/lzma_decompress_image-startup_raw.Tpo -c -o 
boot/i386/pc/lzma_decompress_image-startup_raw.o `test -f 
'boot/i386/pc/startup_raw.S' || echo './'`boot/i386/pc/startup_raw.S
reed_solomon.c: Assembler messages:
reed_solomon.c:651: Warning: ignoring changed section attributes for .text
boot/i386/pc/startup_raw.S:119: Error: attempt to move .org backwards
make[3]: *** [boot/i386/pc/lzma_decompress_image-startup_raw.o] Fehler 1
make[3]: Leaving directory 
`/home/shador/projects/checkouts/grub/branches/build/grub-core'
make[2]: *** [all] Fehler 2
make[2]: Leaving directory 
`/home/shador/projects/checkouts/grub/branches/build/grub-core'
make[1]: *** [all-recursive] Fehler 1
make[1]: Leaving directory 
`/home/shador/projects/checkouts/grub/branches/build'
make: *** [all] Fehler 2

Regards,
Andreas Born

