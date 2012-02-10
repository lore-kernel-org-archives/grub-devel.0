Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvvnC-0002kP-52
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 14:05:58 -0500
Received: from eggs.gnu.org ([140.186.70.92]:52848)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvvn8-0002gE-IE
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:05:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvvn7-000372-4H
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:05:54 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:57588
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvvn6-00036y-VR
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:05:53 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 3A67910C25; Fri, 10 Feb 2012 14:05:52 -0500 (EST)
Date: Fri, 10 Feb 2012 14:05:52 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120210190552.GG27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<4F344FEE.3060809@gmail.com>
	<20120210154531.GA27742@caffeine.csclub.uwaterloo.ca>
	<4F353FA2.7070504@gmail.com>
	<20120210181523.GC27742@caffeine.csclub.uwaterloo.ca>
	<4F35689F.40904@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F35689F.40904@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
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
X-List-Received-Date: Fri, 10 Feb 2012 19:05:55 -0000

On Fri, Feb 10, 2012 at 07:57:35PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 10.02.2012 19:15, Lennart Sorensen wrote:
> >On Fri, Feb 10, 2012 at 05:02:42PM +0100, Vladimir '=CF=86-coder/phcod=
er' Serbinenko wrote:
> >>Yes, those are annoying but important since otherwise GCC might
> >>misoptimise the code.
> >I will grab the latest code again and run the compiler and get the
> >exact message.
> >
> >>>Funny, the changelog says it was removed from powerpc about 3 weeks =
ago
> >>>by you:
> >>>
> >>>2012-01-18  Vladimir Serbinenko<phcoder@gmail.com>
> >>>
> >>>         * grub-core/kern/powerpc/dl.c (grub_arch_dl_get_tramp_got_s=
ize): Remove
> >>>         set but not used variable.
> >>Read again: I've just removed an unused variable.
> >Hmm I misread it.  You didn't remove grub_arch_dl_get_tramp_got_size,
> >just something in it.  I wonder why the linker can find
> >grub_arch_dl_get_tramp_got_size then.
> >
> >>>Actually removing powerpc from here builds successfully and grub
> >>>is booting the machine, so it seems to work without it.
> >>It results in memory corruption.
> >Where should grub_arch_dl_get_tramp_got_size come from?  The linker
> >whines about it.
> >
> >So here are errors and warnings I am seeing with a current checkout:
> >
> >gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include
> >-DGRUB_UTIL=3D1 -DGRUB_LIBDIR=3D\"/usr/lib/grub\"
> >-DLOCALEDIR=3D\"/usr/share/locale\"  -DGRUB_MACHINE_EMU=3D1
> >-DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D1
> >-DGRUB_FILE=3D\"util/getroot.c\" -I. -I../.. -I. -I../..
> >-I../../include -I./include  -I./grub-core/gnulib
> >-I../../grub-core/gnulib                -g -Wall -O2 -Wall -W
> >-Wshadow -Wold-style-declaration -Wold-style-definition
> >-Wpointer-arith -Wmissing-prototypes -Wundef -Wextra -Waddress
> >-Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align
> >-Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch
> >-Wdeprecated -Wdeprecated-declarations -Wdisabled-optimization
> >-Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal
> >-Wformat-contains-nul -Wformat-extra-args -Wformat-security
> >-Wformat-y2k -Wignored-qualifiers -Wimplicit
> >-Wimplicit-function-declaration -Wimplicit-int -Winit-self
> >-Winline -Wint-to-pointer-cast -Winvalid-pch
> >-Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces
> -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noret=
urn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -=
Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequen=
ce-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wst=
rict-overflow -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wu=
ninitialized -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-funct=
ion -Wunused-label -Wunused-parameter -Wunused-result -Wunused-value  -Wu=
nused-variable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings =
-Wmissing-declarations -Wmissing-parameter-type  -Wmissing-prototypes -Wn=
ested-externs -Wstrict-prototypes -Wpointer-sign -Werror  -Wno-undef -Wno=
-sign-compare -Wno-unused -Wno-unused-parameter -Wno-redundant-decls -Wno=
-unreachable-code -Wno-conversion -Wno-old-style-definition              =
  -c -o util/libgrubkern_a-getroot.o `test -f 'util/getroot.c' || echo '.=
./../'`util/getroot.c
> >cc1: warnings being treated as errors
> >../../util/getroot.c: In function 'find_partition':
> >../../util/getroot.c:1995: error: format '%lu' expects type 'long unsi=
gned int', but argument 3 has type 'grub_disk_addr_t'
> >../../util/getroot.c: In function 'grub_util_biosdisk_get_grub_dev':
> >../../util/getroot.c:2025: error: format '%lu' expects type 'long unsi=
gned int', but argument 3 has type 'grub_disk_addr_t'
> >
> >Then after changing %lu to %llu I get:
> >
> >gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include
> >-DGRUB_UTIL=3D1 -DGRUB_LIBDIR=3D\"/usr/lib/grub\"
> >-DLOCALEDIR=3D\"/usr/share/locale\"  -DGRUB_MACHINE_EMU=3D1
> >-DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D1
> >-DGRUB_FILE=3D\"util/getroot.c\" -I. -I../.. -I. -I../..
> >-I../../include -I./include  -I./grub-core/gnulib
> >-I../../grub-core/gnulib                -g -Wall -O2 -Wall -W
> >-Wshadow -Wold-style-declaration -Wold-style-definition
> >-Wpointer-arith -Wmissing-prototypes -Wundef -Wextra -Waddress
> >-Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align
> >-Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch
> >-Wdeprecated -Wdeprecated-declarations -Wdisabled-optimization
> >-Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal
> >-Wformat-contains-nul -Wformat-extra-args -Wformat-security
> >-Wformat-y2k -Wignored-qualifiers -Wimplicit
> >-Wimplicit-function-declaration -Wimplicit-int -Winit-self
> >-Winline -Wint-to-pointer-cast -Winvalid-pch
> >-Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces
> -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noret=
urn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -=
Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequen=
ce-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wst=
rict-overflow -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wu=
ninitialized -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-funct=
ion -Wunused-label -Wunused-parameter -Wunused-result -Wunused-value  -Wu=
nused-variable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings =
-Wmissing-declarations -Wmissing-parameter-type  -Wmissing-prototypes -Wn=
ested-externs -Wstrict-prototypes -Wpointer-sign -Werror  -Wno-undef -Wno=
-sign-compare -Wno-unused -Wno-unused-parameter -Wno-redundant-decls -Wno=
-unreachable-code -Wno-conversion -Wno-old-style-definition              =
  -c -o util/libgrubkern_a-getroot.o `test -f 'util/getroot.c' || echo '.=
./../'`util/getroot.c
> >cc1: warnings being treated as errors
> >../../util/getroot.c: In function 'grub_find_root_devices_from_mountin=
fo':
> >../../util/getroot.c:448: error: assuming signed overflow does not occ=
ur when simplifying conditional to constant
> >../../util/getroot.c:448: error: assuming signed overflow does not occ=
ur when simplifying conditional to constant
> >
> >I am not even sure what that one means.  It's a new one to me.
> Try this:
> =3D=3D=3D modified file 'util/getroot.c'
> --- util/getroot.c    2012-02-10 12:17:12 +0000
> +++ util/getroot.c    2012-02-10 18:48:24 +0000
> @@ -372,7 +372,7 @@ grub_find_root_devices_from_mountinfo (c
>    char *buf =3D NULL;
>    size_t len =3D 0;
>    char **ret =3D NULL;
> -  int entry_len =3D 0, entry_max =3D 4;
> +  grub_size_t entry_len =3D 0, entry_max =3D 4;
>    struct mountinfo_entry *entries;
>    struct mountinfo_entry parent_entry =3D { 0, 0, 0, "", "", "", "" };
>    int i;
> @@ -1991,7 +1991,7 @@ grub_util_biosdisk_get_grub_dev (const c
>              const grub_partition_t partition)
>        {
>      grub_disk_addr_t part_start =3D 0;
> -    grub_util_info ("Partition %d starts from %lu",
> +    grub_util_info ("Partition %d starts from %" PRIuGRUB_UINT64_T,
>              partition->number, partition->start);
>=20
>      part_start =3D grub_partition_get_start (partition);
> @@ -2022,7 +2022,7 @@ grub_util_biosdisk_get_grub_dev (const c
>      return 0;
>        }
>=20
> -    grub_util_info ("%s starts from %lu", os_dev, start);
> +    grub_util_info ("%s starts from %" PRIuGRUB_UINT64_T, os_dev, star=
t);
>=20
>      if (start =3D=3D 0 && device_is_wholedisk (os_dev))
>        return name;

That appears to work fine.  Good fix.

--=20
Len Sorensen

