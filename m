Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RzujW-0000rI-01
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 13:46:38 -0500
Received: from eggs.gnu.org ([140.186.70.92]:40817)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RzujO-0000rC-LH
	for grub-devel@gnu.org; Tue, 21 Feb 2012 13:46:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RzujM-00035g-Sc
	for grub-devel@gnu.org; Tue, 21 Feb 2012 13:46:30 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:55778
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RzujM-00035W-Ms
	for grub-devel@gnu.org; Tue, 21 Feb 2012 13:46:28 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id C3D021269; Tue, 21 Feb 2012 13:46:27 -0500 (EST)
Date: Tue, 21 Feb 2012 13:46:27 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120221184627.GK27742@caffeine.csclub.uwaterloo.ca>
References: <4F43C25C.2040106@gmail.com>
	<20120221161943.GI27742@caffeine.csclub.uwaterloo.ca>
	<4F43CFD0.3010703@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <4F43CFD0.3010703@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Tue, 21 Feb 2012 18:46:37 -0000

On Tue, Feb 21, 2012 at 06:09:36PM +0100, Vladimir '=CF=86-coder/phcoder' S=
erbinenko wrote:
> Try attached patch
>=20
>=20
> --=20
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>=20

> =3D=3D=3D modified file 'grub-core/kern/list.c'
> --- grub-core/kern/list.c	2012-02-12 02:52:17 +0000
> +++ grub-core/kern/list.c	2012-02-12 02:52:48 +0000
> @@ -32,3 +32,24 @@
> =20
>    return NULL;
>  }
> +
> +void
> +grub_list_push (grub_list_t *head, grub_list_t item)
> +{
> +  item->prev =3D head;
> +  if (*head)
> +    (*head)->prev =3D &item->next;
> +  item->next =3D *head;
> +  *head =3D item;
> +}
> +
> +void
> +grub_list_remove (grub_list_t item)
> +{
> +  if (item->prev)
> +    *item->prev =3D item->next;
> +  if (item->next)
> +    item->next->prev =3D item->prev;
> +  item->next =3D 0;
> +  item->prev =3D 0;
> +}
>=20
> =3D=3D=3D modified file 'include/grub/list.h'
> --- include/grub/list.h	2012-02-12 02:52:17 +0000
> +++ include/grub/list.h	2012-02-12 02:53:20 +0000
> @@ -31,26 +31,8 @@
>  };
>  typedef struct grub_list *grub_list_t;
> =20
> -static inline void
> -grub_list_push (grub_list_t *head, grub_list_t item)
> -{
> -  item->prev =3D head;
> -  if (*head)
> -    (*head)->prev =3D &item->next;
> -  item->next =3D *head;
> -  *head =3D item;
> -}
> -
> -static inline void
> -grub_list_remove (grub_list_t item)
> -{
> -  if (item->prev)
> -    *item->prev =3D item->next;
> -  if (item->next)
> -    item->next->prev =3D item->prev;
> -  item->next =3D 0;
> -  item->prev =3D 0;
> -}
> +void EXPORT_FUNC(grub_list_push) (grub_list_t *head, grub_list_t item);
> +void EXPORT_FUNC(grub_list_remove) (grub_list_t item);
> =20
>  #define FOR_LIST_ELEMENTS(var, list) for ((var) =3D (list); (var); (var)=
 =3D (var)->next)
> =20

That actually seems to have done it.  I am still trying to wrap my head
around why that made a difference since it appears to be identical code
moved somewhere else.  It isn't inlined anymore, but should that make
a big difference?

Only 509 warnings left (down from 5000 or so).

Any patches for:

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/lib/pbkdf2.c\" -I. -I../.. -I. -
I../.. -I../../include -I./include  -I./grub-core/gnulib -I../../grub-core/=
gnulib                -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaratio=
n -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-=
bounds -Wattributes -Wbuiltin-macro-redefined=20
-Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -W=
deprecated -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero =
-Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-ex=
tra-args -Wformat-security -Wformat-y2k -Wigno
red-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -W=
init-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -=
Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-=
format-attribute -Wmissing-noreturn -Wmudflap=20
-Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wp=
ointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow =
-Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-nand -Wt=
rigraphs  -Wtype-limits -Wundef -Wuninitialize
d -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-=
label -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable =
-Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declara=
tions -Wmissing-parameter-type  -Wmissing-prot
otypes -Wnested-externs -Wstrict-prototypes -Wpointer-sign  -Wno-undef -Wno=
-sign-compare -Wno-unused -Wno-unused-parameter -Wno-redundant-decls -Wno-u=
nreachable-code -Wno-conversion -Wno-old-style-definition                -c=
 -o grub-core/lib/libgrubkern_a-pbkdf2.o `test
 -f 'grub-core/lib/pbkdf2.c' || echo '../../'`grub-core/lib/pbkdf2.c
=2E./../grub-core/lib/pbkdf2.c: In function 'grub_crypto_pbkdf2':
=2E./../grub-core/lib/pbkdf2.c:77: warning: cannot optimize possibly infini=
te loops
=2E./../grub-core/lib/pbkdf2.c:73: warning: cannot optimize possibly infini=
te loops

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/disk/ldm.c\" -I. -I../.. -I. -I../.. -I../../in=
clude -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib           =
     -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-def=
inition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattribut=
es -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wc=
omment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisable=
d-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wfo=
rmat-contains-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wigno=
red-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -W=
init-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -=
Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-=
format-attribute -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverf=
low -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-to-int=
-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wstack-protec=
tor -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wund=
ef -Wuninitialized -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-f=
unction -Wunused-label -Wunused-parameter -Wunused-result -Wunused-value  -=
Wunused-variable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings =
-Wmissing-declarations -Wmissing-parameter-type  -Wmissing-prototypes -Wnes=
ted-externs -Wstrict-prototypes -Wpointer-sign  -Wno-undef -Wno-sign-compar=
e -Wno-unused -Wno-unused-parameter -Wno-redundant-decls -Wno-unreachable-c=
ode -Wno-conversion -Wno-old-style-definition                -c -o grub-cor=
e/disk/libgrubkern_a-ldm.o `test -f 'grub-core/disk/ldm.c' || echo '../../'=
`grub-core/disk/ldm.c
=2E./../grub-core/disk/ldm.c: In function 'grub_util_get_ldm':
=2E./../grub-core/disk/ldm.c:834: warning: 'res' may be used uninitialized =
in this function

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/commands/testload.c\" -I. -I../.. -I. -I../.. -=
I../../include -I./include  -I../../grub-core/lib/minilzo -I../../grub-core=
/lib/xzembed -DMINILZO_HAVE_CONFIG_H                -g -Wall -O2 -Wall -W -=
Wshadow -Wold-style-declaration -Wold-style-definition -Wpointer-arith -Wun=
def -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined=
 -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -=
Wdeprecated -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero=
 -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-e=
xtra-args -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -W=
implicit-function-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-c=
ast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing=
-braces -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-n=
oreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat=
 -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequen=
ce-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswit=
ch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown=
-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunu=
sed-parameter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-=
macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wmis=
sing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototy=
pes -Wpointer-sign  -fno-builtin -Wno-undef                -c -o grub-core/=
commands/libgrubmods_a-testload.o `test -f 'grub-core/commands/testload.c' =
|| echo '../../'`grub-core/commands/testload.c
=2E./../grub-core/commands/testload.c: In function 'grub_cmd_testload':
=2E./../grub-core/commands/testload.c:99: warning: cannot optimize loop, th=
e loop counter may overflow
=2E./../grub-core/commands/testload.c:80: warning: cannot optimize loop, th=
e loop counter may overflow

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/fs/affs.c\" -I. -I../.. -I. -I../.. -I../../inc=
lude -I./include  -I../../grub-core/lib/minilzo -I../../grub-core/lib/xzemb=
ed -DMINILZO_HAVE_CONFIG_H                -g -Wall -O2 -Wall -W -Wshadow -W=
old-style-declaration -Wold-style-definition -Wpointer-arith -Wundef -Wextr=
a -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-al=
ign -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecate=
d -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-b=
ody -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args =
-Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-f=
unction-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winva=
lid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -W=
missing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn -W=
mudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparenth=
eses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -=
Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-=
nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas -=
Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-parame=
ter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macros -Wv=
olatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-param=
eter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -Wpoin=
ter-sign  -fno-builtin -Wno-undef                -c -o grub-core/fs/libgrub=
mods_a-affs.o `test -f 'grub-core/fs/affs.c' || echo '../../'`grub-core/fs/=
affs.c
=2E./../grub-core/fs/affs.c: In function 'grub_affs_read_block':
=2E./../grub-core/fs/affs.c:146: warning: cannot optimize possibly infinite=
 loops

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/fs/cpio_be.c\" -I. -I../.. -I. -I../.. -I../../=
include -I./include  -I../../grub-core/lib/minilzo -I../../grub-core/lib/xz=
embed -DMINILZO_HAVE_CONFIG_H                -g -Wall -O2 -Wall -W -Wshadow=
 -Wold-style-declaration -Wold-style-definition -Wpointer-arith -Wundef -We=
xtra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast=
-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprec=
ated -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempt=
y-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-ar=
gs -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplici=
t-function-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Wi=
nvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces=
 -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn=
 -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wpare=
ntheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-poin=
t -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -Wsy=
nc-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragma=
s -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-par=
ameter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macros =
-Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-pa=
rameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -Wp=
ointer-sign  -fno-builtin -Wno-undef                -c -o grub-core/fs/libg=
rubmods_a-cpio_be.o `test -f 'grub-core/fs/cpio_be.c' || echo '../../'`grub=
-core/fs/cpio_be.c
In file included from ../../grub-core/fs/cpio_be.c:2:
=2E./../grub-core/fs/cpio.c: In function 'grub_cpio_find_file':
=2E./../grub-core/fs/cpio.c:187: warning: will never be executed
=2E./../grub-core/fs/cpio.c:187: warning: will never be executed
=2E./../grub-core/fs/cpio.c:187: warning: will never be executed
=2E./../grub-core/fs/cpio.c:187: warning: will never be executed

and many more.

I can include a complete build log again if you want.

--=20
Len Sorensen

