Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OO56C-0002Vr-D6
	for mharc-grub-devel@gnu.org; Mon, 14 Jun 2010 04:32:52 -0400
Received: from [140.186.70.92] (port=43616 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OO566-0002TO-ON
	for grub-devel@gnu.org; Mon, 14 Jun 2010 04:32:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <dmitrij.ledkov@gmail.com>) id 1OO564-0004YF-SF
	for grub-devel@gnu.org; Mon, 14 Jun 2010 04:32:46 -0400
Received: from mail-qy0-f169.google.com ([209.85.216.169]:62992)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <dmitrij.ledkov@gmail.com>) id 1OO564-0004Y7-Og
	for grub-devel@gnu.org; Mon, 14 Jun 2010 04:32:44 -0400
Received: by qyk4 with SMTP id 4so200867qyk.0
	for <grub-devel@gnu.org>; Mon, 14 Jun 2010 01:32:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:sender:received:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	bh=gd7G0Fyv/C5OKVsMS3jScY8rHHZGaWEzFnLUfB/7VZw=;
	b=Hd+FmKw1YIC6+rJenH47zC2AgPKfvQhE55xbquCJ14NTf4ILcCIjLSkaofIAYxhyVi
	868h9+tx7l97KZ3aUPXe55zZ0+JRLRN4/ap5lCHpk5d80HyeXEfTWSZuzRmSUqMVvdkz
	qwkKd57bpfCbabR4t1H1Exa/wTl9G5DRP/JaM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:from:date:x-google-sender-auth:message-id
	:subject:to:content-type;
	b=jeM/jVsdkRTkGxB7ZJYn3KKkSCt+0BpoBfKQ4FQ7IEcD/n/PDysggrNnQysEW7rAV+
	cD4s1ACDqdoRrjagmYauQRPAWdWMnhtkbBY0XwDtVubX4QZNaA7KJ0mU2h94YjsofQB4
	bzrzAR/qcKCVXJTN1j+7bByAOORvdOqYrxE4E=
Received: by 10.224.58.152 with SMTP id g24mr1866143qah.382.1276504364089; 
	Mon, 14 Jun 2010 01:32:44 -0700 (PDT)
MIME-Version: 1.0
Sender: dmitrij.ledkov@gmail.com
Received: by 10.229.240.140 with HTTP; Mon, 14 Jun 2010 01:32:24 -0700 (PDT)
From: Dmitrijs Ledkovs <dmitrij.ledkov@ubuntu.com>
Date: Mon, 14 Jun 2010 09:32:24 +0100
X-Google-Sender-Auth: kro89HZBhEvT7GF4qbL77ESj2a4
Message-ID: <AANLkTimvqWCF2uMijqsYdRESlNIZW7jr20yrdtmH5KHt@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: compiling grub2 on mac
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
X-List-Received-Date: Mon, 14 Jun 2010 08:32:48 -0000

I've installed automake, autoconf, gettext and freetype from macports.
Manual compiled objconv. I've also installed vanilla fsf-gcc44
toolchain from macports (note it uses system ld, as)

1) Compiling using Apple gcc toolchain

compiles, fails to strip, since cctools strip has quite different
command line options and I can't quite figure out exact parameters
needed.

Defining TARGET_NO_STRIP=yes finishes the build.

Should this be defined by default for apple detected toolchain?

2) Compiling using macports-gcc-44 (vanilla fsf)

Configure fails probably because ld,as are not fsf-binutils.

I see this multiple times in config.log and configure ultimately fails
"cannot compile for target"

---8<-----
configure:9891: checking whether target compiler is working
configure:9910: gcc -o conftest  -Os -DGRUB_MACHINE_EFI=1
-DMACHINE=I386_EFI -Wall -W -Wshadow -Wpointer-arith
-Wmissing-prototypes                -Wundef -Wstrict-prototypes -g
-falign-jumps=1 -falign-loops=1 -falign-functions=1 -mno-mmx -mno-sse
-mno-sse2 -mno-3dnow -fno-dwarf2-cfi-asm -m32 -fno-stack-protector
-mno-stack-arg-probe -Werror -nostdlib -Wl,--defsym,___main=0x8100
-m32 conftest.c  >&5
ld: unknown option: --defsym
---8<-----

I will try macports-gcc with macports occtools but I don't think it
will work either. I will attempt building gcc with fsf binutils, but
so far all hints on the internet say that this is not quite possible
(or doesn't produce working toolchain)

3) Running non-stripped apple-gc42 build grub2 i386-efi

$ ./grub-mkimage --verbose -d . -o grub.efi part_gpt hfsplus fat ext2
normal chain boot configfile linux -O i386-efi
<snip info: getting the size of *.mod>
./grub-mkimage: info: the total module size is 0x26fbc.
./grub-mkimage: info: getting the size of ./kernel.img.
./grub-mkimage: info: reading ./kernel.img.
./grub-mkimage: info: getting the size of ./kernel.img.
./grub-mkimage: error: invalid ELF header.

$ file kernel.img
kernel.img: Mach-O object i386

Well I did this (blindly simulating what is done during make):

$ objconv -felf32 -wd1106 -ew2030 -ew2050 -nu -nd kernel.img kernel.new.img
$ mv kernel.new.img kernel.img
$ ./grub-mkimage -d . -o grub.efi part_gpt hfsplus fat ext2 normal
chain boot configfile linux -O i386-efi

Horay =) it generates grub.efi

it doesn't boot via rEFIt though =(

I guess converting kernel.img to elf binary didn't go that well. Is
there anything else I can do to make it work?

I'm gonna try installing linux-elf cross toolchain via macports
compile grub2 modules/kernel.img and use those with mach-o
grub-mkimage and see if that will boot.

