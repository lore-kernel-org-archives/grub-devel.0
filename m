Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iFdgH-0005hC-Ni
	for mharc-grub-devel@gnu.org; Wed, 02 Oct 2019 08:24:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45181)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iFdgF-0005gn-NM
 for grub-devel@gnu.org; Wed, 02 Oct 2019 08:24:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iFdgE-0008Pl-M4
 for grub-devel@gnu.org; Wed, 02 Oct 2019 08:24:31 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:47187)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iFdgE-0008NY-B4
 for grub-devel@gnu.org; Wed, 02 Oct 2019 08:24:30 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58730 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1927396AbfJBMYY (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 2 Oct 2019 14:24:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 2 Oct 2019 14:24:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] probe: Support probing for msdos PARTUUID
Message-ID: <20191002122421.76hotiq3m6ceud3i@tomti.i.net-space.pl>
References: <20190930122759.11249-1-nvinson234@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190930122759.11249-1-nvinson234@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 02 Oct 2019 12:24:32 -0000

On Mon, Sep 30, 2019 at 08:27:59AM -0400, Nicholas Vinson wrote:
> Extend partition UUID probing support in GRUB core to display pseudo partition
> UUIDs for MBR (MSDOS) partitions.
>
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>

In general "Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>" but one nit below...

> ---
>  grub-core/commands/probe.c | 43 +++++++++++++++++++++++++-------------
>  1 file changed, 29 insertions(+), 14 deletions(-)
>
> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> index d2e7f662e..6d79810b4 100644
> --- a/grub-core/commands/probe.c
> +++ b/grub-core/commands/probe.c
> @@ -32,6 +32,7 @@
>  #include <grub/env.h>
>  #include <grub/extcmd.h>
>  #include <grub/i18n.h>
> +#include <grub/i386/pc/boot.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -104,26 +105,40 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
>      {
>        /* AAAABBBB-CCCC-DDDD-EEEE-FFFFFFFFFFFF + null terminator */
>        char val[37] = "none";
> -      if (dev->disk && dev->disk->partition &&
> -	  grub_strcmp(dev->disk->partition->partmap->name, "gpt") == 0)
> +      if (dev->disk && dev->disk->partition)
>  	{
> -	  struct grub_gpt_partentry entry;
>  	  struct grub_partition *p = dev->disk->partition;
>  	  grub_disk_t disk = grub_disk_open(dev->disk->name);
> +
>  	  if (!disk)
>  	    return grub_errno;
> -	  if (grub_disk_read(disk, p->offset, p->index, sizeof(entry), &entry))
> -	    return grub_errno;
> +	  if (grub_strcmp(dev->disk->partition->partmap->name, "gpt") == 0)
> +	    {
> +	      struct grub_gpt_partentry entry;
> +
> +	      if (grub_disk_read(disk,
> +				 p->offset, p->index, sizeof(entry), &entry))
> +		return grub_errno;
> +	      grub_gpt_part_guid_t *guid = &entry.guid;

I do not like variable definitions intermixed with the code. Please do
not do that. This time I will fix this before committing.

Daniel

