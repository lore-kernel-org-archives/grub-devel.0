Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eoBys-0006sb-92
	for mharc-grub-devel@gnu.org; Tue, 20 Feb 2018 12:45:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48178)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eoByo-0006pQ-UM
	for grub-devel@gnu.org; Tue, 20 Feb 2018 12:45:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eoByl-00049p-OZ
	for grub-devel@gnu.org; Tue, 20 Feb 2018 12:45:26 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:42322)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1eoByl-00046u-4O
	for grub-devel@gnu.org; Tue, 20 Feb 2018 12:45:23 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1828152AbeBTRl4 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 20 Feb 2018 18:41:56 +0100
Date: Tue, 20 Feb 2018 18:41:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: nvinson234@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [GRUB PARTUUID PATCH V5 2/3] Add PARTUUID detection support to
	grub-probe
Message-ID: <20180220174156.GG29532@router-fw-old.local.net-space.pl>
References: <20180204194737.22662-1-nvinson234@gmail.com>
	<20180204194737.22662-3-nvinson234@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180204194737.22662-3-nvinson234@gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Tue, 20 Feb 2018 17:45:28 -0000

On Sun, Feb 04, 2018 at 11:47:36AM -0800, Nicholas Vinson wrote:
> Add PARTUUID detection support grub-probe for MBR and GPT partition
> schemes.  The Linux kernel supports mounting the root filesystem by
> Linux device name or by the Partition [GU]UID.  GRUB's mkconfig,
> however, currently only supports specifing the rootfs in the kernel
> command-line by Linux device name unless an initramfs is also present.
> When an initramfs is present GRUB's mkconfig will set the kernel's root
> parameter value to either the Linux device name or to the filesystem
> [GU]UID.
>
> Therefore, the only way to protect a Linux system from failing to boot
> when its Linux storage device names change is to either manually edit
> grub.cfg or /etc/default/grub and append root=PARTUUID=xxx to the
> command-line or create an initramfs that understands how to mount
> devices by filesystem [G]UID and let grub-mkconfig pass the filesystem
> [GU]UID to the initramfs.
>
> The goal of this patch set is to enable root=PARTUUID=xxx support in
> grub-mkconfig, so that users don't have to manually edit
> /etc/default/grub or grub.cfg, or create an initramfs for the sole
> purpose of having a robust bootloader configuration for Linux.
> ---
>  util/grub-probe.c | 51 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 51 insertions(+)
>
> diff --git a/util/grub-probe.c b/util/grub-probe.c
> index 21cb80fbe..3656e32e8 100644
> --- a/util/grub-probe.c
> +++ b/util/grub-probe.c
> @@ -28,6 +28,7 @@
>  #include <grub/partition.h>
>  #include <grub/msdos_partition.h>
>  #include <grub/gpt_partition.h>
> +#include <grub/i386/pc/boot.h>
>  #include <grub/emu/hostdisk.h>
>  #include <grub/emu/getroot.h>
>  #include <grub/term.h>
> @@ -62,6 +63,7 @@ enum {
>    PRINT_DRIVE,
>    PRINT_DEVICE,
>    PRINT_PARTMAP,
> +  PRINT_PARTUUID,
>    PRINT_ABSTRACTION,
>    PRINT_CRYPTODISK_UUID,
>    PRINT_HINT_STR,
> @@ -85,6 +87,7 @@ static const char *targets[] =
>      [PRINT_DRIVE]              = "drive",
>      [PRINT_DEVICE]             = "device",
>      [PRINT_PARTMAP]            = "partmap",
> +    [PRINT_PARTUUID]           = "partuuid",
>      [PRINT_ABSTRACTION]        = "abstraction",
>      [PRINT_CRYPTODISK_UUID]    = "cryptodisk_uuid",
>      [PRINT_HINT_STR]           = "hints_string",
> @@ -181,6 +184,48 @@ probe_partmap (grub_disk_t disk, char delim)
>      }
>  }
>
> +static void
> +probe_partuuid (grub_disk_t disk, char delim)
> +{
> +  /*
> +   * Nested partitions not supported for now.
> +   * Non-nested partitions must have disk->partition->parent == NULL
> +   */
> +  if (disk->partition && disk->partition->parent == NULL)
> +    {
> +      if (strcmp(disk->partition->partmap->name, "msdos") == 0)
> +	{
> +	    /*
> +	     * The partition GUID for MSDOS is the partition number (starting
> +	     * with 1) prepended with the NT disk signature.
> +	     */
> +            grub_uint32_t nt_disk_sig;

Here you use spaces...

> +	    grub_partition_t p = disk->partition;

...and here tab and spaces. I prefer the latter.
Please fix this.

> +	    disk->partition = p->parent;
> +
> +	    if (grub_disk_read (disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,
> +				sizeof(nt_disk_sig), &nt_disk_sig) == 0)
> +	      {
> +		grub_printf ("%08x-%02x",
> +			     grub_le_to_cpu32(nt_disk_sig), 1 + p->number);
> +	      }

These curly brackets are not needed. Please remove them and leave empty
line before next instruction.

> +	    disk->partition = p;
> +	}
> +      else if (strcmp(disk->partition->partmap->name, "gpt") == 0)
> +	{
> +	  grub_partition_t p = disk->partition;
> +	  struct grub_gpt_partentry gptdata;
> +
> +	  disk->partition = p->parent;
> +
> +	  if (grub_disk_read (disk, p->offset, p->index,
> +			      sizeof(gptdata), &gptdata) == 0)
> +	    print_gpt_guid(gptdata.guid);

Please add empty line here.

> +	  disk->partition = p;
> +	}
> +    }
> +}
> +

Otherwise patch LGMT.

Daniel

