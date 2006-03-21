Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FLmvc-0000aQ-CL
	for mharc-grub-devel@gnu.org; Tue, 21 Mar 2006 14:54:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FLmva-0000Vo-L8
	for grub-devel@gnu.org; Tue, 21 Mar 2006 14:54:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FLmvZ-0000Sk-CR
	for grub-devel@gnu.org; Tue, 21 Mar 2006 14:54:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FLmvZ-0000SO-89
	for grub-devel@gnu.org; Tue, 21 Mar 2006 14:54:01 -0500
Received: from [64.233.184.193] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FLmvc-0004Qn-49
	for grub-devel@gnu.org; Tue, 21 Mar 2006 14:54:04 -0500
Received: by wproxy.gmail.com with SMTP id 69so193304wri
	for <grub-devel@gnu.org>; Tue, 21 Mar 2006 11:53:50 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=h9fqJnxjU6LYzdP6kwhdxqoz3zGQV0rj979AJYn+BBzXOJJiL7DR2SJU3X29luVG/tK888yk0yqP0U5kCgdJB4pMnofXjEEffTwSH40gVqSrozrWWO9wBL3rlvzf+USGZgn1FiI9Kp/M1DpAko3ZzOcX5p5Q+yg7SDU99IltvY0=
Received: by 10.35.99.14 with SMTP id b14mr921714pym;
	Tue, 21 Mar 2006 11:53:49 -0800 (PST)
Received: by 10.35.103.5 with HTTP; Tue, 21 Mar 2006 11:53:49 -0800 (PST)
Message-ID: <437e81e00603211153j24aba10m@mail.gmail.com>
Date: Tue, 21 Mar 2006 11:53:49 -0800
From: "Z3tbl4 []" <z3tbl4@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <44203267.10f714c3.1ecf.7476SMTPIN_ADDED@mx.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <44203267.10f714c3.1ecf.7476SMTPIN_ADDED@mx.gmail.com>
Subject: Re: Grub-devel Digest, Vol 25, Issue 11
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
X-List-Received-Date: Tue, 21 Mar 2006 19:54:02 -0000

Hello! thank you for your answer but i already use lzo 1.08
And i thought i already enabled /usr/local/lib search path with
configure flags like this
./configure BUILD_LDDFLAGS=3D-L/usr/local/lib
BUILD_CPPFLAGS=3D-I/usr/local/include BUILD_CFLAGS=3D-I/usr/local/include

maybe you meaned something else?
please correct me if i doing smth wrong i tried to compile grub2 on
some other unix-nodes(FBSD 5.4 5.3 6.0) but the same problem!
thank you!

2006/3/21, grub-devel-request@gnu.org <grub-devel-request@gnu.org>:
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
>   1. Lzo configure failure. (xi yang)
>   2. RE: Lzo configure failure. (Gregg C Levine)
>
>
> ----------------------------------------------------------------------
>
> Message: 1
> Date: Tue, 21 Mar 2006 06:32:32 +0800
> From: "xi yang" <hiyangxi@gmail.com>
> Subject: Lzo configure failure.
> To: "The development of GRUB 2" <grub-devel@gnu.org>
> Message-ID: <552cfe40603201432k24cc2aacs@mail.gmail.com>
> Content-Type: text/plain; charset=3DISO-8859-1
>
> hi:
> Try Lzo-1.08.tar.gz
> I have got the same problem whem i was compiling the grub1.92 with Lz0-2,=
02
> then I used Lzo-1.08.tar.gz,everything 's fine
>
> BTW,you should enable the /usr/loacal/lib while lib searching
>
> 2006/3/20, Z3tbl4 [] <z3tbl4@gmail.com>:
> > Thank you for your answer.
> > i had some errors with includes which i fixed with this flags and
> > copyind LZO includes to grub2 ./includes
> >
> > ./configure BUILD_LDDFLAGS=3D-L/usr/local/lib
> > BUILD_CPPFLAGS=3D-I/usr/local/include BUILD_CFLAGS=3D-I/usr/local/inclu=
de
> >
> > but now i can't compile with this error
> >
> > gcc -Iutil/i386/pc -I./util/i386/pc -I. -Iinclude -I./include -Wall -W
> > -DGRUB_DATADIR=3D\"/usr/local/share/grub/i386-pc\" -g -O2 -DGRUB_UTIL=
=3D1
> > -c -o grub_mkimage-util_i386_pc_grub_mkimage.o
> > util/i386/pc/grub-mkimage.c
> > In file included from util/i386/pc/grub-mkimage.c:27:
> > include/grub/util/misc.h:41: error: syntax error before "off_t"
> > include/grub/util/misc.h:45: error: syntax error before "off_t"
> > gmake: *** [grub_mkimage-util_i386_pc_grub_mkimage.o] Error 1
> >
> > thank you
> >
> > 2006/3/18, grub-devel-request@gnu.org <grub-devel-request@gnu.org>:
> > > Send Grub-devel mailing list submissions to
> > >        grub-devel@gnu.org
> > >
> > > To subscribe or unsubscribe via the World Wide Web, visit
> > >        http://lists.gnu.org/mailman/listinfo/grub-devel
> > > or, via email, send a message with subject or body 'help' to
> > >        grub-devel-request@gnu.org
> > >
> > > You can reach the person managing the list at
> > >        grub-devel-owner@gnu.org
> > >
> > > When replying, please edit your Subject line so it is more specific
> > > than "Re: Contents of Grub-devel digest..."
> > >
> > >
> > > Today's Topics:
> > >
> > >   1. Re: LZO configure failure (Martin Moeller)
> > >
> > >
> > > ---------------------------------------------------------------------=
-
> > >
> > > Message: 1
> > > Date: Fri, 17 Mar 2006 22:37:53 +0100
> > > From: Martin Moeller <marm.mm@t-online.de>
> > > Subject: Re: LZO configure failure
> > > To: The development of GRUB 2 <grub-devel@gnu.org>
> > > Message-ID: <20060317213753.GA498@t-online.de>
> > > Content-Type: text/plain; charset=3Dus-ascii
> > >
> > > Hi,
> > >
> > > I guess you have installed the LZO Library in /usr/local/lib.
> > > The script ignores this library search path (like the most one).
> > > Try to add it yourself as parameter to your configure script:
> > >
> > > # ./configure BUILD_LDDFLAGS=3D-L/usr/local/lib
> > > (tested with grub-1.91, also on FreeBSD 5.3)
> > >
> > > On Thu, Mar 16, 2006 at 07:20:02AM -0800, Z3tbl4 [] wrote:
> > > > Hello. Can anyone help me compile grub2 with LZO on FBSD 5.3 !
> > > > I have lzo already installed. here is the configure output, thank y=
ou.
> > > >
> > > > [zm@q] /usr/src/grub-1.92 # ./configure
> > > > checking build system type... i386-unknown-freebsd5.3
> > > > checking host system type... i386-unknown-freebsd5.3
> > > > checking for gcc... gcc
> > > > checking for C compiler default output file name... a.out
> > > > checking whether the C compiler works... yes
> > > > checking whether we are cross compiling... no
> > > > checking for suffix of executables...
> > > > checking for suffix of object files... o
> > > > checking whether we are using the GNU C compiler... yes
> > > > checking whether gcc accepts -g... yes
> > > > checking for gcc option to accept ANSI C... none needed
> > > > checking for bison... bison -y
> > > > checking for bison -y... (cached) bison -y
> > > > checking for special C compiler options needed for large files... n=
o
> > > > checking for _FILE_OFFSET_BITS value needed for large files... no
> > > > checking for _LARGE_FILES value needed for large files... no
> > > > checking whether optimization for size works... yes
> > > > checking whether -falign-loops works... yes
> > > > checking if C symbols get an underscore after compilation... no
> > > > checking if start is defined by the compiler... no
> > > > checking if _start is defined by the compiler... yes
> > > > checking if __bss_start is defined by the compiler... yes
> > > > checking if edata is defined by the compiler... yes
> > > > checking if _edata is defined by the compiler... yes
> > > > checking if end is defined by the compiler... yes
> > > > checking if _end is defined by the compiler... yes
> > > > checking whether addr32 must be in the same line as the instruction=
... yes
> > > > checking for .code16 addr32 assembler support... yes
> > > > checking whether an absolute indirect call/jump must not be prefixe=
d
> > > > with an asterisk... no
> > > > checking if GCC has the regparm=3D3 bug... yes
> > > > checking for a BSD-compatible install... /usr/bin/install -c
> > > > checking whether make sets $(MAKE)... yes
> > > > checking for objcopy... objcopy
> > > > checking whether objcopy works for absolute addresses... yes
> > > > checking for strip... strip
> > > > checking for nm... nm
> > > > checking for ld... ld
> > > > checking for ruby... no
> > > > checking whether byte ordering is bigendian... no
> > > > checking how to run the C preprocessor... gcc -E
> > > > checking for egrep... grep -E
> > > > checking for ANSI C header files... yes
> > > > checking for sys/types.h... yes
> > > > checking for sys/stat.h... yes
> > > > checking for stdlib.h... yes
> > > > checking for string.h... yes
> > > > checking for memory.h... yes
> > > > checking for strings.h... yes
> > > > checking for inttypes.h... yes
> > > > checking for stdint.h... yes
> > > > checking for unistd.h... yes
> > > > checking for void *... yes
> > > > checking size of void *... 4
> > > > checking for long... yes
> > > > checking size of long... 4
> > > > checking for __lzo_init_v2 in -llzo2... no
> > > > checking for __lzo_init_v2 in -llzo... no
> > > > checking for __lzo_init2 in -llzo... no
> > > > configure: error: LZO library version 1.02 or later is required
> > > >
> > > >
> > > > _______________________________________________
> > > > Grub-devel mailing list
> > > > Grub-devel@gnu.org
> > > > http://lists.gnu.org/mailman/listinfo/grub-devel
> > >
> > >
> > >
> > >
> > > ------------------------------
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > http://lists.gnu.org/mailman/listinfo/grub-devel
> > >
> > >
> > > End of Grub-devel Digest, Vol 25, Issue 9
> > > *****************************************
> > >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
>
>
> ------------------------------
>
> Message: 2
> Date: Mon, 20 Mar 2006 17:51:51 -0500
> From: "Gregg C Levine" <hansolofalcon@worldnet.att.net>
> Subject: RE: Lzo configure failure.
> To: "'The development of GRUB 2'" <grub-devel@gnu.org>
> Message-ID: <000e01c64c70$e0f5efa0$6401a8c0@who7>
> Content-Type: text/plain;       charset=3D"iso-8859-1"
>
> Hello from Gregg C Levine
> Actually libraries such as the LZO one belong in /usr/lib not
> usr/local/lib (Note my correct spelling.) that might be most of
> his/your problems. By instructing the configuration script where to
> find or place your libraries you'll solve most of these problems.
> These instructions are available by giving the configure script the
> "--help" option, but without my quotes. Unless of course your building
> Grub2 so that it will be placed in the /usr/local locations.
>
> The proper place for all libraries on Linux is indeed /usr/lib unless
> the documentation insists upon it being otherwise. And of course your
> not building your libraries on Linux but your building on one of the
> BSDs.
> ---
> Gregg C Levine hansolofalcon@worldnet.att.net
> ---
> "Remember the Force will be with you. Always." Obi-Wan Kenobi
>
> > -----Original Message-----
> > From: grub-devel-bounces+hansolofalcon=3Dworldnet.att.net@gnu.org
> [mailto:grub-
> > devel-bounces+hansolofalcon=3Dworldnet.att.net@gnu.org] On Behalf Of
> xi yang
> > Sent: Monday, March 20, 2006 5:33 PM
> > To: The development of GRUB 2
> > Subject: Lzo configure failure.
> >
> > hi:
> > Try Lzo-1.08.tar.gz
> > I have got the same problem whem i was compiling the grub1.92 with
> Lz0-2,02
> > then I used Lzo-1.08.tar.gz,everything 's fine
> >
> > BTW,you should enable the /usr/loacal/lib while lib searching
> >
> > 2006/3/20, Z3tbl4 [] <z3tbl4@gmail.com>:
> > > Thank you for your answer.
> > > i had some errors with includes which i fixed with this flags and
> > > copyind LZO includes to grub2 ./includes
> > >
> > > ./configure BUILD_LDDFLAGS=3D-L/usr/local/lib
> > > BUILD_CPPFLAGS=3D-I/usr/local/include
> BUILD_CFLAGS=3D-I/usr/local/include
> > >
> > > but now i can't compile with this error
> > >
> > > gcc -Iutil/i386/pc -I./util/i386/pc -I. -Iinclude -I./include
> -Wall -W
> > > -DGRUB_DATADIR=3D\"/usr/local/share/grub/i386-pc\" -g -O2
> -DGRUB_UTIL=3D1
> > > -c -o grub_mkimage-util_i386_pc_grub_mkimage.o
> > > util/i386/pc/grub-mkimage.c
> > > In file included from util/i386/pc/grub-mkimage.c:27:
> > > include/grub/util/misc.h:41: error: syntax error before "off_t"
> > > include/grub/util/misc.h:45: error: syntax error before "off_t"
> > > gmake: *** [grub_mkimage-util_i386_pc_grub_mkimage.o] Error 1
> > >
> > > thank you
> > >
> > > 2006/3/18, grub-devel-request@gnu.org
> <grub-devel-request@gnu.org>:
> > > > Send Grub-devel mailing list submissions to
> > > >        grub-devel@gnu.org
> > > >
> > > > To subscribe or unsubscribe via the World Wide Web, visit
> > > >        http://lists.gnu.org/mailman/listinfo/grub-devel
> > > > or, via email, send a message with subject or body 'help' to
> > > >        grub-devel-request@gnu.org
> > > >
> > > > You can reach the person managing the list at
> > > >        grub-devel-owner@gnu.org
> > > >
> > > > When replying, please edit your Subject line so it is more
> specific
> > > > than "Re: Contents of Grub-devel digest..."
> > > >
> > > >
> > > > Today's Topics:
> > > >
> > > >   1. Re: LZO configure failure (Martin Moeller)
> > > >
> > > >
> > > >
> ----------------------------------------------------------------------
> > > >
> > > > Message: 1
> > > > Date: Fri, 17 Mar 2006 22:37:53 +0100
> > > > From: Martin Moeller <marm.mm@t-online.de>
> > > > Subject: Re: LZO configure failure
> > > > To: The development of GRUB 2 <grub-devel@gnu.org>
> > > > Message-ID: <20060317213753.GA498@t-online.de>
> > > > Content-Type: text/plain; charset=3Dus-ascii
> > > >
> > > > Hi,
> > > >
> > > > I guess you have installed the LZO Library in /usr/local/lib.
> > > > The script ignores this library search path (like the most one).
> > > > Try to add it yourself as parameter to your configure script:
> > > >
> > > > # ./configure BUILD_LDDFLAGS=3D-L/usr/local/lib
> > > > (tested with grub-1.91, also on FreeBSD 5.3)
> > > >
> > > > On Thu, Mar 16, 2006 at 07:20:02AM -0800, Z3tbl4 [] wrote:
> > > > > Hello. Can anyone help me compile grub2 with LZO on FBSD 5.3 !
> > > > > I have lzo already installed. here is the configure output,
> thank you.
> > > > >
> > > > > [zm@q] /usr/src/grub-1.92 # ./configure
> > > > > checking build system type... i386-unknown-freebsd5.3
> > > > > checking host system type... i386-unknown-freebsd5.3
> > > > > checking for gcc... gcc
> > > > > checking for C compiler default output file name... a.out
> > > > > checking whether the C compiler works... yes
> > > > > checking whether we are cross compiling... no
> > > > > checking for suffix of executables...
> > > > > checking for suffix of object files... o
> > > > > checking whether we are using the GNU C compiler... yes
> > > > > checking whether gcc accepts -g... yes
> > > > > checking for gcc option to accept ANSI C... none needed
> > > > > checking for bison... bison -y
> > > > > checking for bison -y... (cached) bison -y
> > > > > checking for special C compiler options needed for large
> files... no
> > > > > checking for _FILE_OFFSET_BITS value needed for large files...
> no
> > > > > checking for _LARGE_FILES value needed for large files... no
> > > > > checking whether optimization for size works... yes
> > > > > checking whether -falign-loops works... yes
> > > > > checking if C symbols get an underscore after compilation...
> no
> > > > > checking if start is defined by the compiler... no
> > > > > checking if _start is defined by the compiler... yes
> > > > > checking if __bss_start is defined by the compiler... yes
> > > > > checking if edata is defined by the compiler... yes
> > > > > checking if _edata is defined by the compiler... yes
> > > > > checking if end is defined by the compiler... yes
> > > > > checking if _end is defined by the compiler... yes
> > > > > checking whether addr32 must be in the same line as the
> instruction... yes
> > > > > checking for .code16 addr32 assembler support... yes
> > > > > checking whether an absolute indirect call/jump must not be
> prefixed
> > > > > with an asterisk... no
> > > > > checking if GCC has the regparm=3D3 bug... yes
> > > > > checking for a BSD-compatible install... /usr/bin/install -c
> > > > > checking whether make sets $(MAKE)... yes
> > > > > checking for objcopy... objcopy
> > > > > checking whether objcopy works for absolute addresses... yes
> > > > > checking for strip... strip
> > > > > checking for nm... nm
> > > > > checking for ld... ld
> > > > > checking for ruby... no
> > > > > checking whether byte ordering is bigendian... no
> > > > > checking how to run the C preprocessor... gcc -E
> > > > > checking for egrep... grep -E
> > > > > checking for ANSI C header files... yes
> > > > > checking for sys/types.h... yes
> > > > > checking for sys/stat.h... yes
> > > > > checking for stdlib.h... yes
> > > > > checking for string.h... yes
> > > > > checking for memory.h... yes
> > > > > checking for strings.h... yes
> > > > > checking for inttypes.h... yes
> > > > > checking for stdint.h... yes
> > > > > checking for unistd.h... yes
> > > > > checking for void *... yes
> > > > > checking size of void *... 4
> > > > > checking for long... yes
> > > > > checking size of long... 4
> > > > > checking for __lzo_init_v2 in -llzo2... no
> > > > > checking for __lzo_init_v2 in -llzo... no
> > > > > checking for __lzo_init2 in -llzo... no
> > > > > configure: error: LZO library version 1.02 or later is
> required
> > > > >
> > > > >
> > > > > _______________________________________________
> > > > > Grub-devel mailing list
> > > > > Grub-devel@gnu.org
> > > > > http://lists.gnu.org/mailman/listinfo/grub-devel
> > > >
> > > >
> > > >
> > > >
> > > > ------------------------------
> > > >
> > > > _______________________________________________
> > > > Grub-devel mailing list
> > > > Grub-devel@gnu.org
> > > > http://lists.gnu.org/mailman/listinfo/grub-devel
> > > >
> > > >
> > > > End of Grub-devel Digest, Vol 25, Issue 9
> > > > *****************************************
> > > >
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > http://lists.gnu.org/mailman/listinfo/grub-devel
> > >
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
>
> ------------------------------
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> End of Grub-devel Digest, Vol 25, Issue 11
> ******************************************
>


