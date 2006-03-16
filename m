Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FJuGm-0002AY-Uk
	for mharc-grub-devel@gnu.org; Thu, 16 Mar 2006 10:20:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FJuGk-00029O-2U
	for grub-devel@gnu.org; Thu, 16 Mar 2006 10:20:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FJuGi-00028r-MJ
	for grub-devel@gnu.org; Thu, 16 Mar 2006 10:20:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FJuGh-00028l-Sd
	for grub-devel@gnu.org; Thu, 16 Mar 2006 10:20:03 -0500
Received: from [64.233.166.177] (helo=pproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FJuLN-00016J-Nq
	for grub-devel@gnu.org; Thu, 16 Mar 2006 10:24:53 -0500
Received: by pproxy.gmail.com with SMTP id e30so535136pya
	for <grub-devel@gnu.org>; Thu, 16 Mar 2006 07:20:02 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=Z7bHLVXXe9Mp1cjXl6ca8SlWUEn+3R42jXzn+1HZoE9gU2VHyFsdxjUODHyQDS0hfhV/OQxtRE2hyT9sF1RIvuB3WynWOd8XAYwxMxvXA/oZCniYzNjLIrea+JnP6TyrLdjGE/h13uPkPbzQ+Tqip1iT/4VJgozRwzNe+p4jL0Q=
Received: by 10.35.111.7 with SMTP id o7mr1163705pym;
	Thu, 16 Mar 2006 07:20:02 -0800 (PST)
Received: by 10.35.103.5 with HTTP; Thu, 16 Mar 2006 07:20:02 -0800 (PST)
Message-ID: <437e81e00603160720m1da949x@mail.gmail.com>
Date: Thu, 16 Mar 2006 07:20:02 -0800
From: "Z3tbl4 []" <z3tbl4@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Subject: LZO configure failure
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
X-List-Received-Date: Thu, 16 Mar 2006 15:20:06 -0000

Hello. Can anyone help me compile grub2 with LZO on FBSD 5.3 !
I have lzo already installed. here is the configure output, thank you.

[zm@q] /usr/src/grub-1.92 # ./configure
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
checking for bison... bison -y
checking for bison -y... (cached) bison -y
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


