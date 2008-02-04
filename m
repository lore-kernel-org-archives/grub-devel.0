Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JM9sF-0004Xb-EZ
	for mharc-grub-devel@gnu.org; Mon, 04 Feb 2008 17:33:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JM9sD-0004Ts-F8
	for grub-devel@gnu.org; Mon, 04 Feb 2008 17:33:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JM9sC-0004SO-A0
	for grub-devel@gnu.org; Mon, 04 Feb 2008 17:33:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JM9sC-0004S5-5z
	for grub-devel@gnu.org; Mon, 04 Feb 2008 17:33:08 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JM9sC-00068g-2L
	for grub-devel@gnu.org; Mon, 04 Feb 2008 17:33:08 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JM9s7-0006i6-GE
	for grub-devel@gnu.org; Mon, 04 Feb 2008 23:33:06 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JM9qI-0007Qd-KY
	for grub-devel@gnu.org; Mon, 04 Feb 2008 23:31:10 +0100
Date: Mon, 4 Feb 2008 23:31:10 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080204223110.GB28299@thorin>
References: <ca0f59980802041251q67b6f4c3le5a42b7fd610f53@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980802041251q67b6f4c3le5a42b7fd610f53@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Mon, 04 Feb 2008 22:33:09 -0000

On Tue, Feb 05, 2008 at 04:51:43AM +0800, Bean wrote:
> Hi,
> 
> This patch add support for the udf filesystem.

Yay.  :-)

> 2007-02-04  Bean  <bean123ch@gmail.com>
> 
> 	* conf/common.rmk (pkgdata_MODULES): Add udf.mod.
> 	(udf_mod_SOURCES): New variable.
> 	(udf_mod_CFLAGS): Likewise.
> 	(udf_mod_LDFLAGS): Likewise.
> 	(grub_setup_SOURCES): Add fs/udf.c.
> 	(grub_fstest_SOURCES): Likewise.
> 
> 	* conf/i386-pc.rmk (grub_setup_SOURCES): Add fs/udf.c.
> 	(grub_emu_SOURCES): Likewise.
> 
> 	* conf/i386-efi.rmk (grub_emu_SOURCES): Likewise.
> 
> 	* conf/i386-ieee1275.rmk (grub_emu_SOURCES): Likewise.
> 
> 	* conf/i386-linuxbios.rmk (grub_emu_SOURCES): Likewise.
> 
> 	* conf/powerpc-ieee1275.rmk (grub_emu_SOURCES): Add fs/ntfs.c.

fs/ntfs.c ?

> +ifeq ($(enable_grub_fstest), yes)
> +bin_UTILITIES += grub-fstest
> +endif
> +
> +# For grub-fstest.
> +util/grub-fstest.c_DEPENDENCIES = grub_fstest_init.h
> +grub_fstest_SOURCES = util/grub-fstest.c util/hostfs.c util/misc.c 	\
> +	kern/file.c kern/device.c kern/disk.c kern/err.c kern/misc.c	\
> +	disk/host.c disk/loopback.c  normal/arg.c normal/misc.c		\
> +	io/gzio.c commands/hexdump.c commands/blocklist.c commands/ls.c \
> +	\
> +	fs/affs.c fs/cpio.c fs/ext2.c fs/fat.c fs/hfs.c			\
> +	fs/hfsplus.c fs/iso9660.c fs/udf.c fs/jfs.c fs/minix.c		\
> +	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c			\
> +	fs/ufs.c fs/xfs.c						\
> +	\
> +	kern/partition.c partmap/pc.c partmap/apple.c partmap/gpt.c 	\
> +	kern/fs.c kern/env.c fs/fshelp.c disk/lvm.c disk/raid.c	\
> +	grub_fstest_init.c

It seems your patch got accidentally mixed with other things.  Please can you
re-send?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


