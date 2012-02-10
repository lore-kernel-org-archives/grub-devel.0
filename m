Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rvx8Q-0004ek-CG
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 15:31:58 -0500
Received: from eggs.gnu.org ([140.186.70.92]:59410)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvx8N-0004ee-87
	for grub-devel@gnu.org; Fri, 10 Feb 2012 15:31:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvx8H-00008F-MF
	for grub-devel@gnu.org; Fri, 10 Feb 2012 15:31:55 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:57532)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvx8H-000087-GE
	for grub-devel@gnu.org; Fri, 10 Feb 2012 15:31:49 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 2CD7CA916; Fri, 10 Feb 2012 15:31:49 -0500 (EST)
Date: Fri, 10 Feb 2012 15:31:49 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120210203149.GL27742@caffeine.csclub.uwaterloo.ca>
References: <20120209193301.GX27742@caffeine.csclub.uwaterloo.ca>
	<20120209205045.GY27742@caffeine.csclub.uwaterloo.ca>
	<20120209205603.GZ27742@caffeine.csclub.uwaterloo.ca>
	<4F34509C.5050005@gmail.com>
	<20120210155450.GB27742@caffeine.csclub.uwaterloo.ca>
	<4F3541A4.10502@gmail.com>
	<20120210181823.GD27742@caffeine.csclub.uwaterloo.ca>
	<4F356983.40905@gmail.com>
	<20120210191226.GI27742@caffeine.csclub.uwaterloo.ca>
	<4F357684.1020307@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <4F357684.1020307@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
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
X-List-Received-Date: Fri, 10 Feb 2012 20:31:57 -0000

On Fri, Feb 10, 2012 at 08:56:52PM +0100, Vladimir '=CF=86-coder/phcoder' S=
erbinenko wrote:
> =3D=3D=3D modified file 'docs/grub.texi'
> --- docs/grub.texi	2012-01-31 21:59:32 +0000
> +++ docs/grub.texi	2012-02-10 17:11:59 +0000
> @@ -20,7 +20,7 @@
>  This manual is for GNU GRUB (version @value{VERSION},
>  @value{UPDATED}).
> =20
> -Copyright @copyright{} 1999,2000,2001,2002,2004,2006,2008,2009,2010 Free=
 Software Foundation, Inc.
> +Copyright @copyright{} 1999,2000,2001,2002,2004,2006,2008,2009,2010,2011=
,2012 Free Software Foundation, Inc.
> =20
>  @quotation
>  Permission is granted to copy, distribute and/or modify this document
>=20
> =3D=3D=3D modified file 'gentpl.py'
> --- gentpl.py	2011-12-24 14:09:26 +0000
> +++ gentpl.py	2012-02-10 17:10:18 +0000
> @@ -1,4 +1,19 @@
>  #! /usr/bin/python
> +#  GRUB  --  GRand Unified Bootloader
> +#  Copyright (C) 2010,2011  Free Software Foundation, Inc.
> +#
> +#  GRUB is free software: you can redistribute it and/or modify
> +#  it under the terms of the GNU General Public License as published by
> +#  the Free Software Foundation, either version 3 of the License, or
> +#  (at your option) any later version.
> +#
> +#  GRUB is distributed in the hope that it will be useful,
> +#  but WITHOUT ANY WARRANTY; without even the implied warranty of
> +#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> +#  GNU General Public License for more details.
> +#
> +#  You should have received a copy of the GNU General Public License
> +#  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> =20
>  #
>  # This is the python script used to generate Makefile.tpl
>=20
> =3D=3D=3D modified file 'grub-core/disk/diskfilter.c'
> --- grub-core/disk/diskfilter.c	2012-02-09 22:43:43 +0000
> +++ grub-core/disk/diskfilter.c	2012-02-10 19:54:58 +0000
> @@ -260,6 +260,24 @@
>    return list;
>  }
> =20
> +void
> +grub_diskfilter_print_partmap (grub_disk_t disk)
> +{
> +  struct grub_diskfilter_lv *lv =3D disk->data;
> +  struct grub_diskfilter_pv *pv;
> +
> +  if (lv->vg->pvs)
> +    for (pv =3D lv->vg->pvs; pv; pv =3D pv->next)
> +      {
> +	grub_size_t s;
> +	if (!pv->disk)
> +	  grub_util_error (_("Couldn't find physical volume `%s'."
> +			     " Check your device.map"), pv->name);
> +	for (s =3D 0; pv->partmaps[s]; s++)
> +	  grub_printf ("%s ", pv->partmaps[s]);
> +      }
> +}
> +
>  static const char *
>  grub_diskfilter_getname (struct grub_disk *disk)
>  {
> @@ -964,6 +982,19 @@
>  	    pv->part_start =3D grub_partition_get_start (disk->partition);
>  	    pv->part_size =3D grub_disk_get_size (disk);
> =20
> +#ifdef GRUB_UTIL
> +	    {
> +	      grub_size_t s =3D 1;
> +	      grub_partition_t p;
> +	      for (p =3D disk->partition; p; p =3D p->parent)
> +		s++;
> +	      pv->partmaps =3D xmalloc (s * sizeof (pv->partmaps[0]));
> +	      s =3D 0;
> +	      for (p =3D disk->partition; p; p =3D p->parent)
> +		pv->partmaps[s++] =3D xstrdup (p->partmap->name);
> +	      pv->partmaps[s++] =3D 0;
> +	    }
> +#endif
>  	    if (start_sector !=3D (grub_uint64_t)-1)
>  	      pv->start_sector =3D start_sector;
>  	    pv->start_sector +=3D pv->part_start;
>=20
> =3D=3D=3D modified file 'include/grub/diskfilter.h'
> --- include/grub/diskfilter.h	2012-01-29 13:28:01 +0000
> +++ include/grub/diskfilter.h	2012-02-10 19:53:29 +0000
> @@ -72,6 +72,9 @@
>    struct grub_diskfilter_pv *next;
>    /* Optional.  */
>    grub_uint8_t *internal_id;
> +#ifdef GRUB_UTIL
> +  char **partmaps;
> +#endif
>  };
> =20
>  struct grub_diskfilter_lv {
> @@ -186,6 +189,8 @@
>  struct grub_diskfilter_pv *
>  grub_diskfilter_get_pv_from_disk (grub_disk_t disk,
>  				  struct grub_diskfilter_vg **vg);
> +void
> +grub_diskfilter_print_partmap (grub_disk_t disk);
>  #endif
> =20
>  #endif /* ! GRUB_RAID_H */
>=20
> =3D=3D=3D modified file 'util/getroot.c'
> --- util/getroot.c	2012-02-10 12:17:12 +0000
> +++ util/getroot.c	2012-02-10 18:48:24 +0000
> @@ -372,7 +372,7 @@
>    char *buf =3D NULL;
>    size_t len =3D 0;
>    char **ret =3D NULL;
> -  int entry_len =3D 0, entry_max =3D 4;
> +  grub_size_t entry_len =3D 0, entry_max =3D 4;
>    struct mountinfo_entry *entries;
>    struct mountinfo_entry parent_entry =3D { 0, 0, 0, "", "", "", "" };
>    int i;
> @@ -1991,7 +1991,7 @@
>  			const grub_partition_t partition)
>        {
>  	grub_disk_addr_t part_start =3D 0;
> -	grub_util_info ("Partition %d starts from %lu",
> +	grub_util_info ("Partition %d starts from %" PRIuGRUB_UINT64_T,
>  			partition->number, partition->start);
> =20
>  	part_start =3D grub_partition_get_start (partition);
> @@ -2022,7 +2022,7 @@
>  	return 0;
>        }
> =20
> -    grub_util_info ("%s starts from %lu", os_dev, start);
> +    grub_util_info ("%s starts from %" PRIuGRUB_UINT64_T, os_dev, start);
> =20
>      if (start =3D=3D 0 && device_is_wholedisk (os_dev))
>        return name;
>=20
> =3D=3D=3D modified file 'util/grub-probe.c'
> --- util/grub-probe.c	2012-02-10 11:57:00 +0000
> +++ util/grub-probe.c	2012-02-10 19:56:18 +0000
> @@ -87,6 +87,9 @@
>    for (part =3D disk->partition; part; part =3D part->parent)
>      printf ("%s ", part->partmap->name);
> =20
> +  if (disk->dev->id =3D=3D GRUB_DISK_DEVICE_DISKFILTER_ID)
> +    grub_diskfilter_print_partmap (disk);
> +
>    /* In case of LVM/RAID, check the member devices as well.  */
>    if (disk->dev->memberlist)
>      {
> @@ -304,7 +307,7 @@
>    raid_level =3D probe_raid_level (disk);
>    if (raid_level >=3D 0)
>      {
> -      printf ("raid ");
> +      printf ("diskfilter ");

Yep, that one looks good.

>        if (disk->dev->raidname)
>  	printf ("%s ", disk->dev->raidname (disk));
>      }
>=20

OK that seems to fix getroot.c and diskfilter.c

Now of course there is luks.c:

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/disk/luks.c\" -I. -I../.. -I. -I../.. -I../../i=
nclude -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib          =
      -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-de=
finition -Wpointer-arith -Wmissing-prototypes -Wundef -Wextra -Waddress -Wa=
rray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subs=
cripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-=
declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-lab=
els -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-securi=
ty -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declara=
tion -Wimplicit-int -Winit-self -Winline -Wint-to-pointer-cast -Winvalid-pc=
h -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissin=
g-field-initializers -Wmissing-format-attribute -Wmissing-noreturn -Wmudfla=
p -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -=
Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshado=
w -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wstrict-overflow -Wsw=
itch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunkno=
wn-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wu=
nused-parameter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadi=
c-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wm=
issing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-proto=
types -Wpointer-sign -Werror  -Wno-undef -Wno-sign-compare -Wno-unused -Wno=
-unused-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conversio=
n -Wno-old-style-definition                -c -o grub-core/disk/libgrubkern=
_a-luks.o `test -f 'grub-core/disk/luks.c' || echo '../../'`grub-core/disk/=
luks.c
cc1: warnings being treated as errors
=2E./../grub-core/disk/luks.c: In function 'configure_ciphers':
=2E./../grub-core/disk/luks.c:107: error: assuming pointer wraparound does =
not occur when comparing P +- C1 with P +- C2
=2E./../grub-core/disk/luks.c: In function 'grub_luks_init':
=2E./../include/grub/list.h:40: error: dereferencing pointer 'cr.27' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:37: error: dereferencing pointer 'cr.27' does b=
reak strict-aliasing rules
=2E./../include/grub/cryptodisk.h:114: note: initialized from here
=2E./../include/grub/list.h:41: error: dereferencing pointer 'grub_cryptodi=
sk_list.26' does break strict-aliasing rules
=2E./../include/grub/cryptodisk.h:114: note: initialized from here
=2E./../grub-core/disk/luks.c: In function 'grub_mod_init':
=2E./../include/grub/list.h:40: error: dereferencing pointer 'cr.27' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:37: error: dereferencing pointer 'cr.27' does b=
reak strict-aliasing rules
=2E./../include/grub/cryptodisk.h:114: note: initialized from here
=2E./../include/grub/list.h:41: error: dereferencing pointer 'grub_cryptodi=
sk_list.26' does break strict-aliasing rules
=2E./../include/grub/cryptodisk.h:114: note: initialized from here
=2E./../grub-core/disk/luks.c: In function 'grub_luks_fini':
=2E./../include/grub/list.h:52: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:51: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:50: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:50: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:49: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:48: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:48: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:47: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/cryptodisk.h:121: note: initialized from here
=2E./../grub-core/disk/luks.c: In function 'grub_mod_fini':
=2E./../include/grub/list.h:52: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:51: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:50: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:50: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:49: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:48: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:48: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:47: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/cryptodisk.h:121: note: initialized from here
=2E./../grub-core/disk/luks.c: In function 'configure_ciphers':
=2E./../grub-core/disk/luks.c:107: error: assuming pointer wraparound does =
not occur when comparing P +- C1 with P +- C2
=2E./../grub-core/disk/luks.c:68: error: assuming pointer wraparound does n=
ot occur when comparing P +- C1 with P +- C2
=2E./../grub-core/disk/luks.c:107: error: assuming pointer wraparound does =
not occur when comparing P +- C1 with P +- C2

--=20
Len Sorensen

