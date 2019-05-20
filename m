Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hSgdu-0002yV-35
	for mharc-grub-devel@gnu.org; Mon, 20 May 2019 07:39:46 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54399)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hSgdr-0002yP-Mz
	for grub-devel@gnu.org; Mon, 20 May 2019 07:39:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hSgdp-0007ev-MM
	for grub-devel@gnu.org; Mon, 20 May 2019 07:39:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60779)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hSgdn-0007Yr-Pu
	for grub-devel@gnu.org; Mon, 20 May 2019 07:39:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54202 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1908516AbfETLj2 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 20 May 2019 13:39:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 20 May 2019 13:39:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Jacob Kroon <jacob.kroon@gmail.com>
Cc: grub-devel@gnu.org, pmenzel@molgen.mpg.de
Subject: Re: [PATCH v7] probe: Support probing for partition UUID with
	--part-uuid
Message-ID: <20190520113925.cesn6vdum5pa7ek5@tomti.i.net-space.pl>
References: <20190515190443.15702-1-jacob.kroon@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190515190443.15702-1-jacob.kroon@gmail.com>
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
X-List-Received-Date: Mon, 20 May 2019 11:39:44 -0000

CC-ing Paul.

On Wed, May 15, 2019 at 09:04:43PM +0200, Jacob Kroon wrote:
> Linux supports root=PARTUUID=<partuuid> boot argument, so add
> support for probing it. Compared to the fs UUID, the partition
> UUID does not change when reformatting a partition.
>
> For now, only disks using a GPT partition table are supported.
>
> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Paul, is your RB valid for v7?

> ---
>  docs/grub.texi             |  4 +++-
>  grub-core/commands/probe.c | 34 ++++++++++++++++++++++++++++++++++
>  2 files changed, 37 insertions(+), 1 deletion(-)
>
> Changes since v6:
>  * Mention GPT restriction in manual
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 308b25074..fc12fc775 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -4771,9 +4771,11 @@ a rest.
>  @node probe
>  @subsection probe
>
> -@deffn Command probe [@option{--set} var] @option{--driver}|@option{--partmap}|@option{--fs}|@option{--fs-uuid}|@option{--label} device
> +@deffn Command probe [@option{--set} var] @option{--driver}|@option{--partmap}|@option{--fs}|@option{--fs-uuid}|@option{--label}|@option{--part-uuid} device
>  Retrieve device information. If option @option{--set} is given, assign result
>  to variable @var{var}, otherwise print information on the screen.
> +
> +The option @option{--part-uuid} is currently only implemented for GPT-formatted disks.
>  @end deffn
>
>
> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> index 95d272287..d2e7f662e 100644
> --- a/grub-core/commands/probe.c
> +++ b/grub-core/commands/probe.c
> @@ -24,6 +24,7 @@
>  #include <grub/device.h>
>  #include <grub/disk.h>
>  #include <grub/partition.h>
> +#include <grub/gpt_partition.h>
>  #include <grub/net.h>
>  #include <grub/fs.h>
>  #include <grub/file.h>
> @@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =
>      {"fs",		'f', 0, N_("Determine filesystem type."), 0, 0},
>      {"fs-uuid",		'u', 0, N_("Determine filesystem UUID."), 0, 0},
>      {"label",		'l', 0, N_("Determine filesystem label."), 0, 0},
> +    {"part-uuid",	0,   0, N_("Determine partition UUID."), 0, 0},
>      {0, 0, 0, 0, 0, 0}
>    };
>
> @@ -98,6 +100,38 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
>        grub_device_close (dev);
>        return GRUB_ERR_NONE;
>      }
> +  if (state[6].set)
> +    {
> +      /* AAAABBBB-CCCC-DDDD-EEEE-FFFFFFFFFFFF + null terminator */
> +      char val[37] = "none";
> +      if (dev->disk && dev->disk->partition &&
> +	  grub_strcmp(dev->disk->partition->partmap->name, "gpt") == 0)
> +	{
> +	  struct grub_gpt_partentry entry;
> +	  struct grub_partition *p = dev->disk->partition;
> +	  grub_disk_t disk = grub_disk_open(dev->disk->name);
> +	  if (!disk)
> +	    return grub_errno;
> +	  if (grub_disk_read(disk, p->offset, p->index, sizeof(entry), &entry))
> +	    return grub_errno;
> +	  grub_disk_close(disk);
> +	  grub_gpt_part_guid_t *guid = &entry.guid;
> +	  grub_snprintf (val, sizeof(val),
> +			 "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
> +			 grub_le_to_cpu32 (guid->data1),
> +			 grub_le_to_cpu16 (guid->data2),
> +			 grub_le_to_cpu16 (guid->data3),
> +			 guid->data4[0], guid->data4[1], guid->data4[2],
> +			 guid->data4[3], guid->data4[4], guid->data4[5],
> +			 guid->data4[6], guid->data4[7]);
> +	}
> +      if (state[0].set)
> +	grub_env_set (state[0].arg, val);
> +      else
> +	grub_printf ("%s", val);
> +      grub_device_close (dev);
> +      return GRUB_ERR_NONE;
> +    }
>    fs = grub_fs_probe (dev);
>    if (! fs)
>      return grub_errno;
> --
> 2.20.1

