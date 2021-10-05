Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mXmzm-0005kB-Fp
	for mharc-grub-devel@gnu.org; Tue, 05 Oct 2021 12:08:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49164)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mXmzb-0005hW-2Q
 for grub-devel@gnu.org; Tue, 05 Oct 2021 12:08:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:41467)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mXmzY-000287-RE
 for grub-devel@gnu.org; Tue, 05 Oct 2021 12:08:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34828 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2113271AbhJEQIR (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 5 Oct 2021 18:08:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 5 Oct 2021 18:08:10 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] docs: Add fuller accounting of make check prerequisites
Message-ID: <20211005160810.sp7qonjc3h7j2cou@tomti.i.net-space.pl>
References: <20211005054504.9990-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211005054504.9990-1-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 05 Oct 2021 16:08:37 -0000

On Tue, Oct 05, 2021 at 12:45:04AM -0500, Glenn Washburn wrote:
> Many of the prerequisites for exercising the full `make check' test suite

I would prefer if you are more consistent and use "" instead of `' or '' everywhere.

> have not been documented. This adds them along with a note that some tests
> require elevated privileges to run.
>
> Also add documentation on trusted sources for finding cross compiling tool
> chains.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
> Changes since v1
>
> * Add section on where to find cross compiling tool chains per Daniel's request.
> * Missed needed modules loop and we need fuse for ntfs and exfat (though on
>   very recent kernels the exfat module would be better to use).
> * Also, romfs, isofs, and squashfs are not required either because we don't
>   mount or use these images in loopback devices.
> * Need exfat-fuse for all but recent kernels. And exfatprogs is better
>   than exfat-utils (more compete support). But its a newer package, so
>   may not be available on older systems.
> * g++ package is needed to build some tests.
> * Gawk is not strictly needed, in that testing will work, but the process
>   will complain without it.
>
> ---
> Interdiff against v1:
>   diff --git a/INSTALL b/INSTALL
>   index 25e3740ff..bb086a902 100644
>   --- a/INSTALL
>   +++ b/INSTALL
>   @@ -46,6 +46,11 @@ need the following.
>    * Autoconf 2.63 or later
>    * Automake 1.11 or later
>
>   +Cross compiling tool chains can be found at the following trusted sites:
>   +
>   +* https://mirrors.kernel.org/pub/tools/crosstool/
>   +* https://toolchains.bootlin.com/
>   +
>    Prerequisites for make-check:
>
>    * qemu, specifically the binary 'qemu-system-ARCH' where ARCH is the
>   @@ -57,14 +62,17 @@ Prerequisites for make-check:
>    * mtools, FAT tools for EFI platforms
>
>    * If running a Linux kernel the following modules must be loaded:
>   -  - minix, hfs, mac-roman, hfsplus, exfat, reiserfs, xfs, f2fs, btrfs,
>   -    nilfs2, jfs, fat, ext4, udf, romfs, isofs, squashfs
>   +  - fuse, loop, minix, hfs, mac-roman, hfsplus, reiserfs, xfs, f2fs, btrfs,
>   +    nilfs2, jfs, fat, ext4, udf
>   +  - On newer kernels, the exfat kernel modules may be used instead of the
>   +    exfat FUSE filesystem.
>    * The following are debian named packages required mostly for the full
>      suite of filesystem testing (but some are needed by other tests as well
>      - tar, cpio, gzip, lzop, xz-utils, parted, util-linux, squashfs-tools,
>   -    zfs-fuse, dosfstools, exfat-utils, ntfs-3g, e2fsprogs, btrfs-progs,
>   +    zfs-fuse, dosfstools, exfatprogs, ntfs-3g, e2fsprogs, btrfs-progs,
>        xfsprogs, hfsprogs, recode, jfsutils, reiserfsprogs, udftools,
>   -    nilfs-tools, f2fs-tools, genromfs, attr
>   +    nilfs-tools, f2fs-tools, genromfs, attr, g++, gawk
>   +  - exfat-fuse, if not using the exfat kernel module
>
>    Note that `make check' will run and many tests may complete successfully
>    with only a subset of these prerequisites. However, some tests may be
>
>  INSTALL | 32 ++++++++++++++++++++++++++++++--
>  1 file changed, 30 insertions(+), 2 deletions(-)
>
> diff --git a/INSTALL b/INSTALL
> index 5e152b71f..bb086a902 100644
> --- a/INSTALL
> +++ b/INSTALL
> @@ -46,10 +46,37 @@ need the following.
>  * Autoconf 2.63 or later
>  * Automake 1.11 or later
>

I think you should add a sentence at the beginning of the file that packages
names are for Debian X and can be different for other distros.

> +Cross compiling tool chains can be found at the following trusted sites:

Could you list names of cross compiling packages for Debian X too?
I know at least gcc-aarch64-linux-gnu, gcc-arm-linux-gnueabihf,
gcc-mipsel-linux-gnu and mingw-w64.

The sites below should be listed as an option if the cross compilers are
not available for some architectures in a given distro.

> +* https://mirrors.kernel.org/pub/tools/crosstool/
> +* https://toolchains.bootlin.com/
> +
>  Prerequisites for make-check:
>
> -* qemu, specifically the binary 'qemu-system-i386'
> +* qemu, specifically the binary 'qemu-system-ARCH' where ARCH is the

Again, could you name relevant qemu packages...

> +  architecture GRUB has been built for
> +* OVMF, for EFI platforms

IIRC the packages are called simply "ovmf" for amd64 and "ovmf-ia32" for x86.

> +* OpenBIOS, for ieee1275 platforms

Could name OpenBIOS package?

>  * xorriso 1.2.9 or later, for grub-mkrescue and grub-shell
> +* wamerican, for grub-fs-tester
> +* mtools, FAT tools for EFI platforms
> +
> +* If running a Linux kernel the following modules must be loaded:
> +  - fuse, loop, minix, hfs, mac-roman, hfsplus, reiserfs, xfs, f2fs, btrfs,
> +    nilfs2, jfs, fat, ext4, udf
> +  - On newer kernels, the exfat kernel modules may be used instead of the
> +    exfat FUSE filesystem.
> +* The following are debian named packages required mostly for the full
> +  suite of filesystem testing (but some are needed by other tests as well
> +  - tar, cpio, gzip, lzop, xz-utils, parted, util-linux, squashfs-tools,
> +    zfs-fuse, dosfstools, exfatprogs, ntfs-3g, e2fsprogs, btrfs-progs,
> +    xfsprogs, hfsprogs, recode, jfsutils, reiserfsprogs, udftools,
> +    nilfs-tools, f2fs-tools, genromfs, attr, g++, gawk
> +  - exfat-fuse, if not using the exfat kernel module

I am OK with the grouping but I would prefer if you sort the names of
packages in alphabetical order in each group.

Daniel

