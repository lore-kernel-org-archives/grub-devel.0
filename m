Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwb7Q-0007jN-PM
	for mharc-grub-devel@gnu.org; Wed, 20 Feb 2019 18:17:36 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43371)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gwb7N-0007hy-BJ
	for grub-devel@gnu.org; Wed, 20 Feb 2019 18:17:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gwb7M-0002Hz-2E
	for grub-devel@gnu.org; Wed, 20 Feb 2019 18:17:33 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49898)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gwb7L-0002Ga-Lj
	for grub-devel@gnu.org; Wed, 20 Feb 2019 18:17:32 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33024 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000420AbfBTU7U (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 20 Feb 2019 21:59:20 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 20 Feb 2019 21:59:17 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: grub-devel@gnu.org, Eric Snowberg <eric.snowberg@oracle.com>
Subject: Re: [PATCH] ieee1275: Include a.out header in assembly of sparc64
	boot loader
Message-ID: <20190220205917.rm7uwoh536dpe35w@tomti.i.net-space.pl>
References: <20190209133904.2885-1-glaubitz@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190209133904.2885-1-glaubitz@physik.fu-berlin.de>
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
X-List-Received-Date: Wed, 20 Feb 2019 23:17:35 -0000

On Sat, Feb 09, 2019 at 02:39:05PM +0100, John Paul Adrian Glaubitz wrote:
> Recent versions of binutils dropped support for the a.out and COFF
> formats on sparc64 targets. Since the boot loader on sparc64 is
> supposed to be an a.out binary and the a.out header entries are
> rather simple to calculate in our case, we just write the header
> ourselves instead of relying on external tools to do that.

I am OK with the approach but:
  - I would like to hear Eric's opinion about it;
    or even see his RB on the final version of the patch,
  - I have a few comments below.

> Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
> ---
> v2:
> - fix grammar in long description
> v3:
> - fix formatting in assembly code
> - update comment in boot loader for consistency
>
>  grub-core/Makefile.core.def            |  6 ++----
>  grub-core/boot/sparc64/ieee1275/boot.S | 18 +++++++++++++++---
>  include/grub/sparc64/ieee1275/boot.h   |  3 +--
>  3 files changed, 18 insertions(+), 9 deletions(-)
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index e16fb06ba..f9f845828 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -402,8 +402,7 @@ image = {
>    i386_qemu_ldflags = '$(TARGET_IMG_BASE_LDOPT),$(GRUB_BOOT_MACHINE_LINK_ADDR)';
>    i386_qemu_ccasflags = '-DGRUB_BOOT_MACHINE_LINK_ADDR=$(GRUB_BOOT_MACHINE_LINK_ADDR)';
>
> -  sparc64_ieee1275_objcopyflags = '-O a.out-sunos-big';
> -  sparc64_ieee1275_ldflags = ' -Wl,-Ttext=0x4000';
> +  sparc64_ieee1275_ldflags = ' -Wl,-Ttext=0x3fe0';

I would like to ask you to add the comment what this number means and
why this number.

>    objcopyflags = '-O binary';
>    enable = i386_pc;
> @@ -432,8 +431,7 @@ image = {
>    i386_pc_ldflags = '$(TARGET_IMG_BASE_LDOPT),0x7C00';
>
>    sparc64_ieee1275 = boot/sparc64/ieee1275/boot.S;
> -  sparc64_ieee1275_objcopyflags = '-O a.out-sunos-big';
> -  sparc64_ieee1275_ldflags = ' -Wl,-Ttext=0x4000';
> +  sparc64_ieee1275_ldflags = ' -Wl,-Ttext=0x3fe0';

Ditto.

>    sparc64_ieee1275_cppflags = '-DCDBOOT=1';
>
>    objcopyflags = '-O binary';
> diff --git a/grub-core/boot/sparc64/ieee1275/boot.S b/grub-core/boot/sparc64/ieee1275/boot.S
> index 9ea9b4e06..a534e1853 100644
> --- a/grub-core/boot/sparc64/ieee1275/boot.S
> +++ b/grub-core/boot/sparc64/ieee1275/boot.S
> @@ -21,6 +21,18 @@
>
>  	.text
>  	.align	4
> +	/* We're writing the a.out header ourselves as newer
> +	 * upstream versions of binutils no longer support
> +	 * the a.out format on sparc64.
> +	 */
> +	.word	0x1030107                        /* magic number */
> +	.word	512 - GRUB_BOOT_AOUT_HEADER_SIZE /* size of text segment */

Why 512 - GRUB_BOOT_AOUT_HEADER_SIZE? Please add the comment.

> +	.word	0                                /* size of initialized data */
> +	.word	0                                /* size of uninitialized data */
> +	.word	0                                /* size of symbol table || checksum */
> +	.word	_start                           /* entry point */
> +	.word	0                                /* size of text relocation */
> +	.word	0                                /* size of data relocation */

I assume that 0 means that we do not care. Could you say it somewhere in the comments?

>  	.globl	_start
>  _start:
>  	/* OF CIF entry point arrives in %o4 */
> @@ -41,9 +53,9 @@ pic_base:
>  	 * After loading in that block we will execute it by jumping to the
>  	 * load address plus the size of the prepended A.OUT header (32 bytes).
>  	 */
> -	.org GRUB_BOOT_MACHINE_BOOT_DEVPATH
> +	.org GRUB_BOOT_MACHINE_BOOT_DEVPATH + GRUB_BOOT_AOUT_HEADER_SIZE
>  boot_path:
> -	.org GRUB_BOOT_MACHINE_KERNEL_BYTE
> +	.org GRUB_BOOT_MACHINE_KERNEL_BYTE + GRUB_BOOT_AOUT_HEADER_SIZE
>  boot_path_end:
>  kernel_byte:		.xword (2 << 9)
>  kernel_address:		.word  GRUB_BOOT_MACHINE_KERNEL_ADDR
> @@ -52,7 +64,7 @@ kernel_address:		.word  GRUB_BOOT_MACHINE_KERNEL_ADDR
>  #define boot_path_end (_start + 1024)
>  #include <grub/offsets.h>
>
> -	.org 8
> +	.org 8 + GRUB_BOOT_AOUT_HEADER_SIZE

If you touch code like that please add comment why 8 + GRUB_BOOT_AOUT_HEADER_SIZE.
Or use a constant with meaningful name instead of 8.

Daniel

