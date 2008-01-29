Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJqsS-00043J-9w
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 08:51:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJqsQ-00042Q-Eb
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:51:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJqsP-000420-5V
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:51:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJqsP-00041w-0X
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:51:49 -0500
Received: from hs-out-0708.google.com ([64.233.178.251]
	helo=hs-out-2122.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJqsO-0000vQ-RB
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:51:49 -0500
Received: by hs-out-2122.google.com with SMTP id 55so2085470hsc.10
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 05:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=M60hM/fzZq3wtFmBI+GXuJQWS/D607DZEY1EEuhgli8=;
	b=FM1q9TJkn54vDubxsF+3KAJ0F/UykJJZHMEKbuXhzIUGmAB7k7kiVYlssUhO5IDxHxOUTO8hIMAxPaCcFbTSS8UUvmJCMZes8g/tkO/1KPN1jWdmYef7MiB8Q1V6aHPoPbOGcmtQbp9L0NiOpQZqPxLEg4u4ChwQmx+XswlO9LA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=p316mvzmtpofS8EYDigbcf4LC+B5pF6k3sG8dVUTkUnjCG9JdmpQOrGULruwu4OBj6T7nYoJE7sJMIa/6A3PX9ovV46/NOfVRQEgzRUZSBItHCIMUHQN6unl2xFJTqM/Sj1Lchr4b9Bz5JAqG+Nv4psVLlzhu8gedzxNpWB1Wys=
Received: by 10.110.3.15 with SMTP id 15mr2731643tic.51.1201614706201;
	Tue, 29 Jan 2008 05:51:46 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Tue, 29 Jan 2008 05:51:46 -0800 (PST)
Message-ID: <ca0f59980801290551w173ab7c9w97ea0e903344656f@mail.gmail.com>
Date: Tue, 29 Jan 2008 21:51:46 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080129134530.GE27435@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801040408l55d88017kf0ef8ea336216b8b@mail.gmail.com>
	<20080105115220.GF19370@thorin>
	<ca0f59980801050411k15fcb7cye5c83d9d7bc534b2@mail.gmail.com>
	<20080128104516.GA323@thorin>
	<ca0f59980801280648o20e0a9b3n2789c33488d03752@mail.gmail.com>
	<20080128172704.GB17624@thorin>
	<ca0f59980801280935r59ca7bc6la2ed0675686e6c68@mail.gmail.com>
	<20080128181355.GA19336@thorin>
	<ca0f59980801290218v1f9a51cm3625d0aa1e63ab1@mail.gmail.com>
	<20080129134530.GE27435@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: grub-fstest: debug tool for filesystem driver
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
X-List-Received-Date: Tue, 29 Jan 2008 13:51:50 -0000

On Jan 29, 2008 9:45 PM, Robert Millan <rmh@aybabtu.com> wrote:
>
> On Tue, Jan 29, 2008 at 06:18:35PM +0800, Bean wrote:
> > --- a/conf/i386-pc.rmk
> > +++ b/conf/i386-pc.rmk
> > @@ -61,6 +61,9 @@ sbin_UTILITIES = grub-setup grub-mkdevicemap grub-probe
> >  ifeq ($(enable_grub_emu), yes)
> >  sbin_UTILITIES += grub-emu
> >  endif
> > +ifeq ($(enable_grub_fstest), yes)
> > +bin_UTILITIES += grub-fstest
> > +endif
> >
> >  # For grub-mkimage.
> >  grub_mkimage_SOURCES = util/i386/pc/grub-mkimage.c util/misc.c \
> > @@ -139,6 +142,22 @@ grub_emu_SOURCES = commands/boot.c commands/cat.c
> > commands/cmp.c        \
> >
> >  grub_emu_LDFLAGS = $(LIBCURSES)
> >
> > +# For grub-fstest.
> > +util/grub-fstest.c_DEPENDENCIES = grub_fstest_init.h
> > +grub_fstest_SOURCES = util/grub-fstest.c util/hostfs.c util/misc.c   \
> > +     kern/file.c kern/device.c kern/disk.c kern/err.c kern/misc.c    \
> > +     disk/host.c disk/loopback.c  normal/arg.c normal/misc.c         \
> > +     io/gzio.c commands/hexdump.c commands/blocklist.c commands/ls.c \
> > +     \
> > +     fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c                 \
> > +     fs/hfsplus.c fs/iso9660.c fs/jfs.c fs/minix.c                   \
> > +     fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c                  \
> > +     fs/ufs.c fs/xfs.c                                               \
> > +     \
> > +     kern/partition.c partmap/pc.c partmap/apple.c partmap/gpt.c     \
> > +     kern/fs.c kern/env.c fs/fshelp.c disk/lvm.c disk/raid.c \
> > +     grub_fstest_init.c
> > +
>
> Can this be in common.rmk ?

it seems so, all the required modules are platform independent.

-- 
Bean


