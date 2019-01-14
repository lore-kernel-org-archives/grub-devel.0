Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gj083-0001t1-4Q
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2019 06:10:03 -0500
Received: from eggs.gnu.org ([209.51.188.92]:34442)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gj07y-0001o9-Oe
	for grub-devel@gnu.org; Mon, 14 Jan 2019 06:10:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gj07w-0005PT-U5
	for grub-devel@gnu.org; Mon, 14 Jan 2019 06:09:58 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:33452)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gj07w-0005Gy-Am
	for grub-devel@gnu.org; Mon, 14 Jan 2019 06:09:56 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36240 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000900AbfANLJu (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 14 Jan 2019 12:09:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 14 Jan 2019 12:09:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Matthew Garrett <mjg59@google.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH V3 3/3] verifiers: Add TPM documentation
Message-ID: <20190114110947.aenzy6ty52qwwcxc@tomti.i.net-space.pl>
References: <20181129192810.190769-1-matthewgarrett@google.com>
	<20181129192810.190769-3-matthewgarrett@google.com>
	<20181203144817.hafb5w6vsxjq2x77@tomti.i.net-space.pl>
	<20181212143125.y6gi64xlk536apjy@tomti.i.net-space.pl>
	<CACdnJutGxeQS2CshPVzi49skK0yQqrQSEoYHS30ws8DaGvnbNA@mail.gmail.com>
	<20181217144720.kfwegp2jyqt5w5nb@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20181217144720.kfwegp2jyqt5w5nb@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Mon, 14 Jan 2019 11:10:00 -0000

On Mon, Dec 17, 2018 at 03:47:20PM +0100, Daniel Kiper wrote:
> On Wed, Dec 12, 2018 at 09:57:48AM -0800, Matthew Garrett wrote:
> > On Wed, Dec 12, 2018 at 6:31 AM Daniel Kiper <dkiper@net-space.pl> wrot=
e:
> > >
> > > On Mon, Dec 03, 2018 at 03:48:17PM +0100, Daniel Kiper wrote:
> > > > On Thu, Nov 29, 2018 at 11:28:10AM -0800, Matthew Garrett wrote:
> > > > > Describe the behaviour of grub when the TPM module is in use.
> > > > >
> > > > > Signed-off-by: Matthew Garrett <mjg59@google.com>
> > > >
> > > > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> > > >
> > > > If there are no objections I will apply the patch series in a week =
or so.
> > >
> > > Pushed. However, I have had to change "enable =3D efi;" to "enable =
=3D x86_64_efi;"
> > > in grub-core/Makefile.core.def. Otherwise ARM EFI builds would be bro=
ken.
> > > I hope that this is not a problem for you.
> >
> > Hmm, this should have been architecture independent - what was the
> > failure? I can send a followup patch to fix that up.
>
> Please see below. As you can see all non x86_64 EFI builds fail. Failures=
 look the same.
>
> *************************************************************************=
*****
>
> ./configure --target=3Daarch64-linux-gnu --with-platform=3Defi --enable-g=
rub-mkfont --prefix=3D"`pwd`/grub-dist"
>
> [...]
>
> aarch64-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I..  -Wall -W  -DGRUB_MACHINE_=
EFI=3D1 -DGRUB_MACHINE=3DARM64_EFI -nostdinc -isystem /usr/lib/gcc-cross/aa=
rch64-linux-gnu/6/include -I../include -I../include -DGRUB_FILE=3D\"command=
s/efi/tpm.c\" -I. -I. -I.. -I.. -I../include -I../include -I../grub-core/li=
b/libgcrypt-grub/src/    -D_FILE_OFFSET_BITS=3D64 -Os -Wall -W -Wshadow -Wp=
ointer-arith -Wundef -Wchar-subscripts -Wcomment -Wdeprecated-declarations =
-Wdisabled-optimization -Wdiv-by-zero -Wfloat-equal -Wformat-extra-args -Wf=
ormat-security -Wformat-y2k -Wimplicit -Wimplicit-function-declaration -Wim=
plicit-int -Wmain -Wmissing-braces -Wmissing-format-attribute -Wmultichar -=
Wparentheses -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wswitc=
h -Wtrigraphs -Wunknown-pragmas -Wunused -Wunused-function -Wunused-label -=
Wunused-parameter -Wunused-value  -Wunused-variable -Wwrite-strings -Wneste=
d-externs -Wstrict-prototypes -g -Wredundant-decls -Wmissing-prototypes -Wm=
issing-declarations -Wcast-align  -Wextra -Wattributes -Wendif-labels -Wini=
t-self -Wint-to-pointer-cast -Winvalid-pch -Wmissing-field-initializers -Wn=
onnull -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-=
macros -Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs -Wmiss=
ing-prototypes -Wmissing-declarations -Wformat=3D2 -freg-struct-return -mge=
neral-regs-only -fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables -fno-un=
wind-tables -Qn -fno-PIE -fno-pie -fno-stack-protector -Wtrampolines -Werro=
r -mcmodel=3Dlarge  -ffreestanding   -MT commands/efi/tpm_module-tpm.o -MD =
-MP -MF commands/efi/.deps-core/tpm_module-tpm.Tpo -c -o commands/efi/tpm_m=
odule-tpm.o `test -f 'commands/efi/tpm.c' || echo './'`commands/efi/tpm.c
> In file included from commands/efi/tpm.c:23:0:
> commands/efi/tpm.c: In function =E2=80=98grub_tpm1_log_event=E2=80=99:
> commands/efi/tpm.c:248:52: error: passing argument 2 of =E2=80=98tpm->log=
_extend_event=E2=80=99 makes integer from pointer without a cast [-Werror=
=3Dint-conversion]
>    status =3D efi_call_7 (tpm->log_extend_event, tpm, buf, (grub_uint64_t=
) size,
>                                                     ^
> ../include/grub/efi/api.h:1698:55: note: in definition of macro =E2=80=98=
efi_call_7=E2=80=99
>  #define efi_call_7(func, a, b, c, d, e, f, g) func(a, b, c, d, e, f, g)
>                                                        ^
> commands/efi/tpm.c:248:52: note: expected =E2=80=98grub_efi_physical_addr=
ess_t {aka long unsigned int}=E2=80=99 but argument is of type =E2=80=98uns=
igned char *=E2=80=99
>    status =3D efi_call_7 (tpm->log_extend_event, tpm, buf, (grub_uint64_t=
) size,
>                                                     ^
> ../include/grub/efi/api.h:1698:55: note: in definition of macro =E2=80=98=
efi_call_7=E2=80=99
>  #define efi_call_7(func, a, b, c, d, e, f, g) func(a, b, c, d, e, f, g)
>                                                        ^
> commands/efi/tpm.c: In function =E2=80=98grub_tpm2_log_event=E2=80=99:
> commands/efi/tpm.c:298:60: error: passing argument 3 of =E2=80=98tpm->has=
h_log_extend_event=E2=80=99 from incompatible pointer type [-Werror=3Dincom=
patible-pointer-types]
>    status =3D efi_call_5 (tpm->hash_log_extend_event, tpm, 0, buf,
>                                                             ^
> ../include/grub/efi/api.h:1696:52: note: in definition of macro =E2=80=98=
efi_call_5=E2=80=99
>  #define efi_call_5(func, a, b, c, d, e) func(a, b, c, d, e)
>                                                     ^
> commands/efi/tpm.c:298:60: note: expected =E2=80=98grub_efi_physical_addr=
ess_t * {aka long unsigned int *}=E2=80=99 but argument is of type  unsigne=
d char *=E2=80=99
>    status =3D efi_call_5 (tpm->hash_log_extend_event, tpm, 0, buf,
>                                                             ^
> ../include/grub/efi/api.h:1696:52: note: in definition of macro =E2=80=98=
efi_call_5=E2=80=99
>  #define efi_call_5(func, a, b, c, d, e) func(a, b, c, d, e)
>                                                     ^
> cc1: all warnings being treated as errors
>
> *************************************************************************=
*****
>
> ./configure --target=3Darm-linux-gnueabihf --with-platform=3Defi --enable=
-grub-mkfont --prefix=3D"`pwd`/grub-dist"
>
> [...]
>
> arm-linux-gnueabihf-gcc -DHAVE_CONFIG_H -I. -I..  -Wall -W  -DGRUB_MACHIN=
E_EFI=3D1 -DGRUB_MACHINE=3DARM_EFI -nostdinc -isystem /usr/lib/gcc-cross/ar=
m-linux-gnueabihf/6/include -I../include -I../include -DGRUB_FILE=3D\"comma=
nds/efi/tpm.c\" -I. -I. -I.. -I.. -I../include -I../include -I../grub-core/=
lib/libgcrypt-grub/src/    -D_FILE_OFFSET_BITS=3D64 -Os -Wall -W -Wshadow -=
Wpointer-arith -Wundef -Wchar-subscripts -Wcomment -Wdeprecated-declaration=
s -Wdisabled-optimization -Wdiv-by-zero -Wfloat-equal -Wformat-extra-args -=
Wformat-security -Wformat-y2k -Wimplicit -Wimplicit-function-declaration -W=
implicit-int -Wmain -Wmissing-braces -Wmissing-format-attribute -Wmultichar=
 -Wparentheses -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wswi=
tch -Wtrigraphs -Wunknown-pragmas -Wunused -Wunused-function -Wunused-label=
 -Wunused-parameter -Wunused-value  -Wunused-variable -Wwrite-strings -Wnes=
ted-externs -Wstrict-prototypes -g -Wredundant-decls -Wmissing-prototypes -=
Wmissing-declarations -Wcast-align  -Wextra -Wattributes -Wendif-labels -Wi=
nit-self -Wint-to-pointer-cast -Winvalid-pch -Wmissing-field-initializers -=
Wnonnull -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadi=
c-macros -Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs -Wmi=
ssing-prototypes -Wmissing-declarations -Wformat=3D2 -freg-struct-return -m=
soft-float -fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables -fno-unwind-=
tables -mthumb-interwork -Qn -fno-PIE -fno-pie -fno-stack-protector -mno-un=
aligned-access -Wtrampolines -Werror   -ffreestanding   -MT commands/efi/tp=
m_module-tpm.o -MD -MP -MF commands/efi/.deps-core/tpm_module-tpm.Tpo -c -o=
 commands/efi/tpm_module-tpm.o `test -f 'commands/efi/tpm.c' || echo './'`c=
ommands/efi/tpm.c
> In file included from commands/efi/tpm.c:23:0:
> commands/efi/tpm.c: In function =E2=80=98grub_tpm1_log_event=E2=80=99:
> commands/efi/tpm.c:248:52: error: passing argument 2 of =E2=80=98tpm->log=
_extend_event=E2=80=99 makes integer from pointer without a cast [-Werror=
=3Dint-conversion]
>    status =3D efi_call_7 (tpm->log_extend_event, tpm, buf, (grub_uint64_t=
) size,
>                                                     ^
> ../include/grub/efi/api.h:1698:55: note: in definition of macro =E2=80=98=
efi_call_7=E2=80=99
>  #define efi_call_7(func, a, b, c, d, e, f, g) func(a, b, c, d, e, f, g)
>                                                        ^
> commands/efi/tpm.c:248:52: note: expected =E2=80=98grub_efi_physical_addr=
ess_t {aka long long unsigned int}=E2=80=99 but argument is of type =E2=80=
=98unsigned char *=E2=80=99
>    status =3D efi_call_7 (tpm->log_extend_event, tpm, buf, (grub_uint64_t=
) size,
>                                                     ^
> ../include/grub/efi/api.h:1698:55: note: in definition of macro =E2=80=98=
efi_call_7=E2=80=99
>  #define efi_call_7(func, a, b, c, d, e, f, g) func(a, b, c, d, e, f, g)
>                                                        ^
> commands/efi/tpm.c: In function =E2=80=98grub_tpm2_log_event=E2=80=99:
> commands/efi/tpm.c:298:60: error: passing argument 3 of =E2=80=98tpm->has=
h_log_extend_event=E2=80=99 from incompatible pointer type [-Werror=3Dincom=
patible-pointer-types]
>    status =3D efi_call_5 (tpm->hash_log_extend_event, tpm, 0, buf,
>                                                             ^
> ../include/grub/efi/api.h:1696:52: note: in definition of macro =E2=80=98=
efi_call_5=E2=80=99
>  #define efi_call_5(func, a, b, c, d, e) func(a, b, c, d, e)
>                                                     ^
> commands/efi/tpm.c:298:60: note: expected =E2=80=98grub_efi_physical_addr=
ess_t * {aka long long unsigned int *}=E2=80=99 but argument is of type =E2=
=80=98unsigned char *=E2=80=99
>    status =3D efi_call_5 (tpm->hash_log_extend_event, tpm, 0, buf,
>                                                             ^
> ../include/grub/efi/api.h:1696:52: note: in definition of macro =E2=80=98=
efi_call_5=E2=80=99
>  #define efi_call_5(func, a, b, c, d, e) func(a, b, c, d, e)
>                                                     ^
> cc1: all warnings being treated as errors
>
> *************************************************************************=
*****
>
> ./configure --target=3Di386 --with-platform=3Defi --enable-grub-mkfont --=
prefix=3D"`pwd`/grub-dist"
>
> [...]
>
> gcc -DHAVE_CONFIG_H -I. -I..  -Wall -W  -DGRUB_MACHINE_EFI=3D1 -DGRUB_MAC=
HINE=3DI386_EFI -m32 -nostdinc -isystem /usr/lib/gcc/x86_64-linux-gnu/6/inc=
lude -I../include -I../include -DGRUB_FILE=3D\"commands/efi/tpm.c\" -I. -I.=
 -I.. -I.. -I../include -I../include -I../grub-core/lib/libgcrypt-grub/src/=
    -D_FILE_OFFSET_BITS=3D64 -Os -Wall -W -Wshadow -Wpointer-arith -Wundef =
-Wchar-subscripts -Wcomment -Wdeprecated-declarations -Wdisabled-optimizati=
on -Wdiv-by-zero -Wfloat-equal -Wformat-extra-args -Wformat-security -Wform=
at-y2k -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wmain -Wm=
issing-braces -Wmissing-format-attribute -Wmultichar -Wparentheses -Wreturn=
-type -Wsequence-point -Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunkno=
wn-pragmas -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wu=
nused-value  -Wunused-variable -Wwrite-strings -Wnested-externs -Wstrict-pr=
ototypes -g -Wredundant-decls -Wmissing-prototypes -Wmissing-declarations  =
-Wextra -Wattributes -Wendif-labels -Winit-self -Wint-to-pointer-cast -Winv=
alid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla -Wpointer-=
to-int-cast -Wstrict-aliasing -Wvariadic-macros -Wvolatile-register-var -Wp=
ointer-sign -Wmissing-include-dirs -Wmissing-prototypes -Wmissing-declarati=
ons -Wformat=3D2 -march=3Di386 -m32 -falign-jumps=3D1 -falign-loops=3D1 -fa=
lign-functions=3D1 -freg-struct-return -mno-mmx -mno-sse -mno-sse2 -mno-sse=
3 -mno-3dnow -msoft-float -fno-dwarf2-cfi-asm -mno-stack-arg-probe -fno-asy=
nchronous-unwind-tables -fno-unwind-tables -Qn -fno-PIE -fno-pie -fno-stack=
-protector -Wtrampolines -Werror   -ffreestanding   -MT commands/efi/tpm_mo=
dule-tpm.o -MD -MP -MF commands/efi/.deps-core/tpm_module-tpm.Tpo -c -o com=
mands/efi/tpm_module-tpm.o `test -f 'commands/efi/tpm.c' || echo './'`comma=
nds/efi/tpm.c
> In file included from commands/efi/tpm.c:23:0:
> commands/efi/tpm.c: In function =E2=80=98grub_tpm1_log_event=E2=80=99:
> commands/efi/tpm.c:248:52: error: passing argument 2 of =E2=80=98tpm->log=
_extend_event=E2=80=99 makes integer from pointer without a cast [-Werror=
=3Dint-conversion]
>    status =3D efi_call_7 (tpm->log_extend_event, tpm, buf, (grub_uint64_t=
) size,
>                                                     ^
> ../include/grub/efi/api.h:1698:55: note: in definition of macro =E2=80=98=
efi_call_7=E2=80=99
>  #define efi_call_7(func, a, b, c, d, e, f, g) func(a, b, c, d, e, f, g)
>                                                        ^
> commands/efi/tpm.c:248:52: note: expected =E2=80=98grub_efi_physical_addr=
ess_t {aka long long unsigned int}=E2=80=99 but argument is of type =E2=80=
=98unsigned char *=E2=80=99
>    status =3D efi_call_7 (tpm->log_extend_event, tpm, buf, (grub_uint64_t=
) size,
>                                                     ^
> ../include/grub/efi/api.h:1698:55: note: in definition of macro =E2=80=98=
efi_call_7=E2=80=99
>  #define efi_call_7(func, a, b, c, d, e, f, g) func(a, b, c, d, e, f, g)
>                                                        ^
> commands/efi/tpm.c: In function =E2=80=98grub_tpm2_log_event=E2=80=99:
> commands/efi/tpm.c:298:60: error: passing argument 3 of =E2=80=98tpm->has=
h_log_extend_event=E2=80=99 from incompatible pointer type [-Werror=3Dincom=
patible-pointer-types]
>    status =3D efi_call_5 (tpm->hash_log_extend_event, tpm, 0, buf,
>                                                             ^
> ../include/grub/efi/api.h:1696:52: note: in definition of macro =E2=80=98=
efi_call_5=E2=80=99
>  #define efi_call_5(func, a, b, c, d, e) func(a, b, c, d, e)
>                                                     ^
> commands/efi/tpm.c:298:60: note: expected =E2=80=98grub_efi_physical_addr=
ess_t * {aka long long unsigned int *}=E2=80=99 but argument is of type =E2=
=80=98unsigned char *=E2=80=99
>    status =3D efi_call_5 (tpm->hash_log_extend_event, tpm, 0, buf,
>                                                             ^
> ../include/grub/efi/api.h:1696:52: note: in definition of macro =E2=80=98=
efi_call_5=E2=80=99
>  #define efi_call_5(func, a, b, c, d, e) func(a, b, c, d, e)
>                                                     ^
> cc1: all warnings being treated as errors
>
> *************************************************************************=
*****

Ping?

Daniel

