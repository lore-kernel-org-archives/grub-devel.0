Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1drzSe-0005Vl-Ui
	for mharc-grub-devel@gnu.org; Wed, 13 Sep 2017 00:39:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60383)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1drzSa-0005Vd-Qk
	for grub-devel@gnu.org; Wed, 13 Sep 2017 00:39:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1drzSV-0004P9-RM
	for grub-devel@gnu.org; Wed, 13 Sep 2017 00:39:36 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:38861)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1drzSV-0004OU-G6
	for grub-devel@gnu.org; Wed, 13 Sep 2017 00:39:31 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1806255AbdIMEjL (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 13 Sep 2017 06:39:11 +0200
Date: Wed, 13 Sep 2017 06:39:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 3/4] efi: add central copy of grub_efi_find_mmap_size
Message-ID: <20170913043911.GC17930@router-fw-old.local.net-space.pl>
References: <20170905204114.9462-1-leif.lindholm@linaro.org>
	<20170905204114.9462-4-leif.lindholm@linaro.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170905204114.9462-4-leif.lindholm@linaro.org>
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
X-List-Received-Date: Wed, 13 Sep 2017 04:39:38 -0000

On Tue, Sep 05, 2017 at 09:41:13PM +0100, Leif Lindholm wrote:
> There are several implementations of this function in the tree.
> Add a central version in grub-core/efi/mm.c.
>
> Taken from grub-core/loader/i386/linux.c, changing some hard-coded constants
> to use macros from efi/memory.h.

I am OK with the idea but...

> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/kern/efi/mm.c | 47 +++++++++++++++++++++++++++++++++++++++++++++++
>  include/grub/efi/efi.h  |  1 +
>  2 files changed, 48 insertions(+)
>
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index ac2a4c556..8795aa1e0 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -218,6 +218,53 @@ grub_efi_finish_boot_services (grub_efi_uintn_t *outbuf_size, void *outbuf,
>    return GRUB_ERR_NONE;
>  }
>
> +/* To obtain the UEFI memory map, we must pass a buffer of sufficient size
> +   to hold the entire map. This function returns a sane start value for
> +   buffer size.  */
> +grub_efi_uintn_t
> +grub_efi_find_mmap_size (void)
> +{
> +  static grub_efi_uintn_t mmap_size = 0;
> +
> +  if (mmap_size != 0)
> +    return mmap_size;

What will happen if memory will be fragmented further after this call
and number of memory map entries increases above mmap_size?

> +  mmap_size = 1 * GRUB_EFI_PAGE_SIZE;
> +  while (1)
> +    {
> +      int ret;
> +      grub_efi_memory_descriptor_t *mmap;
> +      grub_efi_uintn_t desc_size;
> +      grub_efi_uintn_t cur_mmap_size = mmap_size;
> +
> +      mmap = grub_malloc (cur_mmap_size);
> +      if (! mmap)
> +	return 0;
> +
> +      ret = grub_efi_get_memory_map (&cur_mmap_size, mmap, 0, &desc_size, 0);
> +      grub_free (mmap);
> +
> +      if (ret < 0)
> +	{
> +	  grub_error (GRUB_ERR_IO, "cannot get memory map");
> +	  return 0;
> +	}
> +      else if (ret > 0)
> +	break;
> +
> +      if (mmap_size < cur_mmap_size)
> +	mmap_size = cur_mmap_size;
> +      mmap_size += GRUB_EFI_PAGE_SIZE;
> +    }
> +
> +  /* Increase the size a bit for safety, because GRUB allocates more on
> +     later, and EFI itself may allocate more.  */
> +  mmap_size += 3 * GRUB_EFI_PAGE_SIZE;
> +
> +  mmap_size = ALIGN_UP (mmap_size, GRUB_EFI_PAGE_SIZE);

I prefer if you do something like that:

map_size = 0;

if (grub_efi_get_memory_map (&map_size, NULL, NULL, &desc_size, 0) < 0)
{
  grub_error (GRUB_ERR_IO, "cannot get EFI memory map size");
  return 0;
}

return ALIGN_UP (map_size + GRUB_EFI_PAGE_SIZE, GRUB_EFI_PAGE_SIZE);

Daniel

