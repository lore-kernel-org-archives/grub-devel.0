Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMFgl-0008Hj-Rh
	for mharc-grub-devel@gnu.org; Mon, 04 Feb 2008 23:45:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMFgk-0008Fs-ID
	for grub-devel@gnu.org; Mon, 04 Feb 2008 23:45:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMFgi-0008Ek-VF
	for grub-devel@gnu.org; Mon, 04 Feb 2008 23:45:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMFgi-0008Eh-RE
	for grub-devel@gnu.org; Mon, 04 Feb 2008 23:45:40 -0500
Received: from ti-out-0910.google.com ([209.85.142.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JMFgj-0002kw-AH
	for grub-devel@gnu.org; Mon, 04 Feb 2008 23:45:41 -0500
Received: by ti-out-0910.google.com with SMTP id a20so184948tia.10
	for <grub-devel@gnu.org>; Mon, 04 Feb 2008 20:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=VJPZ79n/Q69x+9gC5GkIBGH7OqddqQ7RHhBXWarJHJE=;
	b=cFj3SaMnriit8p6txbWadTaBtS7n1DmNqhK8afJYDDiGBoWv6RAaBGg1mQttWcDOJ+fUVjgdTXQE4gxTAoOIrknP2BfvMjoDAC5o/4K4EOJkZ/nwaE3Bdg3xZIb0Rb+QTF2D6rckZipV2pa331rfIhANoxiYsjRPhjyWGA7v0XA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=rhHe2/Vb4WzaAZR8odKFmymya6SxXjrTDbgVPlWPCFBbuK25D9fFjYxv7g18a3qVDEbubRJ4d6SWkew1yijqb/2hFlO8oJaQ+yZukGF5LaJJfxdFTOgg9aq6Bm5nrp+mKHjWtnLVdRyk9YQW4LuNmLyY1X0+IZ81CZojCLlsEXg=
Received: by 10.110.52.5 with SMTP id z5mr3599346tiz.17.1202186737361;
	Mon, 04 Feb 2008 20:45:37 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Mon, 4 Feb 2008 20:45:37 -0800 (PST)
Message-ID: <ca0f59980802042045m36723379gef677efd7534fc79@mail.gmail.com>
Date: Tue, 5 Feb 2008 12:45:37 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080204223110.GB28299@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802041251q67b6f4c3le5a42b7fd610f53@mail.gmail.com>
	<20080204223110.GB28299@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] udf filesystem driver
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
X-List-Received-Date: Tue, 05 Feb 2008 04:45:42 -0000

On Feb 5, 2008 6:31 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Feb 05, 2008 at 04:51:43AM +0800, Bean wrote:
> > Hi,
> >
> > This patch add support for the udf filesystem.
>
> Yay.  :-)
>
> > 2007-02-04  Bean  <bean123ch@gmail.com>
> >
> >       * conf/common.rmk (pkgdata_MODULES): Add udf.mod.
> >       (udf_mod_SOURCES): New variable.
> >       (udf_mod_CFLAGS): Likewise.
> >       (udf_mod_LDFLAGS): Likewise.
> >       (grub_setup_SOURCES): Add fs/udf.c.
> >       (grub_fstest_SOURCES): Likewise.
> >
> >       * conf/i386-pc.rmk (grub_setup_SOURCES): Add fs/udf.c.
> >       (grub_emu_SOURCES): Likewise.
> >
> >       * conf/i386-efi.rmk (grub_emu_SOURCES): Likewise.
> >
> >       * conf/i386-ieee1275.rmk (grub_emu_SOURCES): Likewise.
> >
> >       * conf/i386-linuxbios.rmk (grub_emu_SOURCES): Likewise.
> >
> >       * conf/powerpc-ieee1275.rmk (grub_emu_SOURCES): Add fs/ntfs.c.
>
> fs/ntfs.c ?

the changelog was modified from the ntfs patch, i forget to change this line.

>
> > +ifeq ($(enable_grub_fstest), yes)
> > +bin_UTILITIES += grub-fstest
> > +endif
> > +
> > +# For grub-fstest.
> > +util/grub-fstest.c_DEPENDENCIES = grub_fstest_init.h
> > +grub_fstest_SOURCES = util/grub-fstest.c util/hostfs.c util/misc.c   \
> > +     kern/file.c kern/device.c kern/disk.c kern/err.c kern/misc.c    \
> > +     disk/host.c disk/loopback.c  normal/arg.c normal/misc.c         \
> > +     io/gzio.c commands/hexdump.c commands/blocklist.c commands/ls.c \
> > +     \
> > +     fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c                 \
> > +     fs/hfsplus.c fs/iso9660.c fs/udf.c fs/jfs.c fs/minix.c          \
> > +     fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c                  \
> > +     fs/ufs.c fs/xfs.c                                               \
> > +     \
> > +     kern/partition.c partmap/pc.c partmap/apple.c partmap/gpt.c     \
> > +     kern/fs.c kern/env.c fs/fshelp.c disk/lvm.c disk/raid.c \
> > +     grub_fstest_init.c
>
> It seems your patch got accidentally mixed with other things.  Please can you
> re-send?

last time i commit the fstest patch, i put it in the end of
common.rmk, but it seems it's better to put alongside grub-proble, so
i move it in this patch.


-- 
Bean


