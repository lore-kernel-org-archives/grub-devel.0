Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkSkE-000545-AL
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2005 15:52:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkSkA-000501-6V
	for grub-devel@gnu.org; Thu, 08 Dec 2005 15:51:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkSk5-0004ww-VO
	for grub-devel@gnu.org; Thu, 08 Dec 2005 15:51:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkSk5-0004wo-Qr
	for grub-devel@gnu.org; Thu, 08 Dec 2005 15:51:53 -0500
Received: from [64.233.184.201] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EkSlA-0008Pt-HP
	for grub-devel@gnu.org; Thu, 08 Dec 2005 15:53:00 -0500
Received: by wproxy.gmail.com with SMTP id i30so1469wra
	for <grub-devel@gnu.org>; Thu, 08 Dec 2005 12:51:33 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:x-gpgmail-state:content-type:message-id:from:subject:date:to:x-mailer;
	b=SoJSALv4ESBeLAhod1VIdR0xk8kIKAzaaqiYoxX2Io2lRB+JcscxrgepqN7jZu3sLGNQ+xY0B1qHsc6Qw2d87tSTK7b8+olkXzlOnXudfpTlFxbUuakg6devQ51mon+i6N4rB/ory++aSk8LssSZGQWFIucnEAMDWkoWaLfgnkE=
Received: by 10.65.61.2 with SMTP id o2mr3126360qbk;
	Thu, 08 Dec 2005 12:51:32 -0800 (PST)
Received: from ?192.168.198.55? ( [69.219.51.131])
	by mx.gmail.com with ESMTP id e17sm1541545qba.2005.12.08.12.51.31;
	Thu, 08 Dec 2005 12:51:32 -0800 (PST)
Mime-Version: 1.0 (Apple Message framework v746.2)
In-Reply-To: <874q5jmjn0.fsf@xs4all.nl>
References: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
	<878xuvsrl1.fsf@xs4all.nl>
	<1134059234.15370.23.camel@localhost.localdomain>
	<97E8A861-43DC-47CD-AE89-10BD586C9CFD@gmail.com>
	<878xuvmka5.fsf@xs4all.nl>
	<EA08F0F9-EE7C-4B72-B386-ED7E0494C94E@gmail.com>
	<874q5jmjn0.fsf@xs4all.nl>
X-Gpgmail-State: !signed
Content-Type: multipart/alternative; boundary=Apple-Mail-1--998416857
Message-Id: <3A169065-8849-42D9-B00B-A448700904E7@gmail.com>
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Thu, 8 Dec 2005 14:51:29 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.746.2)
Subject: Re: GRUB2 Build on Mac OS X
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
X-List-Received-Date: Thu, 08 Dec 2005 20:51:59 -0000


--Apple-Mail-1--998416857
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	delsp=yes;
	format=flowed

Hmm, I just tried ./configure-ing.

I have my powerpc-linux crosscompiler tools as powerpc-linux-{gcc,  
ld, ar, objcopy, etc}.
It seems the configuration utility makes no distinction between  
compiler toolchain to make system utilities and compiler chain to  
make bootable executables.
Naturally, this being OS X, the powerpc-linux-gcc is a simple  
bootstrap compiler and cannot make "normal" executables (not that  
Linux PowerPC-ELF would be of any use on OS X).

./configure --host powerpc-linux resulted in -
configure: WARNING: If you wanted to set the --build type, don't use  
--host.
     If a cross compiler is detected then cross compile mode will be  
used.
checking build system type... powerpc-apple-darwin8.3.0
checking host system type... powerpc-unknown-linux-gnu
checking for powerpc-linux-gcc... powerpc-linux-gcc
checking for C compiler default output file name... configure: error:  
C compiler cannot create executables
See `config.log' for more details.

With config log:
hostname = Uruz.local
uname -m = Power Macintosh
uname -r = 8.3.0
uname -s = Darwin
uname -v = Darwin Kernel Version 8.3.0: Mon Oct  3 20:04:04 PDT 2005;  
root:xnu-792.6.22.obj~2/RELEASE_PPC

/usr/bin/uname -p = powerpc
/bin/uname -X     = unknown

/bin/arch              = unknown
/usr/bin/arch -k       = unknown
/usr/convex/getsysinfo = unknown
hostinfo               = Mach kernel version:
          Darwin Kernel Version 8.3.0: Mon Oct  3 20:04:04 PDT 2005;  
root:xnu-792.6.22.obj~2/RELEASE_PPC
Kernel configured for a single processor only.
1 processor is physically available.
Processor type: ppc7450 (PowerPC 7450)
Processor active: 0
Primary memory available: 512.00 megabytes
Default processor set: 58 tasks, 181 threads, 1 processors
Load average: 1.73, Mach factor: 0.45
/bin/machine           = unknown
/usr/bin/oslevel       = unknown
/bin/universe          = unknown

PATH: .
PATH: /sw/bin
PATH: /sw/sbin
PATH: /Users/andreywarkentin/crossdev/i686-linux/bin
PATH: /Users/andreywarkentin/crossdev/powerpc-linux/bin
PATH: /bin
PATH: /sbin
PATH: /usr/bin
PATH: /usr/sbin
PATH: /usr/X11R6/bin


## ----------- ##
## Core tests. ##
## ----------- ##

configure:1348: checking build system type
configure:1366: result: powerpc-apple-darwin8.3.0
configure:1374: checking host system type
configure:1388: result: powerpc-unknown-linux-gnu
configure:1432: checking for powerpc-linux-gcc
configure:1448: found /Users/andreywarkentin/crossdev/powerpc-linux/ 
bin/powerpc-linux-gcc
configure:1458: result: powerpc-linux-gcc
configure:1740: checking for C compiler version
configure:1743: powerpc-linux-gcc --version </dev/null >&5
powerpc-linux-gcc (GCC) 4.0.2
Copyright (C) 2005 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There  
is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR  
PURPOSE.

configure:1746: $? = 0
configure:1748: powerpc-linux-gcc -v </dev/null >&5
Using built-in specs.
Target: powerpc-linux
Configured with: ../gcc-4.0.2/configure --target=powerpc-linux -- 
prefix=/Users/andreywarkentin/crossdev/powerpc-linux --disable-shared  
--disable-threads --enable-languages=c,c++ --with-newlib
Thread model: single
gcc version 4.0.2
configure:1751: $? = 0
configure:1753: powerpc-linux-gcc -V </dev/null >&5
powerpc-linux-gcc: '-V' option must have argument
configure:1756: $? = 1
configure:1779: checking for C compiler default output file name
configure:1782: powerpc-linux-gcc    conftest.c  >&5
/Users/andreywarkentin/crossdev/powerpc-linux/lib/gcc/powerpc-linux/ 
4.0.2/../../../../powerpc-linux/bin/ld: crt1.o: No such file: No such  
file or directory
collect2: ld returned 1 exit status
configure:1785: $? = 1
configure: failed program was:
| /* confdefs.h.  */
|
| #define PACKAGE_NAME "GRUB"
| #define PACKAGE_TARNAME "grub"
| #define PACKAGE_VERSION "1.91"
| #define PACKAGE_STRING "GRUB 1.91"
| #define PACKAGE_BUGREPORT "bug-grub@gnu.org"
| /* end confdefs.h.  */
|
| int
| main ()
| {
|
|   ;
|   return 0;
| }
configure:1824: error: C compiler cannot create executables
See `config.log' for more details.

## ---------------- ##
## Cache variables. ##
## ---------------- ##

ac_cv_build=powerpc-apple-darwin8.3.0
ac_cv_build_alias=powerpc-apple-darwin8.3.0
ac_cv_env_CC_set=
ac_cv_env_CC_value=
ac_cv_env_CFLAGS_set=
ac_cv_env_CFLAGS_value=
ac_cv_env_CPPFLAGS_set=
ac_cv_env_CPPFLAGS_value=
ac_cv_env_CPP_set=
ac_cv_env_CPP_value=
ac_cv_env_LDFLAGS_set=
ac_cv_env_LDFLAGS_value=
ac_cv_env_build_alias_set=
ac_cv_env_build_alias_value=
ac_cv_env_host_alias_set=set
ac_cv_env_host_alias_value=powerpc-linux
ac_cv_env_target_alias_set=
ac_cv_env_target_alias_value=
ac_cv_host=powerpc-unknown-linux-gnu
ac_cv_host_alias=powerpc-linux
ac_cv_prog_CC=powerpc-linux-gcc

## ----------------- ##
## Output variables. ##
## ----------------- ##

BUILD_CC=''
CC='powerpc-linux-gcc'
CFLAGS=''
CPP=''
CPPFLAGS=''
DEFS=''
ECHO_C=''
ECHO_N='-n'
ECHO_T=''
EGREP=''
EXEEXT=''
INSTALL_DATA=''
INSTALL_PROGRAM=''
INSTALL_SCRIPT=''
LD=''
LDFLAGS=''
LIBCURSES=''
LIBLZO=''
LIBOBJS=''
LIBS=''
LTLIBOBJS=''
NM=''
OBJCOPY=''
OBJEXT=''
PACKAGE_BUGREPORT='bug-grub@gnu.org'
PACKAGE_NAME='GRUB'
PACKAGE_STRING='GRUB 1.91'
PACKAGE_TARNAME='grub'
PACKAGE_VERSION='1.91'
PATH_SEPARATOR=':'
RUBY=''
SET_MAKE=''
SHELL='/bin/sh'
STRIP=''
YACC=''
ac_ct_CC=''
ac_ct_LD=''
ac_ct_NM=''
ac_ct_OBJCOPY=''
ac_ct_STRIP=''
bindir='${exec_prefix}/bin'
build='powerpc-apple-darwin8.3.0'
build_alias=''
build_cpu='powerpc'
build_os='darwin8.3.0'
build_vendor='apple'
datadir='${prefix}/share'
exec_prefix='NONE'
host='powerpc-unknown-linux-gnu'
host_alias='powerpc-linux'
host_cpu='powerpc'
host_os='linux-gnu'
host_vendor='ieee1275'
includedir='${prefix}/include'
infodir='${prefix}/info'
libdir='${exec_prefix}/lib'
libexecdir='${exec_prefix}/libexec'
localstatedir='${prefix}/var'
mandir='${prefix}/man'
oldincludedir='/usr/include'
prefix='NONE'
program_transform_name='s,x,x,'
sbindir='${exec_prefix}/sbin'
sharedstatedir='${prefix}/com'
sysconfdir='${prefix}/etc'
target_alias=''

## ----------- ##
## confdefs.h. ##
## ----------- ##

#define PACKAGE_BUGREPORT "bug-grub@gnu.org"
#define PACKAGE_NAME "GRUB"
#define PACKAGE_STRING "GRUB 1.91"
#define PACKAGE_TARNAME "grub"
#define PACKAGE_VERSION "1.91"

configure: exit 77


On Dec 8, 2005, at 2:14 PM, Marco Gerards wrote:

> Andrei Warkentin <andrey.warkentin@gmail.com> writes:
>
>> I understand (still had my mind on GRUB 1 :)) - then looks like two
>> GCC installations will be
>> required to construct GRUB2 on OS X - one to generate OS X-hosted
>> GRUB utilities (which will
>> be Mach-O files), and one to generate ELF files  that will be used in
>> the booting process.
>
> I think it would be possible to do both in one time.  Which parameters
> did you pass to configure?
>
> --
> Marco
>
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail-1--998416857
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=ISO-8859-1

<HTML><BODY style=3D"word-wrap: break-word; -khtml-nbsp-mode: space; =
-khtml-line-break: after-white-space; ">Hmm, I just tried =
./configure-ing.<DIV><BR class=3D"khtml-block-placeholder"></DIV><DIV>I =
have my powerpc-linux crosscompiler tools as powerpc-linux-{gcc, ld, ar, =
objcopy, etc}.=A0</DIV><DIV>It seems the configuration utility makes no =
distinction between compiler toolchain to make system utilities and =
compiler chain to make bootable executables.</DIV><DIV>Naturally, this =
being OS X, the powerpc-linux-gcc is a simple bootstrap compiler and =
cannot make "normal" executables (not that Linux PowerPC-ELF would be of =
any use on OS X).</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV><FONT =
class=3D"Apple-style-span" size=3D"3"><SPAN class=3D"Apple-style-span" =
style=3D"font-size: 13px;"><B>./configure --host powerpc-linux resulted =
in -</B></SPAN></FONT></DIV><DIV>configure: WARNING: If you wanted to =
set the --build type, don't use --host.</DIV><DIV>=A0 =A0 If a cross =
compiler is detected then cross compile mode will be =
used.</DIV><DIV>checking build system type... =
powerpc-apple-darwin8.3.0</DIV><DIV>checking host system type... =
powerpc-unknown-linux-gnu</DIV><DIV>checking for powerpc-linux-gcc... =
powerpc-linux-gcc</DIV><DIV>checking for C compiler default output file =
name... configure: error: C compiler cannot create =
executables</DIV><DIV>See `config.log' for more details.</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV><B>With config =
log:</B></DIV><DIV>hostname =3D Uruz.local</DIV><DIV>uname -m =3D Power =
Macintosh</DIV><DIV>uname -r =3D 8.3.0</DIV><DIV>uname -s =3D =
Darwin</DIV><DIV>uname -v =3D Darwin Kernel Version 8.3.0: Mon Oct=A0 3 =
20:04:04 PDT 2005; root:xnu-792.6.22.obj~2/RELEASE_PPC</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>/usr/bin/uname -p =3D =
powerpc</DIV><DIV>/bin/uname -X=A0 =A0=A0 =3D unknown</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>/bin/arch=A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =3D unknown</DIV><DIV>/usr/bin/arch -k=A0 =A0 =A0=A0 =3D =
unknown</DIV><DIV>/usr/convex/getsysinfo =3D unknown</DIV><DIV>hostinfo=A0=
 =A0 =A0 =A0 =A0 =A0 =A0=A0 =3D Mach kernel version:</DIV><DIV>=A0 =A0 =A0=
 =A0=A0 Darwin Kernel Version 8.3.0: Mon Oct=A0 3 20:04:04 PDT 2005; =
root:xnu-792.6.22.obj~2/RELEASE_PPC</DIV><DIV>Kernel configured for a =
single processor only.</DIV><DIV>1 processor is physically =
available.</DIV><DIV>Processor type: ppc7450 (PowerPC =
7450)</DIV><DIV>Processor active: 0</DIV><DIV>Primary memory available: =
512.00 megabytes</DIV><DIV>Default processor set: 58 tasks, 181 threads, =
1 processors</DIV><DIV>Load average: 1.73, Mach factor: =
0.45</DIV><DIV>/bin/machine=A0 =A0 =A0 =A0 =A0=A0 =3D =
unknown</DIV><DIV>/usr/bin/oslevel=A0 =A0 =A0=A0 =3D =
unknown</DIV><DIV>/bin/universe=A0 =A0 =A0 =A0 =A0 =3D =
unknown</DIV><DIV><BR class=3D"khtml-block-placeholder"></DIV><DIV>PATH: =
.</DIV><DIV>PATH: /sw/bin</DIV><DIV>PATH: /sw/sbin</DIV><DIV>PATH: =
/Users/andreywarkentin/crossdev/i686-linux/bin</DIV><DIV>PATH: =
/Users/andreywarkentin/crossdev/powerpc-linux/bin</DIV><DIV>PATH: =
/bin</DIV><DIV>PATH: /sbin</DIV><DIV>PATH: /usr/bin</DIV><DIV>PATH: =
/usr/sbin</DIV><DIV>PATH: /usr/X11R6/bin</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>## ----------- =
##</DIV><DIV>## Core tests. ##</DIV><DIV>## ----------- ##</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>configure:1348: checking =
build system type</DIV><DIV>configure:1366: result: =
powerpc-apple-darwin8.3.0</DIV><DIV>configure:1374: checking host system =
type</DIV><DIV>configure:1388: result: =
powerpc-unknown-linux-gnu</DIV><DIV>configure:1432: checking for =
powerpc-linux-gcc</DIV><DIV>configure:1448: found =
/Users/andreywarkentin/crossdev/powerpc-linux/bin/powerpc-linux-gcc</DIV><=
DIV>configure:1458: result: powerpc-linux-gcc</DIV><DIV>configure:1740: =
checking for C compiler version</DIV><DIV>configure:1743: =
powerpc-linux-gcc --version &lt;/dev/null =
&gt;&amp;5</DIV><DIV>powerpc-linux-gcc (GCC) 4.0.2</DIV><DIV>Copyright =
(C) 2005 Free Software Foundation, Inc.</DIV><DIV>This is free software; =
see the source for copying conditions.=A0 There is =
NO</DIV><DIV>warranty; not even for MERCHANTABILITY or FITNESS FOR A =
PARTICULAR PURPOSE.</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>configure:1746: $? =3D =
0</DIV><DIV>configure:1748: powerpc-linux-gcc -v &lt;/dev/null =
&gt;&amp;5</DIV><DIV>Using built-in specs.</DIV><DIV>Target: =
powerpc-linux</DIV><DIV>Configured with: ../gcc-4.0.2/configure =
--target=3Dpowerpc-linux =
--prefix=3D/Users/andreywarkentin/crossdev/powerpc-linux =
--disable-shared --disable-threads --enable-languages=3Dc,c++ =
--with-newlib</DIV><DIV>Thread model: single</DIV><DIV>gcc version =
4.0.2</DIV><DIV>configure:1751: $? =3D 0</DIV><DIV>configure:1753: =
powerpc-linux-gcc -V &lt;/dev/null =
&gt;&amp;5</DIV><DIV>powerpc-linux-gcc: '-V' option must have =
argument</DIV><DIV>configure:1756: $? =3D 1</DIV><DIV>configure:1779: =
checking for C compiler default output file =
name</DIV><DIV>configure:1782: powerpc-linux-gcc=A0 =A0 conftest.c=A0 =
&gt;&amp;5</DIV><DIV>/Users/andreywarkentin/crossdev/powerpc-linux/lib/gcc=
/powerpc-linux/4.0.2/../../../../powerpc-linux/bin/ld: crt1.o: No such =
file: No such file or directory</DIV><DIV>collect2: ld returned 1 exit =
status</DIV><DIV>configure:1785: $? =3D 1</DIV><DIV>configure: failed =
program was:</DIV><DIV>| /* confdefs.h.=A0 */</DIV><DIV>| </DIV><DIV>| =
#define PACKAGE_NAME "GRUB"</DIV><DIV>| #define PACKAGE_TARNAME =
"grub"</DIV><DIV>| #define PACKAGE_VERSION "1.91"</DIV><DIV>| #define =
PACKAGE_STRING "GRUB 1.91"</DIV><DIV>| #define PACKAGE_BUGREPORT "<A =
href=3D"mailto:bug-grub@gnu.org">bug-grub@gnu.org</A>"</DIV><DIV>| /* =
end confdefs.h.=A0 */</DIV><DIV>| </DIV><DIV>| int</DIV><DIV>| main =
()</DIV><DIV>| {</DIV><DIV>| </DIV><DIV>|=A0=A0 ;</DIV><DIV>|=A0=A0 =
return 0;</DIV><DIV>| }</DIV><DIV>configure:1824: error: C compiler =
cannot create executables</DIV><DIV>See `config.log' for more =
details.</DIV><DIV><BR class=3D"khtml-block-placeholder"></DIV><DIV>## =
---------------- ##</DIV><DIV>## Cache variables. ##</DIV><DIV>## =
---------------- ##</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>ac_cv_build=3Dpowerpc-apple-d=
arwin8.3.0</DIV><DIV>ac_cv_build_alias=3Dpowerpc-apple-darwin8.3.0</DIV><D=
IV>ac_cv_env_CC_set=3D</DIV><DIV>ac_cv_env_CC_value=3D</DIV><DIV>ac_cv_env=
_CFLAGS_set=3D</DIV><DIV>ac_cv_env_CFLAGS_value=3D</DIV><DIV>ac_cv_env_CPP=
FLAGS_set=3D</DIV><DIV>ac_cv_env_CPPFLAGS_value=3D</DIV><DIV>ac_cv_env_CPP=
_set=3D</DIV><DIV>ac_cv_env_CPP_value=3D</DIV><DIV>ac_cv_env_LDFLAGS_set=3D=
</DIV><DIV>ac_cv_env_LDFLAGS_value=3D</DIV><DIV>ac_cv_env_build_alias_set=3D=
</DIV><DIV>ac_cv_env_build_alias_value=3D</DIV><DIV>ac_cv_env_host_alias_s=
et=3Dset</DIV><DIV>ac_cv_env_host_alias_value=3Dpowerpc-linux</DIV><DIV>ac=
_cv_env_target_alias_set=3D</DIV><DIV>ac_cv_env_target_alias_value=3D</DIV=
><DIV>ac_cv_host=3Dpowerpc-unknown-linux-gnu</DIV><DIV>ac_cv_host_alias=3D=
powerpc-linux</DIV><DIV>ac_cv_prog_CC=3Dpowerpc-linux-gcc</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>## ----------------- =
##</DIV><DIV>## Output variables. ##</DIV><DIV>## ----------------- =
##</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>BUILD_CC=3D''</DIV><DIV>CC=3D=
'powerpc-linux-gcc'</DIV><DIV>CFLAGS=3D''</DIV><DIV>CPP=3D''</DIV><DIV>CPP=
FLAGS=3D''</DIV><DIV>DEFS=3D''</DIV><DIV>ECHO_C=3D''</DIV><DIV>ECHO_N=3D'-=
n'</DIV><DIV>ECHO_T=3D''</DIV><DIV>EGREP=3D''</DIV><DIV>EXEEXT=3D''</DIV><=
DIV>INSTALL_DATA=3D''</DIV><DIV>INSTALL_PROGRAM=3D''</DIV><DIV>INSTALL_SCR=
IPT=3D''</DIV><DIV>LD=3D''</DIV><DIV>LDFLAGS=3D''</DIV><DIV>LIBCURSES=3D''=
</DIV><DIV>LIBLZO=3D''</DIV><DIV>LIBOBJS=3D''</DIV><DIV>LIBS=3D''</DIV><DI=
V>LTLIBOBJS=3D''</DIV><DIV>NM=3D''</DIV><DIV>OBJCOPY=3D''</DIV><DIV>OBJEXT=
=3D''</DIV><DIV>PACKAGE_BUGREPORT=3D'<A =
href=3D"mailto:bug-grub@gnu.org">bug-grub@gnu.org</A>'</DIV><DIV>PACKAGE_N=
AME=3D'GRUB'</DIV><DIV>PACKAGE_STRING=3D'GRUB =
1.91'</DIV><DIV>PACKAGE_TARNAME=3D'grub'</DIV><DIV>PACKAGE_VERSION=3D'1.91=
'</DIV><DIV>PATH_SEPARATOR=3D':'</DIV><DIV>RUBY=3D''</DIV><DIV>SET_MAKE=3D=
''</DIV><DIV>SHELL=3D'/bin/sh'</DIV><DIV>STRIP=3D''</DIV><DIV>YACC=3D''</D=
IV><DIV>ac_ct_CC=3D''</DIV><DIV>ac_ct_LD=3D''</DIV><DIV>ac_ct_NM=3D''</DIV=
><DIV>ac_ct_OBJCOPY=3D''</DIV><DIV>ac_ct_STRIP=3D''</DIV><DIV>bindir=3D'${=
exec_prefix}/bin'</DIV><DIV>build=3D'powerpc-apple-darwin8.3.0'</DIV><DIV>=
build_alias=3D''</DIV><DIV>build_cpu=3D'powerpc'</DIV><DIV>build_os=3D'dar=
win8.3.0'</DIV><DIV>build_vendor=3D'apple'</DIV><DIV>datadir=3D'${prefix}/=
share'</DIV><DIV>exec_prefix=3D'NONE'</DIV><DIV>host=3D'powerpc-unknown-li=
nux-gnu'</DIV><DIV>host_alias=3D'powerpc-linux'</DIV><DIV>host_cpu=3D'powe=
rpc'</DIV><DIV>host_os=3D'linux-gnu'</DIV><DIV>host_vendor=3D'ieee1275'</D=
IV><DIV>includedir=3D'${prefix}/include'</DIV><DIV>infodir=3D'${prefix}/in=
fo'</DIV><DIV>libdir=3D'${exec_prefix}/lib'</DIV><DIV>libexecdir=3D'${exec=
_prefix}/libexec'</DIV><DIV>localstatedir=3D'${prefix}/var'</DIV><DIV>mand=
ir=3D'${prefix}/man'</DIV><DIV>oldincludedir=3D'/usr/include'</DIV><DIV>pr=
efix=3D'NONE'</DIV><DIV>program_transform_name=3D's,x,x,'</DIV><DIV>sbindi=
r=3D'${exec_prefix}/sbin'</DIV><DIV>sharedstatedir=3D'${prefix}/com'</DIV>=
<DIV>sysconfdir=3D'${prefix}/etc'</DIV><DIV>target_alias=3D''</DIV><DIV><B=
R class=3D"khtml-block-placeholder"></DIV><DIV>## ----------- =
##</DIV><DIV>## confdefs.h. ##</DIV><DIV>## ----------- ##</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>#define PACKAGE_BUGREPORT =
"<A =
href=3D"mailto:bug-grub@gnu.org">bug-grub@gnu.org</A>"</DIV><DIV>#define =
PACKAGE_NAME "GRUB"</DIV><DIV>#define PACKAGE_STRING "GRUB =
1.91"</DIV><DIV>#define PACKAGE_TARNAME "grub"</DIV><DIV>#define =
PACKAGE_VERSION "1.91"</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>configure: exit =
77</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV><BR><DIV><DIV>On Dec 8, =
2005, at 2:14 PM, Marco Gerards wrote:</DIV><BR =
class=3D"Apple-interchange-newline"><BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Andrei Warkentin &lt;<A =
href=3D"mailto:andrey.warkentin@gmail.com">andrey.warkentin@gmail.com</A>&=
gt; writes:</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV> =
<BLOCKQUOTE type=3D"cite"><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">I understand (still had my =
mind on GRUB 1 :)) - then looks like two</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">GCC =
installations will be</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">required to construct GRUB2 =
on OS X - one to generate OS X-hosted</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">GRUB =
utilities (which will</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">be Mach-O files), and one =
to generate ELF files<SPAN class=3D"Apple-converted-space">=A0 =
</SPAN>that will be used in</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">the booting =
process.</DIV> </BLOCKQUOTE><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; min-height: 14px; =
"><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">I think it would be possible to =
do both in one time.<SPAN class=3D"Apple-converted-space">=A0 =
</SPAN>Which parameters</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">did you pass =
to configure?</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">--</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">Marco</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">_______________________________________________</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Grub-devel mailing list</DIV><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; "><A =
href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; "><A =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu=
.org/mailman/listinfo/grub-devel</A></DIV> =
</BLOCKQUOTE></DIV><BR></DIV></BODY></HTML>=

--Apple-Mail-1--998416857--


