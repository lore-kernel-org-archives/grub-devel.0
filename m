Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fT73G-0002y1-1l
	for mharc-grub-devel@gnu.org; Wed, 13 Jun 2018 10:47:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52193)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fT73B-0002ua-TY
	for grub-devel@gnu.org; Wed, 13 Jun 2018 10:47:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fT738-0004V5-Ho
	for grub-devel@gnu.org; Wed, 13 Jun 2018 10:47:05 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:36385)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fT737-0004By-Jl
	for grub-devel@gnu.org; Wed, 13 Jun 2018 10:47:02 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1844563AbeFMObn (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 13 Jun 2018 16:31:43 +0200
Date: Wed, 13 Jun 2018 16:31:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: alexander.boettcher@genode-labs.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] mbi: use per segment a separate relocator chunk
Message-ID: <20180613143143.GA31422@router-fw-old.local.net-space.pl>
References: <6ea5706c-4003-c0d2-eab2-1d7da704182c@genode-labs.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6ea5706c-4003-c0d2-eab2-1d7da704182c@genode-labs.com>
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
X-List-Received-Date: Wed, 13 Jun 2018 14:47:08 -0000

On Tue, Jun 12, 2018 at 08:19:35PM +0200, Alexander Boettcher wrote:
> Instead of setting up a all comprising relocator chunk for all segments,
> use per segment a separate relocator chunk.
>
> If the ELF is non-relocatable, a single relocator chunk will comprise memory

s/If/Currently, if/

> (between the segments) which gets overridden by the relst() invocation of the
> movers code in grub_relocator16/32/64_boot().
>

Please drop this empty line and start next sentence immediately behind previous one.

> The overridden memory may contain reserved ranges like VGA memory or ACPI
> tables, which leads to strange boot behaviour.

s/leads/may lead to crashes or at least/

> Signed-off-by: Alexander Boettcher <alexander.boettcher@genode-labs.com>
> ---
>  grub-core/loader/multiboot_elfxx.c | 58 +++++++++++++++++++++++---------------
>  1 file changed, 36 insertions(+), 22 deletions(-)
>
> diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/multiboot_elfxx.c
> index 67daf59..f493b0a 100644
> --- a/grub-core/loader/multiboot_elfxx.c
> +++ b/grub-core/loader/multiboot_elfxx.c
> @@ -57,9 +57,9 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>    char *phdr_base;
>    grub_err_t err;
>    grub_relocator_chunk_t ch;
> -  grub_uint32_t load_offset, load_size;
> +  grub_uint32_t load_offset = 0, load_size;
>    int i;
> -  void *source;
> +  void *source = NULL;
>
>    if (ehdr->e_ident[EI_MAG0] != ELFMAG0
>        || ehdr->e_ident[EI_MAG1] != ELFMAG1
> @@ -97,10 +97,13 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>      return grub_error (GRUB_ERR_BAD_OS, "segment crosses 4 GiB border");
>  #endif
>
> -  load_size = highest_load - mld->link_base_addr;
> -
>    if (mld->relocatable)
>      {
> +      load_size = highest_load - mld->link_base_addr;
> +
> +      grub_dprintf ("multiboot_loader", "align=0x%lx, preference=0x%x, load_size=0x%x avoid_efi_boot_services=%d\n",
> +		    (long) mld->align, mld->preference, load_size, mld->avoid_efi_boot_services);

Too long line and lack of ",". I would like to see this:

         grub_dprintf ("multiboot_loader", "align=0x%lx, preference=0x%x, "
                       "load_size=0x%x, avoid_efi_boot_services=%d\n",
                       (long) mld->align, mld->preference, load_size,
                       mld->avoid_efi_boot_services);

>        if (load_size > mld->max_addr || mld->min_addr > mld->max_addr - load_size)
>  	return grub_error (GRUB_ERR_BAD_OS, "invalid min/max address and/or load size");
>
> @@ -108,27 +111,21 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>  					      mld->min_addr, mld->max_addr - load_size,
>  					      load_size, mld->align ? mld->align : 1,
>  					      mld->preference, mld->avoid_efi_boot_services);
> -    }
> -  else
> -    err = grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT (relocator), &ch,
> -					   mld->link_base_addr, load_size);
>
> -  if (err)
> -    {
> -      grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS image\n");
> -      return err;
> -    }
> +      if (err)
> +        {
> +          grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS image\n");
> +          return err;
> +        }
>
> -  mld->load_base_addr = get_physical_target_address (ch);
> -  source = get_virtual_current_address (ch);
> +      mld->load_base_addr = get_physical_target_address (ch);
> +      source = get_virtual_current_address (ch);
> +    }
> +  else
> +    mld->load_base_addr = mld->link_base_addr;
>
>    grub_dprintf ("multiboot_loader", "link_base_addr=0x%x, load_base_addr=0x%x, "
> -		"load_size=0x%x, relocatable=%d\n", mld->link_base_addr,
> -		mld->load_base_addr, load_size, mld->relocatable);
> -
> -  if (mld->relocatable)
> -    grub_dprintf ("multiboot_loader", "align=0x%lx, preference=0x%x, avoid_efi_boot_services=%d\n",
> -		  (long) mld->align, mld->preference, mld->avoid_efi_boot_services);
> +		"relocatable=%d\n", mld->link_base_addr, mld->load_base_addr, mld->relocatable);

I think that this would be much better:
       grub_dprintf ("multiboot_loader", "relocatable=%d, link_base_addr=0x%x, "
                     "load_base_addr=0x%x\n", mld->relocatable,
		     mld->link_base_addr, mld->load_base_addr);

As I you can see mostly nitpicks. So, I think that after next
iteration everything will be OK.

Thank you for doing the work.

Daniel

