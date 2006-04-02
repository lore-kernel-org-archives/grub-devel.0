Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FQ8qC-0000h0-9I
	for mharc-grub-devel@gnu.org; Sun, 02 Apr 2006 16:06:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FQ8qA-0000ej-GA
	for grub-devel@gnu.org; Sun, 02 Apr 2006 16:06:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FQ8q8-0000bv-UM
	for grub-devel@gnu.org; Sun, 02 Apr 2006 16:06:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FQ8q8-0000bi-NA
	for grub-devel@gnu.org; Sun, 02 Apr 2006 16:06:24 -0400
Received: from [66.249.92.194] (helo=uproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FQ8t2-0000gt-RQ
	for grub-devel@gnu.org; Sun, 02 Apr 2006 16:09:25 -0400
Received: by uproxy.gmail.com with SMTP id m3so621212ugc
	for <grub-devel@gnu.org>; Sun, 02 Apr 2006 13:06:23 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=WQHJeG3GXrogi88NN1i+cbrONg7NVB9NuoEnu8sthwie2+616I61EyKhuWWM/toj+xo7UNO9axPWAMZ2YzjPBYWHNMAJESB1n5NQJZNeSms6BIVX5Uc0/5bK3eb1yGhlAhMcfJnwih8iilc+bwJSqximBhvoc4ECX0LKGyP+zj4=
Received: by 10.78.32.16 with SMTP id f16mr94587huf;
	Sun, 02 Apr 2006 13:06:22 -0700 (PDT)
Received: by 10.78.48.17 with HTTP; Sun, 2 Apr 2006 13:06:22 -0700 (PDT)
Message-ID: <437e81e00604021306y4f0703ffj945ae09f95fb15cd@mail.gmail.com>
Date: Sun, 2 Apr 2006 13:06:22 -0700
From: "Z3tbl4 []" <z3tbl4@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Subject: still configure troubles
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
X-List-Received-Date: Sun, 02 Apr 2006 20:06:26 -0000

grub2 from cvs

[root@zm] /home/zm/grub/grub2 # uname -a
FreeBSD zm 5.3-RELEASE FreeBSD 5.3-RELEASE #0: Wed Aug 31 01:37:07 MSD
2005     zm@zm:/usr/src/sys/i386/compile/310805.kernel  i386
[root@zm] /home/zm/grub/grub2 # pkg_info |grep lzo
lzo-1.08_1,1        Portable speedy, lossless data compression library
[root@zm] /home/zm/grub/grub2 # ./configure
BUILD_LDDFLAGS=3D-L/usr/local/lib BUILD_CPPFLAGS=3D-I/usr/local/include
BUILD_CFLAGS=3D-I/usr/local/include
checking build system type... i386-unknown-freebsd5.3
checking host system type... i386-unknown-freebsd5.3
checking for gcc... gcc
checking for C compiler default output file name... a.out
checking whether the C compiler works... yes
checking whether we are cross compiling... no
checking for suffix of executables...
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ANSI C... none needed
checking for bison... bison
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for _LARGE_FILES value needed for large files... no
checking whether optimization for size works... yes
checking whether -falign-loops works... yes
checking if C symbols get an underscore after compilation... no
checking if start is defined by the compiler... no
checking if _start is defined by the compiler... yes
checking if __bss_start is defined by the compiler... yes
checking if edata is defined by the compiler... yes
checking if _edata is defined by the compiler... yes
checking if end is defined by the compiler... yes
checking if _end is defined by the compiler... yes
checking whether addr32 must be in the same line as the instruction... yes
checking for .code16 addr32 assembler support... yes
checking whether an absolute indirect call/jump must not be prefixed
with an asterisk... no
checking if GCC has the regparm=3D3 bug... yes
checking for a BSD-compatible install... /usr/bin/install -c
checking whether make sets $(MAKE)... yes
checking for objcopy... objcopy
checking whether objcopy works for absolute addresses... yes
checking for strip... strip
checking for nm... nm
checking for ld... ld
checking for ruby... no
checking whether byte ordering is bigendian... no
checking how to run the C preprocessor... gcc -E
checking for egrep... grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for void *... yes
checking size of void *... 4
checking for long... yes
checking size of long... 4
checking for __lzo_init_v2 in -llzo2... no
checking for __lzo_init_v2 in -llzo... no
checking for __lzo_init2 in -llzo... no
configure: error: LZO library version 1.02 or later is required


