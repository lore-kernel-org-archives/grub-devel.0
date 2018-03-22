Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ez0eA-0006nV-5x
	for mharc-grub-devel@gnu.org; Thu, 22 Mar 2018 09:52:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50129)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ez0e8-0006lw-1T
	for grub-devel@gnu.org; Thu, 22 Mar 2018 09:52:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ez0e2-0005Vu-Vv
	for grub-devel@gnu.org; Thu, 22 Mar 2018 09:52:47 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:56142)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1ez0e2-0005S5-Jm
	for grub-devel@gnu.org; Thu, 22 Mar 2018 09:52:42 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1833245AbeCVNvU (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 22 Mar 2018 14:51:20 +0100
Date: Thu, 22 Mar 2018 14:51:20 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: nvinson234@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [GRUB PARTUUID PATCH V6 3/4] Add PARTUUID detection support to
	grub-probe
Message-ID: <20180322135120.GD7226@router-fw-old.local.net-space.pl>
References: <cover.1521398887.git.nvinson234@gmail.com>
	<ab074447c01db4fefa0cab2361b0c53a9aeb3a78.1521398887.git.nvinson234@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ab074447c01db4fefa0cab2361b0c53a9aeb3a78.1521398887.git.nvinson234@gmail.com>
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
X-List-Received-Date: Thu, 22 Mar 2018 13:52:49 -0000

On Sun, Mar 18, 2018 at 12:06:02PM -0700, Nicholas Vinson wrote:
> Add PARTUUID detection support grub-probe for MBR and GPT partition
> schemes.
>
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
> ---
>  util/grub-probe.c | 51 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 51 insertions(+)
>
> diff --git a/util/grub-probe.c b/util/grub-probe.c
> index 21cb80fbe..0ae73c591 100644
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

Define p here:
  grub_partition_t p = disk->partition;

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

Somthing is wrong with formating here and there. Please fix this.

> +	    grub_partition_t p = disk->partition;

Drop this...

> +	    disk->partition = p->parent;
> +
> +	    if (grub_disk_read (disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,
> +				sizeof(nt_disk_sig), &nt_disk_sig) == 0)
> +
> +		grub_printf ("%08x-%02x",
> +			     grub_le_to_cpu32(nt_disk_sig), 1 + p->number);
> +	    disk->partition = p;

...and above line...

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
> +
> +	  disk->partition = p;

...and above line...

> +	}

...and add this here:
    disk->partition = p;

Daniel

