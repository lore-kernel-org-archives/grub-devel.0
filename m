Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZn0q-0003qJ-FB
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 10:35:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZn0n-0003qC-Vq
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:35:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZn0i-0003q0-KE
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:35:08 -0400
Received: from [199.232.76.173] (port=34718 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZn0i-0003px-CY
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:35:04 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:49328)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MZn0h-0003xQ-KX
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:35:04 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 6BCB14C8129
	for <grub-devel@gnu.org>; Sat,  8 Aug 2009 16:34:59 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id DAAA14C80A7
	for <grub-devel@gnu.org>; Sat,  8 Aug 2009 16:34:56 +0200 (CEST)
Message-Id: <A0F6CD8D-6607-43E6-8299-4F7B8045F47A@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=WINDOWS-1252; format=flowed; delsp=yes
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Sat, 8 Aug 2009 16:34:57 +0200
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Report: compil error on OSX for target=i386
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
X-List-Received-Date: Sat, 08 Aug 2009 14:35:10 -0000

Hi,

can't compil grub2 on OSX with target=3Di386:

./configure --prefix=3D/opt --target=3Di386

*******************************************************
GRUB2 will be compiled with following components:
Platform: i386-pc
grub-emu: Yes
USB support for grub-emu: No (need libusb library)
With memory debugging: No
grub-pe2elf will not be built
efiemu runtime: No (cannot compile with -m64 -mcmodel=3Dlarge -mno-red-=20=

zone -nostdlib)
grub-fstest: Yes
grub-mkfont: Yes
*******************************************************

make

loader/i386/linux.c: In function =91grub_linux_boot=92:
loader/i386/linux.c:563: error: can't find a register in class =91BREG=92 =
=20
while reloading =91asm=92
make: *** [linux_mod-loader_i386_linux.o] Error 1

Yves Blusseau=


