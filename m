Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FLNXP-0001Qj-Md
	for mharc-grub-devel@gnu.org; Mon, 20 Mar 2006 11:47:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FL1Cm-0008N1-FB
	for grub-devel@gnu.org; Sun, 19 Mar 2006 11:56:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FL1Cl-0008MD-CS
	for grub-devel@gnu.org; Sun, 19 Mar 2006 11:56:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FL1Cl-0008MA-9U
	for grub-devel@gnu.org; Sun, 19 Mar 2006 11:56:35 -0500
Received: from [64.233.162.201] (helo=zproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FL1I8-0002tq-09
	for grub-devel@gnu.org; Sun, 19 Mar 2006 12:02:08 -0500
Received: by zproxy.gmail.com with SMTP id n1so1628644nzf
	for <grub-devel@gnu.org>; Sun, 19 Mar 2006 08:56:33 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=oTzF4OD+7gEQjnuI1uGZ0O0YMWXeuSRFTrrxScjPS1a/TIeoQ+r36kVTarnhQtSAgaAL9+/sZJLRZ+8zIU11/l3TmuknwhhnA9Bn6P+u5yBmG7u8ZU4zjd1a3PEWkHJF9o0LakDkL6bxYZ5PeIhVNH+UxV5hSyqv+65FentxMYg=
Received: by 10.35.101.9 with SMTP id d9mr2347007pym;
	Sun, 19 Mar 2006 08:56:33 -0800 (PST)
Received: by 10.35.103.5 with HTTP; Sun, 19 Mar 2006 08:56:33 -0800 (PST)
Message-ID: <437e81e00603190856y1b3734a2h@mail.gmail.com>
Date: Sun, 19 Mar 2006 08:56:33 -0800
From: "Z3tbl4 []" <z3tbl4@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <441c3d81.197d86c0.75f3.61a4SMTPIN_ADDED@mx.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <441c3d81.197d86c0.75f3.61a4SMTPIN_ADDED@mx.gmail.com>
Subject: Re: Grub-devel Digest, Vol 25, Issue 9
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
X-List-Received-Date: Sun, 19 Mar 2006 16:56:36 -0000

Thank you for your answer.
i had some errors with includes which i fixed with this flags and
copyind LZO includes to grub2 ./includes

./configure BUILD_LDDFLAGS=3D-L/usr/local/lib
BUILD_CPPFLAGS=3D-I/usr/local/include BUILD_CFLAGS=3D-I/usr/local/include

but now i can't compile with this error

gcc -Iutil/i386/pc -I./util/i386/pc -I. -Iinclude -I./include -Wall -W
-DGRUB_DATADIR=3D\"/usr/local/share/grub/i386-pc\" -g -O2 -DGRUB_UTIL=3D1=
=20
-c -o grub_mkimage-util_i386_pc_grub_mkimage.o
util/i386/pc/grub-mkimage.c
In file included from util/i386/pc/grub-mkimage.c:27:
include/grub/util/misc.h:41: error: syntax error before "off_t"
include/grub/util/misc.h:45: error: syntax error before "off_t"
gmake: *** [grub_mkimage-util_i386_pc_grub_mkimage.o] Error 1

thank you

2006/3/18, grub-devel-request@gnu.org <grub-devel-request@gnu.org>:
> Send Grub-devel mailing list submissions to
>        grub-devel@gnu.org
>
> To subscribe or unsubscribe via the World Wide Web, visit
>        http://lists.gnu.org/mailman/listinfo/grub-devel
> or, via email, send a message with subject or body 'help' to
>        grub-devel-request@gnu.org
>
> You can reach the person managing the list at
>        grub-devel-owner@gnu.org
>
> When replying, please edit your Subject line so it is more specific
> than "Re: Contents of Grub-devel digest..."
>
>
> Today's Topics:
>
>   1. Re: LZO configure failure (Martin Moeller)
>
>
> ----------------------------------------------------------------------
>
> Message: 1
> Date: Fri, 17 Mar 2006 22:37:53 +0100
> From: Martin Moeller <marm.mm@t-online.de>
> Subject: Re: LZO configure failure
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Message-ID: <20060317213753.GA498@t-online.de>
> Content-Type: text/plain; charset=3Dus-ascii
>
> Hi,
>
> I guess you have installed the LZO Library in /usr/local/lib.
> The script ignores this library search path (like the most one).
> Try to add it yourself as parameter to your configure script:
>
> # ./configure BUILD_LDDFLAGS=3D-L/usr/local/lib
> (tested with grub-1.91, also on FreeBSD 5.3)
>
> On Thu, Mar 16, 2006 at 07:20:02AM -0800, Z3tbl4 [] wrote:
> > Hello. Can anyone help me compile grub2 with LZO on FBSD 5.3 !
> > I have lzo already installed. here is the configure output, thank you.
> >
> > [zm@q] /usr/src/grub-1.92 # ./configure
> > checking build system type... i386-unknown-freebsd5.3
> > checking host system type... i386-unknown-freebsd5.3
> > checking for gcc... gcc
> > checking for C compiler default output file name... a.out
> > checking whether the C compiler works... yes
> > checking whether we are cross compiling... no
> > checking for suffix of executables...
> > checking for suffix of object files... o
> > checking whether we are using the GNU C compiler... yes
> > checking whether gcc accepts -g... yes
> > checking for gcc option to accept ANSI C... none needed
> > checking for bison... bison -y
> > checking for bison -y... (cached) bison -y
> > checking for special C compiler options needed for large files... no
> > checking for _FILE_OFFSET_BITS value needed for large files... no
> > checking for _LARGE_FILES value needed for large files... no
> > checking whether optimization for size works... yes
> > checking whether -falign-loops works... yes
> > checking if C symbols get an underscore after compilation... no
> > checking if start is defined by the compiler... no
> > checking if _start is defined by the compiler... yes
> > checking if __bss_start is defined by the compiler... yes
> > checking if edata is defined by the compiler... yes
> > checking if _edata is defined by the compiler... yes
> > checking if end is defined by the compiler... yes
> > checking if _end is defined by the compiler... yes
> > checking whether addr32 must be in the same line as the instruction... =
yes
> > checking for .code16 addr32 assembler support... yes
> > checking whether an absolute indirect call/jump must not be prefixed
> > with an asterisk... no
> > checking if GCC has the regparm=3D3 bug... yes
> > checking for a BSD-compatible install... /usr/bin/install -c
> > checking whether make sets $(MAKE)... yes
> > checking for objcopy... objcopy
> > checking whether objcopy works for absolute addresses... yes
> > checking for strip... strip
> > checking for nm... nm
> > checking for ld... ld
> > checking for ruby... no
> > checking whether byte ordering is bigendian... no
> > checking how to run the C preprocessor... gcc -E
> > checking for egrep... grep -E
> > checking for ANSI C header files... yes
> > checking for sys/types.h... yes
> > checking for sys/stat.h... yes
> > checking for stdlib.h... yes
> > checking for string.h... yes
> > checking for memory.h... yes
> > checking for strings.h... yes
> > checking for inttypes.h... yes
> > checking for stdint.h... yes
> > checking for unistd.h... yes
> > checking for void *... yes
> > checking size of void *... 4
> > checking for long... yes
> > checking size of long... 4
> > checking for __lzo_init_v2 in -llzo2... no
> > checking for __lzo_init_v2 in -llzo... no
> > checking for __lzo_init2 in -llzo... no
> > configure: error: LZO library version 1.02 or later is required
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
>
> ------------------------------
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> End of Grub-devel Digest, Vol 25, Issue 9
> *****************************************
>


