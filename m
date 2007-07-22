Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ICaMs-0007TT-KZ
	for mharc-grub-devel@gnu.org; Sun, 22 Jul 2007 08:16:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ICaMq-0007RU-Po
	for grub-devel@gnu.org; Sun, 22 Jul 2007 08:16:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ICaMo-0007RH-Iz
	for grub-devel@gnu.org; Sun, 22 Jul 2007 08:16:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ICaMo-0007RE-Cf
	for grub-devel@gnu.org; Sun, 22 Jul 2007 08:16:54 -0400
Received: from smtp-vbr12.xs4all.nl ([194.109.24.32])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1ICaMn-0000rf-Dm
	for grub-devel@gnu.org; Sun, 22 Jul 2007 08:16:54 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id l6MCGnxb013454
	for <grub-devel@gnu.org>; Sun, 22 Jul 2007 14:16:50 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20070612162639.GA10829@ws3.vdp.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 22 Jul 2007 14:18:23 +0200
In-Reply-To: <20070612162639.GA10829@ws3.vdp.com> (bean123@126.com's message
	of "Wed, 13 Jun 2007 00:26:39 +0800")
Message-ID: <87abtohbsg.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: NTFS file system driver (update 2)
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
X-List-Received-Date: Sun, 22 Jul 2007 12:16:56 -0000

Bean <bean123@126.com> writes:

Hi,

It has been a while since I had time to actively take part in the
discussion on this list and review patches.  I am really sorry for
this.  This patch had to wait quite a while, so I'll start with this.

It is great to have NTFS support so I'd like to integrate this ASAP.
Thanks a lot for your great contribution! :-)

Was this patch tested on both 32 and 64 bits machines?  And little/big
endian machines?  Perhaps other people can help Bean if he doesn't
have access to such machines?

One comment in general is that you do not use fshelp.h.  Could you
please have a quick look at this?  This would help to structure the
code a bit more like the other filesystem implementations and save
some code and complexity.  If it can be used (in a sane way), please
do :-)

Hopefully other people will have a look at this patch as well.  It is
huge and I am sure I missed some things ;-)

> Changelog for this update:
>
> * Include Robert Millan's patch
> * Handle a rare situation where $BITMAP attribute is non-resident
> * Misc fixes


What is the status?  Does it work with every NTFS filesystem around?

> -- 
> Bean <bean123@126.com>
>
> 2007-06-12  Bean  <bean123@126.com>
>
> 	* conf/common.rmk (pkgdata_MODULES): Add ntfs.mod.
>
> 	* conf/powerpc-ieee1275.rmk: Add fs/ntfs.c to grub-probe and grub-emu.

Please list the variables you add this to.  Just like you just did
with pkgdata_MODULES.

> 	* conf/i386-efi.rmk: Likewise. Also remove unused grub-setup definition.

Same here.

> 	* conf/i386-pc.rmk: Add fs/ntfs.c to grub-probe, grub-emu and
> 	grub-setup.
> 	
> 	* fs/ntfs.c: New file.
>
> 	* kern/misc.c (grub_utf16_to_utf8): Fix unicode conversion bug.


Actually, I think it would be better if ntfs.mod was added to add
*.rmk files.

> Index: conf/common.rmk
> ===================================================================
> RCS file: /sources/grub/grub2/conf/common.rmk,v
> retrieving revision 1.14
> diff -u -r1.14 common.rmk
> --- conf/common.rmk	20 May 2007 09:10:06 -0000	1.14
> +++ conf/common.rmk	12 Jun 2007 16:03:34 -0000
> @@ -55,7 +55,7 @@
>  # Filing systems.
>  pkgdata_MODULES += fshelp.mod fat.mod ufs.mod ext2.mod		\
>  	minix.mod hfs.mod jfs.mod iso9660.mod xfs.mod affs.mod	\
> -	sfs.mod hfsplus.mod
> +	sfs.mod hfsplus.mod ntfs.mod
>  
>  # For fshelp.mod.
>  fshelp_mod_SOURCES = fs/fshelp.c
> @@ -117,6 +117,11 @@
>  hfsplus_mod_CFLAGS = $(COMMON_CFLAGS)
>  hfsplus_mod_LDFLAGS = $(COMMON_LDFLAGS)
>  
> +# For ntfs.mod.
> +ntfs_mod_SOURCES = fs/ntfs.c
> +ntfs_mod_CFLAGS = $(COMMON_CFLAGS)
> +ntfs_mod_LDFLAGS = $(COMMON_LDFLAGS)


You forgot to mention this change in the changelog entry.  You can
have a look at the Changelog file how we mentioned such changes in the
past.

>  # Partition maps.
>  pkgdata_MODULES += amiga.mod apple.mod pc.mod sun.mod acorn.mod gpt.mod
>  
> Index: conf/i386-efi.rmk
> ===================================================================
> RCS file: /sources/grub/grub2/conf/i386-efi.rmk,v
> retrieving revision 1.16
> diff -u -r1.16 i386-efi.rmk
> --- conf/i386-efi.rmk	4 Jun 2007 19:48:53 -0000	1.16
> +++ conf/i386-efi.rmk	12 Jun 2007 16:03:38 -0000
> @@ -15,14 +15,6 @@
>  grub_mkimage_SOURCES = util/i386/efi/grub-mkimage.c util/misc.c \
>  	util/resolve.c
>  
> -# For grub-setup.
> -#grub_setup_SOURCES = util/i386/pc/grub-setup.c util/i386/pc/biosdisk.c	\
> -#	util/misc.c util/i386/pc/getroot.c kern/device.c kern/disk.c	\
> -#	kern/err.c kern/misc.c fs/fat.c fs/ext2.c fs/xfs.c fs/affs.c	\
> -#	fs/sfs.c kern/parser.c kern/partition.c partmap/pc.c		\
> -#	fs/ufs.c fs/minix.c fs/hfs.c fs/jfs.c fs/hfsplus.c kern/file.c	\
> -#	kern/fs.c kern/env.c fs/fshelp.c
> -

Please don't remove this.  It is not functional, but I think Okuji (I
think he did this?) commented this out with a reason instead of
removing it.

> Index: kern/misc.c
> ===================================================================
> RCS file: /sources/grub/grub2/kern/misc.c,v
> retrieving revision 1.34
> diff -u -r1.34 misc.c
> --- kern/misc.c	17 May 2007 15:43:32 -0000	1.34
> +++ kern/misc.c	12 Jun 2007 16:03:47 -0000
> @@ -961,8 +961,8 @@
>  	    }
>  	  else
>  	    {
> -	      *dest++ = (code >> 16) | 0xE0;
> -	      *dest++ = ((code >> 12) & 0x3F) | 0x80;
> +	      *dest++ = (code >> 12) | 0xE0;
> +	      *dest++ = ((code >> 6) & 0x3F) | 0x80;
>  	      *dest++ = (code & 0x3F) | 0x80;
>  	    }
>  	}

Could you please use "diff -up"?  In that case I can see, during the
review, which functions you change.  Which function is this and why
the change?  Luckely I could figure this out by looking at the
changelog :-).

> Index: fs/ntfs.c
> ===================================================================
> RCS file: /sources/grub/grub2/fs/ntfs.c,v
> diff -Nu fs/ntfs.c
> --- /dev/null	2007-01-31 15:03:12.000000000 +0800
> +++ fs/ntfs.c	2007-06-12 23:59:00.000000000 +0800
> @@ -0,0 +1,1582 @@
> +/* ntfs.c - NTFS filesystem */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2000,2001,2002,2003,2004,2005,2007  Free Software Foundation, Inc.

Are these years correct?  Did you copy the file and leave the dates
there, or did you really work this long on NTFS support?

> + *  This program is free software; you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation; either version 2 of the License, or
> + *  (at your option) any later version.
> + *
> + *  This program is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with this program; if not, write to the Free Software
> + *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
> + */

Please update to GPLv3 :-)

> +#include <grub/fs.h>
> +#include <grub/disk.h>
> +#include <grub/file.h>
> +#include <grub/types.h>
> +#include <grub/misc.h>
> +#include <grub/mm.h>
> +#include <grub/err.h>
> +#include <grub/dl.h>

I am not sure if they are all required.

> +#define FILE_MFT      0
> +#define FILE_MFTMIRR  1
> +#define FILE_LOGFILE  2
> +#define FILE_VOLUME   3
> +#define FILE_ATTRDEF  4
> +#define FILE_ROOT     5
> +#define FILE_BITMAP   6
> +#define FILE_BOOT     7
> +#define FILE_BADCLUS  8
> +#define FILE_QUOTA    9
> +#define FILE_UPCASE  10
> +
> +#define AT_STANDARD_INFORMATION	0x10
> +#define AT_ATTRIBUTE_LIST	0x20
> +#define AT_FILENAME		0x30
> +#define AT_OBJECT_ID		0x40
> +#define AT_SECURITY_DESCRIPTOR	0x50
> +#define AT_VOLUME_NAME		0x60
> +#define AT_VOLUME_INFORMATION	0x70
> +#define AT_DATA			0x80
> +#define AT_INDEX_ROOT		0x90
> +#define AT_INDEX_ALLOCATION	0xA0
> +#define AT_BITMAP		0xB0
> +#define AT_SYMLINK		0xC0
> +#define AT_EA_INFORMATION	0xD0
> +#define AT_EA			0xE0
> +
> +#define ATTR_READ_ONLY		0x1
> +#define ATTR_HIDDEN		0x2
> +#define ATTR_SYSTEM		0x4
> +#define ATTR_ARCHIVE		0x20
> +#define ATTR_DEVICE		0x40
> +#define ATTR_NORMAL		0x80
> +#define ATTR_TEMPORARY		0x100
> +#define ATTR_SPARSE		0x200
> +#define ATTR_REPARSE		0x400
> +#define ATTR_COMPRESSED		0x800
> +#define ATTR_OFFLINE		0x1000
> +#define ATTR_NOT_INDEXED	0x2000
> +#define ATTR_ENCRYPTED		0x4000
> +#define ATTR_DIRECTORY		0x10000000
> +#define ATTR_INDEX_VIEW		0x20000000
> +
> +#define FLAG_COMPRESSED		1
> +#define FLAG_ENCRYPTED		0x4000
> +#define FLAG_SPARSE		0x8000
> +
> +#define BLK_SHR		9
> +
> +#define MAX_MFT		(1024 >> BLK_SHR)
> +#define MAX_IDX		(16384 >> BLK_SHR)
> +#define MAX_SPC		(4096 >> BLK_SHR)
> +
> +#define AF_ALST		1
> +#define AF_MMFT		2
> +#define AF_GPOS		4
> +
> +#define RF_COMP		1
> +#define RF_CBLK		2
> +#define RF_BLNK		4
> +
> +#define valueat(buf,ofs,type)	*((type*)(((char*)buf)+ofs))
> +
> +#define u16at(buf,ofs)	grub_le_to_cpu16(valueat(buf,ofs,unsigned short))
> +#define u32at(buf,ofs)	grub_le_to_cpu32(valueat(buf,ofs,unsigned long))
> +#define u64at(buf,ofs)	grub_le_to_cpu64(valueat(buf,ofs,unsigned long long))

Please don't use unsigned long to get a 32 bits unsigned int, etc.
These kind of things won't work on every architecture.  Please use the
datatypes specific to GRUB 2.  Like grub_uint32_t.

> +#define v16at(buf,ofs)	valueat(buf,ofs,unsigned short)
> +#define v32at(buf,ofs)	valueat(buf,ofs,unsigned long)
> +#define v64at(buf,ofs)	valueat(buf,ofs,unsigned long long)

Same here.

> +struct grub_ntfs_attr
> +{
> +  int flags;
> +  char *emft_buf, *edat_buf;
> +  char *attr_cur, *attr_nxt, *attr_end;
> +  unsigned long save_pos;
> +  char *sbuf;
> +  struct grub_ntfs_file *mft;
> +};
> +struct grub_ntfs_file
> +{
> +  char *buf;
> +  unsigned long filemax;
> +  struct grub_ntfs_glob *glob;
> +  struct grub_ntfs_attr attr;
> +  void (*read_hook) (grub_disk_addr_t sector, unsigned offset,
> +		     unsigned length);
> +};

Lots of pointer here.  You could, at least for glob, but perhaps also
for other structs consider using "struct grub_ntfs_glob glob".  That
saves memory management code, complexity and possible bugs.  I might
be completely wrong because I didn't read all of your code yet, but
this applies in general.

> +struct grub_ntfs_glob
> +{
> +  grub_uint32_t mft_size;
> +  grub_uint32_t idx_size;
> +  grub_uint32_t spc;
> +  grub_uint32_t blocksize;
> +  grub_uint32_t mft_start;
> +  struct grub_ntfs_file mmft;
> +  grub_disk_t disk;
> +};
> +
> +struct grub_ntfs_comp
> +{
> +  int comp_head, comp_tail;
> +  unsigned long comp_table[16][2];
> +  unsigned long cbuf_ofs, cbuf_vcn, spc;
> +  char *cbuf;
> +  grub_disk_t disk;
> +};
> +
> +struct grub_ntfs_rlst
> +{
> +  int flags;
> +  unsigned long target_vcn, curr_vcn, next_vcn, curr_lcn;
> +  unsigned long vcn_offset;
> +  char *cur_run;
> +  struct grub_ntfs_attr *attr;
> +  struct grub_ntfs_comp comp;
> +};
> +
> +
> +#ifndef GRUB_UTIL
> +static grub_dl_t my_mod;
> +#endif
> +
> +static int
> +fixup (struct grub_ntfs_glob *glob, char *buf, int len, char *magic)

Does the return value mean success or failure?  In that case better
use grub_err_t.

> +{
> +  int ss;
> +  char *pu;
> +  unsigned us;
> +
> +  if (grub_memcmp (buf, magic, 4))
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "%s label not found", magic);
> +      return 0;
> +    }
> +
> +  ss = u16at (buf, 6) - 1;
> +  if (ss * (int) glob->blocksize != len * 512)

Please use GRUB_DISK_SECTOR_SIZE.

> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "Size not match",
> +		  ss * (int) glob->blocksize, len * 512);
> +      return 0;
> +    }

Same here.

[...]


> +static int read_mft (struct grub_ntfs_glob *glob, char *buf,
> +		     unsigned long mftno);
> +static int read_attr (struct grub_ntfs_attr *at, char *dest,
> +		      unsigned long ofs, unsigned long len, int cached);
> +static int read_data (struct grub_ntfs_attr *at, char *pa, char *dest,
> +		      unsigned long ofs, unsigned long len, int cached);
> +
> +static void
> +init_attr (struct grub_ntfs_attr *at, struct grub_ntfs_file *mft)
> +{
> +  at->mft = mft;
> +  at->flags = (mft == &mft->glob->mmft) ? AF_MMFT : 0;
> +  at->attr_nxt = mft->buf + u16at (mft->buf, 0x14);
> +  at->attr_end = at->emft_buf = at->edat_buf = at->sbuf = NULL;
> +}
> +
> +static void
> +free_attr (struct grub_ntfs_attr *at)
> +{
> +  grub_free (at->emft_buf);
> +  grub_free (at->edat_buf);
> +  grub_free (at->sbuf);
> +}
> +
> +static char *
> +find_attr (struct grub_ntfs_attr *at, unsigned char attr)
> +{
> +  if (at->flags & AF_ALST)
> +    {
> +    back:
> +      while (at->attr_nxt < at->attr_end)
> +	{
> +	  at->attr_cur = at->attr_nxt;
> +	  at->attr_nxt += u16at (at->attr_cur, 4);
> +	  if (((unsigned char) *at->attr_cur == attr) || (attr == 0))
> +	    {
> +	      char *new_pos;
> +
> +	      if (at->flags & AF_MMFT)
> +		{
> +		  if ((grub_disk_read
> +		       (at->mft->glob->disk, v32at (at->attr_cur, 0x10), 0,
> +			512, at->emft_buf))
> +		      ||
> +		      (grub_disk_read
> +		       (at->mft->glob->disk, v32at (at->attr_cur, 0x14), 0,
> +			512, at->emft_buf + 512)))
> +		    return NULL;
> +
> +		  if (!fixup
> +		      (at->mft->glob, at->emft_buf, at->mft->glob->mft_size,
> +		       "FILE"))
> +		    return NULL;
> +		}
> +	      else
> +		{
> +		  if (!read_mft
> +		      (at->mft->glob, at->emft_buf,
> +		       u32at (at->attr_cur, 0x10)))
> +		    return NULL;
> +		}
> +
> +	      new_pos = &at->emft_buf[u16at (at->emft_buf, 0x14)];
> +	      while ((unsigned char) *new_pos != 0xFF)
> +		{
> +		  if (((unsigned char) *new_pos ==
> +		       (unsigned char) *at->attr_cur)
> +		      && (u16at (new_pos, 0xE) == u16at (at->attr_cur, 0x18)))
> +		    {
> +		      return new_pos;
> +		    }
> +		  new_pos += u16at (new_pos, 4);
> +		}
> +	      grub_error (GRUB_ERR_BAD_FS,
> +			  "Can\'t find 0x%X in attribute list",
> +			  (unsigned char) *at->attr_cur);
> +	      return NULL;
> +	    }
> +	}
> +      return NULL;
> +    }
> +  at->attr_cur = at->attr_nxt;
> +  while ((unsigned char) *at->attr_cur != 0xFF)
> +    {
> +      at->attr_nxt += u16at (at->attr_cur, 4);
> +      if ((unsigned char) *at->attr_cur == AT_ATTRIBUTE_LIST)
> +	at->attr_end = at->attr_cur;
> +      if (((unsigned char) *at->attr_cur == attr) || (attr == 0))
> +	return at->attr_cur;
> +      at->attr_cur = at->attr_nxt;
> +    }
> +  if (at->attr_end)
> +    {
> +      char *pa;
> +
> +      at->emft_buf = grub_malloc (at->mft->glob->mft_size << BLK_SHR);
> +      if (at->emft_buf == NULL)
> +	return NULL;
> +
> +      pa = at->attr_end;
> +      if (pa[8])
> +	{
> +	  if (u32at (pa, 0x28) > 4096)
> +	    {
> +	      grub_error (GRUB_ERR_BAD_FS,
> +			  "Non-resident attribute list too large");
> +	      return NULL;
> +	    }
> +	  at->attr_cur = at->attr_end;
> +	  at->edat_buf = grub_malloc (u32at (pa, 0x28));
> +	  if (!at->edat_buf)
> +	    return NULL;
> +	  if (!read_data (at, pa, at->edat_buf, 0, u32at (pa, 0x28), 0))
> +	    {
> +	      grub_error (GRUB_ERR_BAD_FS,
> +			  "Fail to read non-resident attribute list");
> +	      return NULL;
> +	    }
> +	  at->attr_nxt = at->edat_buf;
> +	  at->attr_end = at->edat_buf + u32at (pa, 0x30);
> +	}
> +      else
> +	{
> +	  at->attr_nxt = at->attr_end + u16at (pa, 0x14);
> +	  at->attr_end = at->attr_end + u32at (pa, 4);
> +	}
> +      at->flags |= AF_ALST;
> +      while (at->attr_nxt < at->attr_end)
> +	{
> +	  if (((unsigned char) *at->attr_nxt == attr) || (attr == 0))
> +	    break;
> +	  at->attr_nxt += u16at (at->attr_nxt, 4);
> +	}
> +      if (at->attr_nxt >= at->attr_end)
> +	return NULL;
> +
> +      if ((at->flags & AF_MMFT) && (attr == AT_DATA))
> +	{
> +	  at->flags |= AF_GPOS;
> +	  at->attr_cur = at->attr_nxt;
> +	  pa = at->attr_cur;
> +	  v32at (pa, 0x10) = at->mft->glob->mft_start;
> +	  v32at (pa, 0x14) = at->mft->glob->mft_start + 1;
> +	  pa = at->attr_nxt + u16at (pa, 4);
> +	  while (pa < at->attr_end)
> +	    {
> +	      if ((unsigned char) *pa != attr)
> +		break;
> +	      if (!read_attr
> +		  (at, pa + 0x10,
> +		   u32at (pa, 0x10) * (at->mft->glob->mft_size << BLK_SHR),
> +		   at->mft->glob->mft_size << BLK_SHR, 0))
> +		return NULL;
> +	      pa += u16at (pa, 4);
> +	    }
> +	  at->attr_nxt = at->attr_cur;
> +	  at->flags &= ~AF_GPOS;
> +	}
> +      goto back;

Perhaps retry would be a better name?  Or isn't that what happens?

> +    }
> +  return NULL;
> +}
> +
> +static char *
> +locate_attr (struct grub_ntfs_attr *at, struct grub_ntfs_file *mft,
> +	     unsigned char attr)
> +{
> +  char *pa;
> +
> +  init_attr (at, mft);
> +  if ((pa = find_attr (at, attr)) == NULL)
> +    return NULL;
> +  if ((at->flags & AF_ALST) == 0)
> +    {
> +      while (1)
> +	{
> +	  if ((pa = find_attr (at, attr)) == NULL)
> +	    break;
> +	  if (at->flags & AF_ALST)
> +	    return pa;
> +	}
> +      grub_errno = GRUB_ERR_NONE;
> +      free_attr (at);
> +      init_attr (at, mft);
> +      pa = find_attr (at, attr);
> +    }
> +  return pa;
> +}
> +
> +static char *
> +read_run_data (char *run, int nn, unsigned long *val, int sig)
> +{
> +  unsigned long r, v;
> +
> +  r = 0;
> +  v = 1;
> +
> +  while (nn--)
> +    {
> +      r += v * (*(unsigned char *) (run++));
> +      v <<= 8;
> +    }
> +
> +  if ((sig) && (r & (v >> 1)))
> +    r -= v;
> +
> +  *val = r;
> +  return run;
> +}
> +
> +static char *
> +read_run_list (struct grub_ntfs_rlst *ctx, char *run)
> +{
> +  int c1, c2;
> +  unsigned long val;
> +
> +back:
> +  c1 = ((unsigned char) (*run) & 0xF);
> +  c2 = ((unsigned char) (*run) >> 4);
> +  if (!c1)
> +    {
> +      if ((ctx->attr) && (ctx->attr->flags & AF_ALST))
> +	{
> +	  void (*save_hook) (grub_disk_addr_t sector, unsigned offset,
> +			     unsigned length);
> +
> +	  save_hook = ctx->comp.disk->read_hook;
> +	  ctx->comp.disk->read_hook = NULL;
> +	  run = find_attr (ctx->attr, (unsigned char) *ctx->attr->attr_cur);
> +	  ctx->comp.disk->read_hook = save_hook;
> +	  if (run)
> +	    {
> +	      if (run[8] == 0)
> +		{
> +		  grub_error (GRUB_ERR_BAD_FS,
> +			      "$DATA should be non-resident");
> +		  return NULL;
> +		}
> +	      run += u16at (run, 0x20);
> +	      ctx->curr_lcn = 0;
> +	      goto back;
> +	    }
> +	}
> +      grub_error (GRUB_ERR_BAD_FS, "Run list overflow\n");
> +      return NULL;
> +    }

What are you doing here and why do you need that?

> +  run = read_run_data (run + 1, c1, &val, 0);	/* length of current VCN */
> +  ctx->curr_vcn = ctx->next_vcn;
> +  ctx->next_vcn += val;
> +  run = read_run_data (run, c2, &val, 1);	/* offset to previous LCN */
> +  ctx->curr_lcn += val;
> +  if (val == 0)
> +    ctx->flags |= RF_BLNK;
> +  else
> +    ctx->flags &= ~RF_BLNK;
> +  return run;
> +}
> +
> +static int
> +decomp_nextvcn (struct grub_ntfs_comp *cc)
> +{
> +  if (cc->comp_head >= cc->comp_tail)
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "C1");
> +      return 0;
> +    }
> +  if (grub_disk_read
> +      (cc->disk,
> +       (cc->comp_table[cc->comp_head][1] -
> +	(cc->comp_table[cc->comp_head][0] - cc->cbuf_vcn)) * cc->spc, 0,
> +       cc->spc << BLK_SHR, cc->cbuf))
> +    return 0;
> +  cc->cbuf_vcn++;
> +  if ((cc->cbuf_vcn >= cc->comp_table[cc->comp_head][0]))
> +    cc->comp_head++;
> +  cc->cbuf_ofs = 0;
> +  return 1;
> +}
> +
> +static int
> +decomp_getch (struct grub_ntfs_comp *cc)
> +{
> +  if (cc->cbuf_ofs >= (cc->spc << BLK_SHR))
> +    {
> +      if (!decomp_nextvcn (cc))
> +	return 0;
> +    }
> +  return (unsigned char) cc->cbuf[cc->cbuf_ofs++];
> +}
> +
> +/* Decompress a block (4096 bytes) */
> +static int
> +decomp_block (struct grub_ntfs_comp *cc, char *dest)
> +{
> +  unsigned short flg, cnt;
> +
> +  flg = decomp_getch (cc);
> +  flg += decomp_getch (cc) * 256;
> +  cnt = (flg & 0xFFF) + 1;
> +
> +  if (grub_errno)
> +    return 0;
> +
> +  if (dest)
> +    {
> +      if (flg & 0x8000)
> +	{
> +	  unsigned long bits, copied, tag;
> +
> +	  bits = copied = tag = 0;
> +	  while (cnt > 0)
> +	    {
> +	      if (grub_errno)
> +		return 0;
> +
> +	      if (copied > 4096)
> +		{
> +		  grub_error (GRUB_ERR_BAD_FS, "B1");
> +		  return 0;
> +		}
> +	      if (!bits)
> +		{
> +		  tag = decomp_getch (cc);
> +		  bits = 8;
> +		  cnt--;
> +		  if (cnt <= 0)
> +		    break;
> +		}
> +	      if (tag & 1)
> +		{
> +		  unsigned long i, len, delta, code, lmask, dshift;
> +
> +		  code = decomp_getch (cc);
> +		  code += decomp_getch (cc) * 256;
> +		  cnt -= 2;
> +
> +		  if (!copied)
> +		    {
> +		      grub_error (GRUB_ERR_BAD_FS, "B2");

"B2"?

> +		      return 0;
> +		    }
> +
> +		  for (i = copied - 1, lmask = 0xFFF, dshift = 12; i >= 0x10;
> +		       i >>= 1)
> +		    {
> +		      lmask >>= 1;
> +		      dshift--;
> +		    }
> +
> +		  delta = code >> dshift;
> +		  len = (code & lmask) + 3;
> +
> +		  for (i = 0; i < len; i++)
> +		    {
> +		      dest[copied] = dest[copied - delta - 1];
> +		      copied++;
> +		    }
> +		}
> +	      else
> +		{
> +		  dest[copied++] = decomp_getch (cc);
> +		  cnt--;
> +		}
> +	      tag >>= 1;
> +	      bits--;
> +	    }
> +	  return 1;
> +	}
> +      else
> +	{
> +	  if (cnt != 4096)

Perhaps make a blocksize macro?

> +	    {
> +	      grub_error (GRUB_ERR_BAD_FS, "B3");

Can you use clearer errors?

> +	      return 0;
> +	    }
> +	}
> +    }
> +
> +  while (cnt > 0)
> +    {
> +      int n;
> +
> +      n = (cc->spc << BLK_SHR) - cc->cbuf_ofs;
> +      if (n > cnt)
> +	n = cnt;
> +      if ((dest) && (n))
> +	{
> +	  memcpy (dest, &cc->cbuf[cc->cbuf_ofs], n);
> +	  dest += n;
> +	}
> +      cnt -= n;
> +      cc->cbuf_ofs += n;
> +      if ((cnt) && (!decomp_nextvcn (cc)))
> +	return 0;
> +    }
> +  return 1;
> +}
> +
> +static int
> +read_block (struct grub_ntfs_rlst *ctx, char *buf, int num)
> +{
> +  if (ctx->flags & RF_COMP)
> +    {
> +      int cpb = (8 / ctx->comp.spc);
> +
> +      while (num)
> +	{
> +	  int nn;
> +
> +	  if ((ctx->target_vcn & 0xF) == 0)
> +	    {
> +
> +	      if (ctx->comp.comp_head != ctx->comp.comp_tail)
> +		{
> +		  grub_error (GRUB_ERR_BAD_FS, "A1");

Unclear error.

> +		  return 0;
> +		}
> +	      ctx->comp.comp_head = ctx->comp.comp_tail = 0;
> +	      ctx->comp.cbuf_vcn = ctx->target_vcn;
> +	      ctx->comp.cbuf_ofs = (ctx->comp.spc << BLK_SHR);
> +	      if (ctx->target_vcn >= ctx->next_vcn)
> +		{
> +		  ctx->cur_run = read_run_list (ctx, ctx->cur_run);
> +		  if (ctx->cur_run == NULL)
> +		    return 0;
> +		}
> +	      while (ctx->target_vcn + 16 > ctx->next_vcn)
> +		{
> +		  if (ctx->flags & RF_BLNK)
> +		    break;
> +		  ctx->comp.comp_table[ctx->comp.comp_tail][0] =
> +		    ctx->next_vcn;
> +		  ctx->comp.comp_table[ctx->comp.comp_tail][1] =
> +		    ctx->curr_lcn + ctx->next_vcn - ctx->curr_vcn;
> +		  ctx->comp.comp_tail++;
> +		  ctx->cur_run = read_run_list (ctx, ctx->cur_run);
> +		  if (ctx->cur_run == NULL)
> +		    return 0;
> +		}
> +	      if (ctx->target_vcn + 16 < ctx->next_vcn)
> +		{
> +		  grub_error (GRUB_ERR_BAD_FS, "A2");
> +		  return 0;
> +		}
> +	    }
> +
> +	  nn = (16 - (ctx->target_vcn & 0xF)) / cpb;
> +	  if (nn > num)
> +	    nn = num;
> +	  num -= nn;
> +
> +	  if (ctx->flags & RF_BLNK)
> +	    {
> +	      ctx->target_vcn += nn * cpb;
> +	      if (ctx->comp.comp_tail == 0)
> +		{
> +		  if (buf)
> +		    {
> +		      grub_memset (buf, 0, nn * 4096);
> +		      buf += nn * 4096;
> +		    }
> +		}
> +	      else
> +		{
> +		  while (nn)
> +		    {
> +		      if (!decomp_block (&ctx->comp, buf))
> +			return 0;
> +		      if (buf)
> +			buf += 4096;
> +		      nn--;
> +		    }
> +		}
> +	    }
> +	  else
> +	    {
> +	      nn *= cpb;
> +	      while ((ctx->comp.comp_head < ctx->comp.comp_tail) && (nn))
> +		{
> +		  int tt;
> +
> +		  tt =
> +		    ctx->comp.comp_table[ctx->comp.comp_head][0] -
> +		    ctx->target_vcn;
> +		  if (tt > nn)
> +		    tt = nn;
> +		  ctx->target_vcn += tt;
> +		  if (buf)
> +		    {
> +		      if (grub_disk_read
> +			  (ctx->comp.disk,
> +			   (ctx->comp.comp_table[ctx->comp.comp_head][1] -
> +			    (ctx->comp.comp_table[ctx->comp.comp_head][0] -
> +			     ctx->target_vcn)) * ctx->comp.spc, 0,
> +			   tt * (ctx->comp.spc << BLK_SHR), buf))
> +			return 0;
> +		      buf += tt * (ctx->comp.spc << BLK_SHR);
> +		    }
> +		  nn -= tt;
> +		  if (ctx->target_vcn >=
> +		      ctx->comp.comp_table[ctx->comp.comp_head][0])
> +		    ctx->comp.comp_head++;
> +		}
> +	      if (nn)
> +		{
> +		  if (buf)
> +		    {
> +		      if (grub_disk_read
> +			  (ctx->comp.disk, ctx->curr_lcn * ctx->comp.spc, 0,
> +			   nn * (ctx->comp.spc << BLK_SHR), buf))
> +			return 0;
> +		      buf += nn * (ctx->comp.spc << BLK_SHR);
> +		    }
> +		  ctx->target_vcn += nn;
> +		}
> +	    }
> +	}
> +    }
> +  else
> +    {
> +      while (num)
> +	{
> +	  int nn, ss;
> +
> +	  nn =
> +	    (ctx->next_vcn - ctx->target_vcn) * ctx->comp.spc -
> +	    ctx->vcn_offset;
> +
> +	  if (nn > num)
> +	    nn = num;
> +
> +	  if (buf)
> +	    {
> +	      if (ctx->flags & RF_BLNK)
> +		grub_memset (buf, 0, nn << BLK_SHR);
> +	      else
> +		if (grub_disk_read
> +		    (ctx->comp.disk,
> +		     (ctx->target_vcn - ctx->curr_vcn +
> +		      ctx->curr_lcn) * ctx->comp.spc + ctx->vcn_offset, 0,
> +		     nn << BLK_SHR, buf))
> +		return 0;
> +	      buf += (nn << BLK_SHR);
> +	    }
> +	  ss = ctx->target_vcn * ctx->comp.spc + ctx->vcn_offset + nn;
> +	  ctx->target_vcn = ss / ctx->comp.spc;
> +	  ctx->vcn_offset = ss % ctx->comp.spc;
> +	  num -= nn;
> +	  if (num == 0)
> +	    break;
> +
> +	  if (ctx->target_vcn >= ctx->next_vcn)
> +	    {
> +	      ctx->cur_run = read_run_list (ctx, ctx->cur_run);
> +	      if (ctx->cur_run == NULL)
> +		return 0;
> +	    }
> +	}
> +    }
> +  return 1;
> +}
> +
> +static int
> +read_data (struct grub_ntfs_attr *at, char *pa, char *dest, unsigned long ofs,
> +	   unsigned long len, int cached)
> +{
> +  unsigned long vcn, blk_size;
> +  struct grub_ntfs_rlst cc, *ctx;
> +  int ret;
> +
> +  if (len == 0)
> +    return 1;
> +
> +  grub_memset (&cc, 0, sizeof (cc));
> +  ctx = &cc;
> +  ctx->attr = at;
> +  ctx->comp.spc = at->mft->glob->spc;
> +  ctx->comp.disk = at->mft->glob->disk;
> +
> +  if (pa[8] == 0)
> +    {
> +      if (ofs + len > u32at (pa, 0x10))
> +	{
> +	  grub_error (GRUB_ERR_BAD_FS, "Read out of range");
> +	  return 0;
> +	}
> +      grub_memcpy (dest, pa + u32at (pa, 0x14) + ofs, len);
> +      return 1;
> +    }
> +
> +  if (u16at (pa, 0xC) & FLAG_COMPRESSED)
> +    ctx->flags |= RF_COMP;
> +  else
> +    ctx->flags &= ~RF_COMP;
> +  ctx->cur_run = pa + u16at (pa, 0x20);
> +  blk_size = (ctx->flags & RF_COMP) ? 4096 : 512;
> +
> +  if ((ctx->flags & RF_COMP) && (!cached))
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "Attribute can\'t be compressed");
> +      return 0;
> +    }
> +
> +  if (cached)

What are you caching and how would that work?

> +    {
> +      if (at->sbuf)
> +	{
> +	  if ((ofs & (~(blk_size - 1))) == at->save_pos)
> +	    {
> +	      unsigned long n;
> +
> +	      n = blk_size - (ofs - at->save_pos);
> +	      if (n > len)
> +		n = len;
> +
> +	      grub_memcpy (dest, at->sbuf + ofs - at->save_pos, n);
> +	      if (n == len)
> +		return 1;
> +
> +	      dest += n;
> +	      len -= n;
> +	      ofs += n;
> +	    }
> +	}
> +      else
> +	{
> +	  at->sbuf = grub_malloc (blk_size);
> +	  if (at->sbuf == NULL)
> +	    return 0;
> +	  at->save_pos = 1;
> +	}
> +    }
> +
> +  if (ctx->flags & RF_COMP)
> +    {
> +      vcn = ctx->target_vcn = (ofs / 4096) * (8 / ctx->comp.spc);
> +      ctx->vcn_offset = 0;
> +      ctx->target_vcn &= ~0xF;
> +    }
> +  else
> +    {
> +      vcn = ctx->target_vcn = (ofs >> BLK_SHR) / ctx->comp.spc;
> +      ctx->vcn_offset = (ofs >> BLK_SHR) % ctx->comp.spc;
> +    }
> +
> +  ctx->next_vcn = u32at (pa, 0x10);
> +  ctx->curr_lcn = 0;
> +  while (ctx->next_vcn <= ctx->target_vcn)
> +    {
> +      ctx->cur_run = read_run_list (ctx, ctx->cur_run);
> +      if (ctx->cur_run == NULL)
> +	return 0;
> +    }
> +
> +  if (at->flags & AF_GPOS)
> +    {
> +      unsigned long st0, st1;
> +
> +      st0 =
> +	(ctx->target_vcn - ctx->curr_vcn + ctx->curr_lcn) * ctx->comp.spc +
> +	ctx->vcn_offset;
> +      st1 = st0 + 1;
> +      if (st1 ==
> +	  (ctx->next_vcn - ctx->curr_vcn + ctx->curr_lcn) * ctx->comp.spc)
> +	{
> +	  ctx->cur_run = read_run_list (ctx, ctx->cur_run);
> +	  if (ctx->cur_run == NULL)
> +	    return 0;
> +	  st1 = ctx->curr_lcn * ctx->comp.spc;
> +	}
> +      v32at (dest, 0) = st0;
> +      v32at (dest, 4) = st1;
> +      return 1;
> +    }
> +
> +  ctx->comp.comp_head = ctx->comp.comp_tail = 0;
> +  if (ctx->flags & RF_COMP)
> +    {
> +      ctx->comp.cbuf = grub_malloc ((ctx->comp.spc) << BLK_SHR);
> +      if (!ctx->comp.cbuf)
> +	return 0;
> +    }
> +
> +  ret = 0;
> +
> +  if ((cached) && (u16at (pa, 0xC) & (FLAG_COMPRESSED + FLAG_SPARSE)) == 0)
> +    ctx->comp.disk->read_hook = at->mft->read_hook;
> +
> +  if ((vcn > ctx->target_vcn) &&
> +      (!read_block
> +       (ctx, NULL, ((vcn - ctx->target_vcn) * ctx->comp.spc) / 8)))
> +    goto fail;
> +
> +  if (ofs % blk_size)
> +    {
> +      unsigned long t, n, o;
> +
> +      if (!cached)
> +	{
> +	  grub_error (GRUB_ERR_BAD_FS, "Invalid range");
> +	  goto fail;
> +	}
> +
> +      t = ctx->target_vcn * (ctx->comp.spc << BLK_SHR);
> +      if (!read_block (ctx, at->sbuf, 1))
> +	goto fail;
> +
> +      at->save_pos = t;
> +
> +      o = ofs % blk_size;
> +      n = blk_size - o;
> +      if (n > len)
> +	n = len;
> +      grub_memcpy (dest, &at->sbuf[o], n);
> +      if (n == len)
> +	goto done;
> +      dest += n;
> +      len -= n;
> +    }
> +
> +  if (!read_block (ctx, dest, len / blk_size))
> +    goto fail;
> +
> +  dest += (len / blk_size) * blk_size;
> +  len = len % blk_size;
> +  if (len)
> +    {
> +      unsigned long t;
> +
> +      if (!cached)
> +	{
> +	  grub_error (GRUB_ERR_BAD_FS, "Invalid range");
> +	  goto fail;
> +	}
> +
> +      t = ctx->target_vcn * (ctx->comp.spc << BLK_SHR);
> +      if (!read_block (ctx, at->sbuf, 1))
> +	goto fail;
> +
> +      at->save_pos = t;
> +
> +      grub_memcpy (dest, at->sbuf, len);
> +    }
> +done:
> +  ret = 1;
> +fail:
> +  ctx->comp.disk->read_hook = NULL;

Why are you using these hooks?  I think they are meant for the users
of the filesystem, so they can build a blocklist or so and not for the
filesystems.  Are you really sure this is required?

> +  if (ctx->comp.cbuf)
> +    grub_free (ctx->comp.cbuf);
> +  return ret;
> +}
> +
> +static int
> +read_attr (struct grub_ntfs_attr *at, char *dest, unsigned long ofs,
> +	   unsigned long len, int cached)
> +{
> +  char *save_cur;
> +  unsigned char attr;
> +  char *pp;
> +  int ret;
> +
> +  save_cur = at->attr_cur;
> +  at->attr_nxt = at->attr_cur;
> +  attr = (unsigned char) *at->attr_nxt;
> +  if (at->flags & AF_ALST)
> +    {
> +      char *pa;
> +      unsigned long vcn;
> +
> +      vcn = ofs / (at->mft->glob->spc << BLK_SHR);
> +      pa = at->attr_nxt + u16at (at->attr_nxt, 4);
> +      while (pa < at->attr_end)
> +	{
> +	  if ((unsigned char) *pa != attr)
> +	    break;
> +	  if (u32at (pa, 8) > vcn)
> +	    break;
> +	  at->attr_nxt = pa;
> +	  pa += u16at (pa, 4);
> +	}
> +    }
> +  pp = find_attr (at, attr);
> +  ret = (pp) ? read_data (at, pp, dest, ofs, len, cached) : 0;
> +  at->attr_cur = save_cur;
> +  return ret;
> +}
> +
> +static int
> +read_mft (struct grub_ntfs_glob *glob, char *buf, unsigned long mftno)

It looks like this function also returns a status, so better use
grub_err_t instead of int.

> +  if (!read_attr
> +      (&glob->mmft.attr, buf, mftno * (glob->mft_size << BLK_SHR),
> +       glob->mft_size << BLK_SHR, 0))
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "Read MFT 0x%X fails", mftno);
> +      return 0;
> +    }
> +  return fixup (glob, buf, glob->mft_size, "FILE");
> +}
> +
> +static int
> +init_file (struct grub_ntfs_file *mft, unsigned long mftno)

Same here.

> +{
> +  unsigned short flag;
> +
> +  mft->buf = grub_malloc (mft->glob->mft_size << BLK_SHR);
> +  if (mft->buf == NULL)
> +    return 0;
> +
> +  if (!read_mft (mft->glob, mft->buf, mftno))
> +    return 0;

In this case the mtf->buf leaks, right?  Same for the returns below I
think when returning 0.

> +  flag = u16at (mft->buf, 0x16);
> +  if ((flag & 1) == 0)
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "MFT 0x%X is not in use", mftno);
> +      return 0;
> +    }
> +  if ((flag & 2) == 0)
> +    {
> +      char *pa;
> +
> +      pa = locate_attr (&mft->attr, mft, AT_DATA);
> +      if (pa == NULL)
> +	{
> +	  grub_error (GRUB_ERR_BAD_FS, "No $DATA in MFT 0x%X", mftno);
> +	  return 0;
> +	}
> +
> +      if (!pa[8])
> +	mft->filemax = u32at (pa, 0x10);
> +      else
> +	mft->filemax = u32at (pa, 0x30);
> +
> +      if ((mft->attr.flags & AF_ALST) == 0)
> +	mft->attr.attr_end = 0;	/*  Don't jump to attribute list */
> +    }
> +  else
> +    init_attr (&mft->attr, mft);
> +  return 1;
> +}
> +
> +static void
> +free_file (struct grub_ntfs_file *mft)
> +{
> +  free_attr (&mft->attr);
> +  grub_free (mft->buf);
> +}
> +
> +static int
> +list_file (struct grub_ntfs_file *mft, char *fn, char *pos,
> +	   int (*hook) (const char *filename, int dir))
> +{
> +  char *np;
> +  int i, ns, len;
> +
> +  len = grub_strlen (fn);
> +  while (1)
> +    {
> +      char *ustr;
> +      if (pos[0xC] & 2)		/* end signature */
> +	break;
> +
> +      np = pos + 0x52;
> +      ns = (unsigned char) *(np - 2);
> +      ustr = grub_malloc (ns * 4 + 1);
> +      if (ustr == NULL)
> +	return 0;
> +      *grub_utf16_to_utf8 ((grub_uint8_t *) ustr, (grub_uint16_t *) np, ns) =
> +	'\0';
> +      ns = grub_strlen (ustr);
> +      if (((hook) && (ns >= len)) || ((!hook) && (ns == len)))
> +	{
> +	  for (i = 0; i < len; i++)
> +	    if (grub_tolower (fn[i]) != grub_tolower (ustr[i]))
> +	      break;
> +	  if (i >= len)
> +	    {
> +	      if (hook)
> +		{
> +		  if ((i)
> +		      || ((*ustr != '$') && ((*ustr != '.') || (ns != 1))))
> +		    {
> +		      (*hook) (ustr,
> +			       (u32at (pos, 0x48) & ATTR_DIRECTORY) != 0);
> +		    }
> +		}
> +	      else
> +		{
> +		  if (u16at (pos, 4))
> +		    {
> +		      grub_error (GRUB_ERR_BAD_FS, "64-bit MFT number\n");
> +		      return 0;
> +		    }
> +		  free_file (mft);
> +		  grub_free (ustr);
> +		  return init_file (mft, u32at (pos, 0));
> +		}
> +	    }
> +	}
> +      grub_free (ustr);
> +      pos += u16at (pos, 8);
> +    }
> +  return -1;
> +}
> +
> +static int
> +scan_dir (struct grub_ntfs_file *mft, char *fn,
> +	  int (*hook) (const char *filename, int dir))
> +{
> +  unsigned char *bitmap;
> +  struct grub_ntfs_attr attr, *at;
> +  char *cur_pos, *indx, *bmp;
> +  int bitmap_len, ret = 0;
> +
> +  if ((u16at (mft->buf, 0x16) & 2) == 0)
> +    {
> +      grub_error (GRUB_ERR_FILE_NOT_FOUND, "file not found");
> +      return 0;
> +    }
> +
> +  indx = NULL;
> +  bmp = NULL;
> +
> +  at = &attr;
> +  init_attr (at, mft);
> +  while (1)
> +    {
> +      if ((cur_pos = find_attr (at, AT_INDEX_ROOT)) == NULL)
> +	{
> +	  grub_error (GRUB_ERR_BAD_FS, "No $INDEX_ROOT");
> +	  goto fail;
> +	}
> +
> +      /* Resident, Namelen=4, Offset=0x18, Flags=0x00, Name="$I30" */
> +      if ((u32at (cur_pos, 8) != 0x180400) ||
> +	  (u32at (cur_pos, 0x18) != 0x490024) ||
> +	  (u32at (cur_pos, 0x1C) != 0x300033))
> +	continue;
> +      cur_pos += u16at (cur_pos, 0x14);
> +      if (*cur_pos != 0x30)	/* Not filename index */
> +	continue;
> +      break;
> +    }
> +
> +  cur_pos += 0x10;		/* Skip index root */
> +  ret = list_file (mft, fn, cur_pos + u16at (cur_pos, 0), hook);
> +  if (ret >= 0)
> +    goto done;
> +
> +  bitmap = NULL;
> +  bitmap_len = 0;
> +  free_attr (at);
> +  init_attr (at, mft);
> +  while ((cur_pos = find_attr (at, AT_BITMAP)) != NULL)
> +    {
> +      int ofs;
> +
> +      ofs = (unsigned char) cur_pos[0xA];
> +      /* Namelen=4, Name="$I30" */
> +      if ((cur_pos[9] == 4) &&
> +	  (u32at (cur_pos, ofs) == 0x490024) &&
> +	  (u32at (cur_pos, ofs + 4) == 0x300033))
> +	{
> +	  if ((at->flags & AF_ALST) && (cur_pos[8] == 0))
> +	    {
> +	      grub_error (GRUB_ERR_BAD_FS,
> +			  "$BITMAP should be non-resident when in attribute list");
> +	      goto fail;
> +	    }
> +	  if (cur_pos[8] == 0)
> +	    {
> +	      bitmap = (unsigned char *) (cur_pos + u16at (cur_pos, 0x14));
> +	      bitmap_len = u32at (cur_pos, 0x10);
> +	      break;
> +	    }
> +	  if (u32at (cur_pos, 0x28) > 4096)
> +	    {
> +	      grub_error (GRUB_ERR_BAD_FS, "Non-resident $BITMAP too large");
> +	      goto fail;
> +	    }
> +	  bmp = grub_malloc (u32at (cur_pos, 0x28));
> +	  if (bmp == NULL)
> +	    goto fail;
> +	  bitmap = (unsigned char *) bmp;
> +	  bitmap_len = u32at (cur_pos, 0x30);
> +	  if (!read_data (at, cur_pos, bmp, 0, u32at (cur_pos, 0x28), 0))
> +	    {
> +	      grub_error (GRUB_ERR_BAD_FS,
> +			  "Fails to read non-resident $BITMAP");
> +	      goto fail;
> +	    }
> +	  break;
> +	}
> +    }
> +
> +  free_attr (at);
> +  cur_pos = locate_attr (at, mft, AT_INDEX_ALLOCATION);
> +  while (cur_pos != NULL)
> +    {
> +      /* Non-resident, Namelen=4, Offset=0x40, Flags=0, Name="$I30" */
> +      if ((u32at (cur_pos, 8) == 0x400401) &&
> +	  (u32at (cur_pos, 0x40) == 0x490024) &&
> +	  (u32at (cur_pos, 0x44) == 0x300033))
> +	break;
> +      cur_pos = find_attr (at, AT_INDEX_ALLOCATION);
> +    }
> +
> +  if ((!cur_pos) && (bitmap))
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "$BITMAP without $INDEX_ALLOCATION");
> +      goto fail;
> +    }
> +
> +  if (bitmap)
> +    {
> +      unsigned long v, i;
> +
> +      indx = grub_malloc (mft->glob->idx_size << BLK_SHR);
> +      if (indx == NULL)
> +	goto fail;
> +
> +      v = 1;
> +      for (i = 0; i < (unsigned long) bitmap_len * 8; i++)
> +	{
> +	  if (*bitmap & v)
> +	    {
> +	      if ((!read_attr
> +		   (at, indx, i * (mft->glob->idx_size << BLK_SHR),
> +		    (mft->glob->idx_size << BLK_SHR), 0))
> +		  || (!fixup (mft->glob, indx, mft->glob->idx_size, "INDX")))
> +		goto fail;
> +	      ret =
> +		list_file (mft, fn, &indx[0x18 + u16at (indx, 0x18)], hook);
> +	      if (ret >= 0)
> +		goto done;
> +	    }
> +	  v <<= 1;
> +	  if (v >= 0x100)
> +	    {
> +	      v = 1;
> +	      bitmap++;
> +	    }
> +	}
> +    }
> +
> +fail:
> +  ret = (hook != NULL);
> +
> +done:
> +  free_attr (at);
> +  grub_free (indx);
> +  grub_free (bmp);
> +  return ret;
> +}
> +
> +static int
> +find_dir (struct grub_ntfs_file *mft, const char *path,
> +	  int (*hook) (const char *filename, int dir))
> +{
> +  char *next, *dirname, *save;
> +  int ret;
> +
> +  while (*path == '/')
> +    path++;
> +
> +  save = dirname = grub_strdup (path);
> +
> +  ret = 0;
> +  if (!init_file (mft, FILE_ROOT))
> +    goto fail;
> +
> +  while ((next = grub_strchr (dirname, '/')) != NULL)
> +    {
> +      *next = 0;
> +      ret = scan_dir (mft, dirname, NULL);
> +      if (!ret)
> +	goto fail;
> +      dirname = next + 1;
> +    }
> +  ret = scan_dir (mft, dirname, hook);
> +fail:
> +  grub_free (save);
> +  if ((!ret) && (!grub_errno))
> +    grub_error (GRUB_ERR_FILE_NOT_FOUND, "file not found");
> +  return ret;
> +}
> +
> +static struct grub_ntfs_glob *
> +grub_ntfs_mount (grub_disk_t disk)
> +{
> +  struct grub_ntfs_bpb bpb;
> +  struct grub_ntfs_glob *glob = 0;
> +
> +  if (!disk)
> +    goto fail;
> +
> +  glob = (struct grub_ntfs_glob *) grub_malloc (sizeof (*glob));
> +  if (!glob)
> +    goto fail;
> +
> +  grub_memset (glob, 0, sizeof (*glob));
> +
> +  glob->disk = disk;
> +
> +  /* Read the BPB.  */
> +  if (grub_disk_read (disk, 0, 0, sizeof (bpb), (char *) &bpb))
> +    goto fail;
> +
> +  if (grub_memcmp ((char *) &bpb.oem_name, "NTFS", 4))
> +    goto fail;
> +
> +  glob->blocksize = grub_le_to_cpu16 (bpb.bytes_per_sector);
> +  glob->spc = bpb.sectors_per_cluster * (glob->blocksize >> BLK_SHR);
> +
> +  if (bpb.clusters_per_mft > 0)
> +    glob->mft_size = glob->spc * bpb.clusters_per_mft;
> +  else
> +    glob->mft_size = 1 << (-bpb.clusters_per_mft - BLK_SHR);
> +
> +  if (bpb.clusters_per_index > 0)
> +    glob->idx_size = glob->spc * bpb.clusters_per_index;
> +  else
> +    glob->idx_size = 1 << (-bpb.clusters_per_index - BLK_SHR);
> +
> +  glob->mft_start = grub_le_to_cpu64 (bpb.mft_lcn) * glob->spc;
> +
> +  if ((glob->mft_size > MAX_MFT) || (glob->idx_size > MAX_IDX) ||
> +      (glob->spc > MAX_SPC) || (glob->spc > glob->idx_size))
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "large structure");
> +      goto fail;
> +    }
> +
> +  glob->mmft.glob = glob;
> +
> +  glob->mmft.buf = grub_malloc (glob->mft_size << BLK_SHR);
> +  if (!glob->mmft.buf)
> +    goto fail;
> +
> +  if (grub_disk_read
> +      (disk, glob->mft_start, 0, glob->mft_size << BLK_SHR, glob->mmft.buf))
> +    goto fail_1;
> +
> +  if (!fixup (glob, glob->mmft.buf, glob->mft_size, "FILE"))
> +    goto fail_1;
> +
> +  if (!locate_attr (&glob->mmft.attr, &glob->mmft, AT_DATA))
> +    goto fail_1;
> +
> +  return glob;
> +
> +fail_1:
> +  grub_free (glob->mmft.buf);
> +fail:

Why do you have two fail labels?

> +  grub_free (glob);
> +  if (grub_errno == GRUB_ERR_NONE)
> +    grub_error (GRUB_ERR_BAD_FS, "not a ntfs filesystem");
> +  return NULL;
> +}
> +
> +static grub_err_t
> +grub_ntfs_dir (grub_device_t device, const char *path,
> +	       int (*hook) (const char *filename, int dir))
> +{
> +  struct grub_ntfs_glob *glob = 0;
> +  struct grub_ntfs_file *mft = 0;
> +
> +#ifndef GRUB_UTIL
> +  grub_dl_ref (my_mod);
> +#endif
> +
> +  glob = grub_ntfs_mount (device->disk);
> +  if (!glob)
> +    goto fail;
> +
> +  mft = (struct grub_ntfs_file *) grub_malloc (sizeof (*mft));
> +  if (!mft)
> +    goto fail_1;
> +  grub_memset (mft, 0, sizeof (*mft));
> +  mft->glob = glob;
> +
> +  find_dir (mft, path, hook);
> +
> +  free_file (mft);
> +  grub_free (mft);
> +
> +fail_1:
> +  free_file (&glob->mmft);
> +  grub_free (glob);
> +
> +fail:

Same here.

> +#ifndef GRUB_UTIL
> +  grub_dl_unref (my_mod);
> +#endif
> +
> +  return grub_errno;
> +}
> +
> +static grub_err_t
> +grub_ntfs_open (grub_file_t file, const char *name)
> +{
> +  struct grub_ntfs_glob *glob = 0;
> +  struct grub_ntfs_file *mft = 0;
> +
> +#ifndef GRUB_UTIL
> +  grub_dl_ref (my_mod);
> +#endif
> +
> +  glob = grub_ntfs_mount (file->device->disk);
> +  if (!glob)
> +    goto fail;
> +
> +  mft = (struct grub_ntfs_file *) grub_malloc (sizeof (*mft));
> +  if (!mft)
> +    goto fail_1;
> +  grub_memset (mft, 0, sizeof (*mft));
> +  mft->glob = glob;
> +
> +  if (!find_dir (mft, name, NULL))
> +    goto fail_2;
> +
> +  if (!mft->attr.attr_cur)
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "Can\'t open directory");
> +      goto fail_2;
> +    }
> +  file->data = mft;
> +  file->size = mft->filemax;
> +
> +  return GRUB_ERR_NONE;
> +
> +fail_2:
> +  free_file (mft);
> +  grub_free (mft);
> +
> +fail_1:
> +  free_file (&glob->mmft);
> +  grub_free (glob);
> +fail:

Same here.

> +#ifndef GRUB_UTIL
> +  grub_dl_unref (my_mod);
> +#endif
> +
> +  return grub_errno;
> +}
> +
> +static grub_ssize_t
> +grub_ntfs_read (grub_file_t file, char *buf, grub_size_t len)
> +{
> +  struct grub_ntfs_file *mft;
> +
> +  mft = file->data;
> +  if ((!file->offset) && (file->read_hook))
> +    mft->attr.save_pos = 1;
> +  mft->read_hook = file->read_hook;
> +  read_attr (&mft->attr, buf, file->offset, len, 1);
> +  mft->read_hook = NULL;
> +  return (grub_errno) ? 0 : len;
> +}
> +
> +static grub_err_t
> +grub_ntfs_close (grub_file_t file)
> +{
> +  struct grub_ntfs_file *mft;
> +  struct grub_ntfs_glob *glob;
> +
> +  mft = file->data;
> +  glob = mft->glob;
> +
> +  free_file (mft);
> +  grub_free (mft);
> +  free_file (&glob->mmft);
> +  grub_free (glob);
> +
> +#ifndef GRUB_UTIL
> +  grub_dl_unref (my_mod);
> +#endif
> +
> +  return grub_errno;
> +}
> +
> +static grub_err_t
> +grub_ntfs_label (grub_device_t device, char **label)
> +{
> +  struct grub_ntfs_glob *glob;
> +  struct grub_ntfs_file *mft;
> +  char *pa;
> +
> +#ifndef GRUB_UTIL
> +  grub_dl_ref (my_mod);
> +#endif
> +
> +  *label = 0;
> +
> +  glob = grub_ntfs_mount (device->disk);
> +  if (!glob)
> +    goto fail;
> +
> +  mft = (struct grub_ntfs_file *) grub_malloc (sizeof (*mft));
> +  if (!mft)
> +    goto fail_1;
> +  grub_memset (mft, 0, sizeof (*mft));
> +  mft->glob = glob;
> +
> +  if (!find_dir (mft, "$VOLUME", NULL))
> +    goto fail_2;
> +
> +  free_attr (&mft->attr);
> +  init_attr (&mft->attr, mft);
> +  pa = find_attr (&mft->attr, AT_VOLUME_NAME);
> +  if ((pa) && (pa[8] == 0) && (u32at (pa, 0x10)))
> +    {
> +      char *buf;
> +      int len;
> +
> +      len = u32at (pa, 0x10) / 2;
> +      buf = grub_malloc (len * 4 + 1);
> +      pa += u16at (pa, 0x14);
> +      *grub_utf16_to_utf8 ((grub_uint8_t *) buf, (grub_uint16_t *) pa, len) =
> +	'\0';
> +      *label = buf;
> +    }
> +
> +fail_2:
> +  free_file (mft);
> +  grub_free (mft);
> +
> +fail_1:
> +  free_file (&glob->mmft);
> +  grub_free (glob);
> +
> +fail:

...

> +#ifndef GRUB_UTIL
> +  grub_dl_unref (my_mod);
> +#endif
> +
> +  return grub_errno;
> +}
> +
> +static struct grub_fs grub_ntfs_fs = {
> +  .name = "ntfs",
> +  .dir = grub_ntfs_dir,
> +  .open = grub_ntfs_open,
> +  .read = grub_ntfs_read,
> +  .close = grub_ntfs_close,
> +  .label = grub_ntfs_label,
> +  .next = 0
> +};
> +
> +GRUB_MOD_INIT (ntfs)
> +{
> +  grub_fs_register (&grub_ntfs_fs);
> +#ifndef GRUB_UTIL
> +  my_mod = mod;
> +#endif
> +}
> +
> +GRUB_MOD_FINI (ntfs)
> +{
> +  grub_fs_unregister (&grub_ntfs_fs);
> +}

Is at this state the entire state cleaned up?  I read something about
a cache, is it released?

--
Marco



