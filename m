Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvxG3-0005Ri-Bh
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 15:39:51 -0500
Received: from eggs.gnu.org ([140.186.70.92]:41858)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvxFz-0005Q2-HZ
	for grub-devel@gnu.org; Fri, 10 Feb 2012 15:39:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvxFw-0001ly-Jq
	for grub-devel@gnu.org; Fri, 10 Feb 2012 15:39:47 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:59304)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvxFw-0001ls-E2
	for grub-devel@gnu.org; Fri, 10 Feb 2012 15:39:44 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 214F02010; Fri, 10 Feb 2012 15:39:44 -0500 (EST)
Date: Fri, 10 Feb 2012 15:39:44 -0500
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120210203944.GM27742@caffeine.csclub.uwaterloo.ca>
References: <20120209205045.GY27742@caffeine.csclub.uwaterloo.ca>
	<20120209205603.GZ27742@caffeine.csclub.uwaterloo.ca>
	<4F34509C.5050005@gmail.com>
	<20120210155450.GB27742@caffeine.csclub.uwaterloo.ca>
	<4F3541A4.10502@gmail.com>
	<20120210181823.GD27742@caffeine.csclub.uwaterloo.ca>
	<4F356983.40905@gmail.com>
	<20120210191226.GI27742@caffeine.csclub.uwaterloo.ca>
	<4F357684.1020307@gmail.com>
	<20120210203149.GL27742@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20120210203149.GL27742@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 10 Feb 2012 20:39:49 -0000

On Fri, Feb 10, 2012 at 03:31:49PM -0500, Lennart Sorensen wrote:
> On Fri, Feb 10, 2012 at 08:56:52PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> > =3D=3D=3D modified file 'docs/grub.texi'
> > --- docs/grub.texi	2012-01-31 21:59:32 +0000
> > +++ docs/grub.texi	2012-02-10 17:11:59 +0000
> > @@ -20,7 +20,7 @@
> >  This manual is for GNU GRUB (version @value{VERSION},
> >  @value{UPDATED}).
> > =20
> > -Copyright @copyright{} 1999,2000,2001,2002,2004,2006,2008,2009,2010 Fr=
ee Software Foundation, Inc.
> > +Copyright @copyright{} 1999,2000,2001,2002,2004,2006,2008,2009,2010,20=
11,2012 Free Software Foundation, Inc.
> > =20
> >  @quotation
> >  Permission is granted to copy, distribute and/or modify this document
> >=20
> > =3D=3D=3D modified file 'gentpl.py'
> > --- gentpl.py	2011-12-24 14:09:26 +0000
> > +++ gentpl.py	2012-02-10 17:10:18 +0000
> > @@ -1,4 +1,19 @@
> >  #! /usr/bin/python
> > +#  GRUB  --  GRand Unified Bootloader
> > +#  Copyright (C) 2010,2011  Free Software Foundation, Inc.
> > +#
> > +#  GRUB is free software: you can redistribute it and/or modify
> > +#  it under the terms of the GNU General Public License as published by
> > +#  the Free Software Foundation, either version 3 of the License, or
> > +#  (at your option) any later version.
> > +#
> > +#  GRUB is distributed in the hope that it will be useful,
> > +#  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > +#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > +#  GNU General Public License for more details.
> > +#
> > +#  You should have received a copy of the GNU General Public License
> > +#  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > =20
> >  #
> >  # This is the python script used to generate Makefile.tpl
> >=20
> > =3D=3D=3D modified file 'grub-core/disk/diskfilter.c'
> > --- grub-core/disk/diskfilter.c	2012-02-09 22:43:43 +0000
> > +++ grub-core/disk/diskfilter.c	2012-02-10 19:54:58 +0000
> > @@ -260,6 +260,24 @@
> >    return list;
> >  }
> > =20
> > +void
> > +grub_diskfilter_print_partmap (grub_disk_t disk)
> > +{
> > +  struct grub_diskfilter_lv *lv =3D disk->data;
> > +  struct grub_diskfilter_pv *pv;
> > +
> > +  if (lv->vg->pvs)
> > +    for (pv =3D lv->vg->pvs; pv; pv =3D pv->next)
> > +      {
> > +	grub_size_t s;
> > +	if (!pv->disk)
> > +	  grub_util_error (_("Couldn't find physical volume `%s'."
> > +			     " Check your device.map"), pv->name);
> > +	for (s =3D 0; pv->partmaps[s]; s++)
> > +	  grub_printf ("%s ", pv->partmaps[s]);
> > +      }
> > +}
> > +
> >  static const char *
> >  grub_diskfilter_getname (struct grub_disk *disk)
> >  {
> > @@ -964,6 +982,19 @@
> >  	    pv->part_start =3D grub_partition_get_start (disk->partition);
> >  	    pv->part_size =3D grub_disk_get_size (disk);
> > =20
> > +#ifdef GRUB_UTIL
> > +	    {
> > +	      grub_size_t s =3D 1;
> > +	      grub_partition_t p;
> > +	      for (p =3D disk->partition; p; p =3D p->parent)
> > +		s++;
> > +	      pv->partmaps =3D xmalloc (s * sizeof (pv->partmaps[0]));
> > +	      s =3D 0;
> > +	      for (p =3D disk->partition; p; p =3D p->parent)
> > +		pv->partmaps[s++] =3D xstrdup (p->partmap->name);
> > +	      pv->partmaps[s++] =3D 0;
> > +	    }
> > +#endif
> >  	    if (start_sector !=3D (grub_uint64_t)-1)
> >  	      pv->start_sector =3D start_sector;
> >  	    pv->start_sector +=3D pv->part_start;
> >=20
> > =3D=3D=3D modified file 'include/grub/diskfilter.h'
> > --- include/grub/diskfilter.h	2012-01-29 13:28:01 +0000
> > +++ include/grub/diskfilter.h	2012-02-10 19:53:29 +0000
> > @@ -72,6 +72,9 @@
> >    struct grub_diskfilter_pv *next;
> >    /* Optional.  */
> >    grub_uint8_t *internal_id;
> > +#ifdef GRUB_UTIL
> > +  char **partmaps;
> > +#endif
> >  };
> > =20
> >  struct grub_diskfilter_lv {
> > @@ -186,6 +189,8 @@
> >  struct grub_diskfilter_pv *
> >  grub_diskfilter_get_pv_from_disk (grub_disk_t disk,
> >  				  struct grub_diskfilter_vg **vg);
> > +void
> > +grub_diskfilter_print_partmap (grub_disk_t disk);
> >  #endif
> > =20
> >  #endif /* ! GRUB_RAID_H */
> >=20
> > =3D=3D=3D modified file 'util/getroot.c'
> > --- util/getroot.c	2012-02-10 12:17:12 +0000
> > +++ util/getroot.c	2012-02-10 18:48:24 +0000
> > @@ -372,7 +372,7 @@
> >    char *buf =3D NULL;
> >    size_t len =3D 0;
> >    char **ret =3D NULL;
> > -  int entry_len =3D 0, entry_max =3D 4;
> > +  grub_size_t entry_len =3D 0, entry_max =3D 4;
> >    struct mountinfo_entry *entries;
> >    struct mountinfo_entry parent_entry =3D { 0, 0, 0, "", "", "", "" };
> >    int i;
> > @@ -1991,7 +1991,7 @@
> >  			const grub_partition_t partition)
> >        {
> >  	grub_disk_addr_t part_start =3D 0;
> > -	grub_util_info ("Partition %d starts from %lu",
> > +	grub_util_info ("Partition %d starts from %" PRIuGRUB_UINT64_T,
> >  			partition->number, partition->start);
> > =20
> >  	part_start =3D grub_partition_get_start (partition);
> > @@ -2022,7 +2022,7 @@
> >  	return 0;
> >        }
> > =20
> > -    grub_util_info ("%s starts from %lu", os_dev, start);
> > +    grub_util_info ("%s starts from %" PRIuGRUB_UINT64_T, os_dev, star=
t);
> > =20
> >      if (start =3D=3D 0 && device_is_wholedisk (os_dev))
> >        return name;
> >=20
> > =3D=3D=3D modified file 'util/grub-probe.c'
> > --- util/grub-probe.c	2012-02-10 11:57:00 +0000
> > +++ util/grub-probe.c	2012-02-10 19:56:18 +0000
> > @@ -87,6 +87,9 @@
> >    for (part =3D disk->partition; part; part =3D part->parent)
> >      printf ("%s ", part->partmap->name);
> > =20
> > +  if (disk->dev->id =3D=3D GRUB_DISK_DEVICE_DISKFILTER_ID)
> > +    grub_diskfilter_print_partmap (disk);
> > +
> >    /* In case of LVM/RAID, check the member devices as well.  */
> >    if (disk->dev->memberlist)
> >      {
> > @@ -304,7 +307,7 @@
> >    raid_level =3D probe_raid_level (disk);
> >    if (raid_level >=3D 0)
> >      {
> > -      printf ("raid ");
> > +      printf ("diskfilter ");
>=20
> Yep, that one looks good.
>=20
> >        if (disk->dev->raidname)
> >  	printf ("%s ", disk->dev->raidname (disk));
> >      }
> >=20
>=20
> OK that seems to fix getroot.c and diskfilter.c
>=20
> Now of course there is luks.c:
>=20
> gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1=
 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DG=
RUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=
=3D1 -DGRUB_FILE=3D\"grub-core/disk/luks.c\" -I. -I../.. -I. -I../.. -I../.=
=2E/include -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib     =
           -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-sty=
le-definition -Wpointer-arith -Wmissing-prototypes -Wundef -Wextra -Waddres=
s -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar=
-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprec=
ated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendi=
f-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-s=
ecurity -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-de=
claration -Wimplicit-int -Winit-self -Winline -Wint-to-pointer-cast -Winval=
id-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-br
> aces -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-no=
return -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat =
-Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequenc=
e-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wstric=
t-overflow -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninit=
ialized -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function -Wu=
nused-label -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-var=
iable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-d=
eclarations -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs=
 -Wstrict-prototypes -Wpointer-sign -Werror  -Wno-undef -Wno-sign-compare -=
Wno-unused -Wno-unused-parameter -Wno-redundant-decls -Wno-unreachable-code=
 -Wno-conversion -Wno-old-style-definition                -c -o grub-core/d=
isk/libgrubkern_a-luks.o `test -f 'grub-core/disk/luks.c' || echo '../../'`=
grub-core/disk/luks.c
> cc1: warnings being treated as errors
> ../../grub-core/disk/luks.c: In function 'configure_ciphers':
> ../../grub-core/disk/luks.c:107: error: assuming pointer wraparound does =
not occur when comparing P +- C1 with P +- C2
> ../../grub-core/disk/luks.c: In function 'grub_luks_init':
> ../../include/grub/list.h:40: error: dereferencing pointer 'cr.27' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:37: error: dereferencing pointer 'cr.27' does b=
reak strict-aliasing rules
> ../../include/grub/cryptodisk.h:114: note: initialized from here
> ../../include/grub/list.h:41: error: dereferencing pointer 'grub_cryptodi=
sk_list.26' does break strict-aliasing rules
> ../../include/grub/cryptodisk.h:114: note: initialized from here
> ../../grub-core/disk/luks.c: In function 'grub_mod_init':
> ../../include/grub/list.h:40: error: dereferencing pointer 'cr.27' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:37: error: dereferencing pointer 'cr.27' does b=
reak strict-aliasing rules
> ../../include/grub/cryptodisk.h:114: note: initialized from here
> ../../include/grub/list.h:41: error: dereferencing pointer 'grub_cryptodi=
sk_list.26' does break strict-aliasing rules
> ../../include/grub/cryptodisk.h:114: note: initialized from here
> ../../grub-core/disk/luks.c: In function 'grub_luks_fini':
> ../../include/grub/list.h:52: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:51: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:50: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:50: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:49: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:48: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:48: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:47: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/cryptodisk.h:121: note: initialized from here
> ../../grub-core/disk/luks.c: In function 'grub_mod_fini':
> ../../include/grub/list.h:52: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:51: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:50: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:50: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:49: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:48: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:48: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/list.h:47: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
> ../../include/grub/cryptodisk.h:121: note: initialized from here
> ../../grub-core/disk/luks.c: In function 'configure_ciphers':
> ../../grub-core/disk/luks.c:107: error: assuming pointer wraparound does =
not occur when comparing P +- C1 with P +- C2
> ../../grub-core/disk/luks.c:68: error: assuming pointer wraparound does n=
ot occur when comparing P +- C1 with P +- C2
> ../../grub-core/disk/luks.c:107: error: assuming pointer wraparound does =
not occur when comparing P +- C1 with P +- C2

I just did a fresh tree and applied the patch to it and did a fresh build (=
I think I made a mess of it) and now get:

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/kern/emu/hostdisk.c\" -I. -I../.. -I. -I../.. -=
I../../include -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib  =
              -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-=
style-definition -Wpointer-arith -Wmissing-prototypes -Wundef -Wextra -Wadd=
ress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wc=
har-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdep=
recated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -We=
ndif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wforma=
t-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function=
-declaration -Wimplicit-int -Winit-self -Winline -Wint-to-pointer-cast -Win=
valid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces =
-Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn =
-Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparen=
theses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point=
 -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wstrict-overf=
low -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized=
 -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-l=
abel -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable -=
Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarat=
ions -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstri=
ct-prototypes -Wpointer-sign -Werror  -Wno-undef -Wno-sign-compare -Wno-unu=
sed -Wno-unused-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-c=
onversion -Wno-old-style-definition                -c -o grub-core/kern/emu=
/libgrubkern_a-hostdisk.o `test -f 'grub-core/kern/emu/hostdisk.c' || echo =
'../../'`grub-core/kern/emu/hostdisk.c
cc1: warnings being treated as errors
=2E./../grub-core/kern/emu/hostdisk.c: In function 'open_device':
=2E./../include/grub/list.h:41: error: dereferencing pointer 'linux_partiti=
on_cache_list.66' does break strict-aliasing rules
=2E./../grub-core/kern/emu/hostdisk.c:717: note: initialized from here

--=20
Len Sorensen

