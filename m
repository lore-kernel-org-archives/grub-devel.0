Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dakjR-0003or-17
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2017 11:29:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39642)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dakjP-0003ol-Mj
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:29:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dakjL-00065y-MF
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:29:43 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:45528)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dakjL-00063G-9p
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:29:39 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1799322AbdG0P3g (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 27 Jul 2017 17:29:36 +0200
Date: Thu, 27 Jul 2017 17:29:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: leif.lindholm@linaro.org, grub-devel@gnu.org
Cc: ard.biesheuvel@linaro.org, lersek@redhat.com, agraf@suse.de,
	kraxel@redhat.com
Subject: Re: [PATCH 7/7] efi: change heap allocation type to
	GRUB_EFI_LOADER_CODE
Message-ID: <20170727152936.GI25491@router-fw-old.local.net-space.pl>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-8-leif.lindholm@linaro.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170612145341.3351-8-leif.lindholm@linaro.org>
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
X-List-Received-Date: Thu, 27 Jul 2017 15:29:44 -0000

On Mon, Jun 12, 2017 at 03:53:41PM +0100, Leif Lindholm wrote:
> With upcoming changes to EDK2, allocations of type EFI_LOADER_DATA may
> not return regions with execute ability. Since modules are loaded onto
> the heap, change the heap allocation type to GRUB_EFI_LOADER_CODE in
> order to permit execution on systems with this feature enabled.
>
> Closes: 50420
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/kern/efi/mm.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index 7b1763bc5..f27a48e68 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -404,7 +404,9 @@ add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
>  	  pages = required_pages;
>  	}
>
> -      addr = grub_efi_allocate_pages (start, pages);
> +      addr = grub_efi_allocate_pages_real (start, pages,
> +					   GRUB_EFI_ALLOCATE_ADDRESS,
> +					   GRUB_EFI_LOADER_CODE);

Is it really needed? Is any module exectued in place or does it contain
code ready to run out of the box?

Daniel

