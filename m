Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qChie-0000qv-1x
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 10:25:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qChid-0000qn-5E
 for grub-devel@gnu.org; Fri, 23 Jun 2023 10:24:59 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qChia-0000f3-WB
 for grub-devel@gnu.org; Fri, 23 Jun 2023 10:24:58 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53860 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2193127AbjFWOYy (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 23 Jun 2023 16:24:54 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 23 Jun 2023 16:24:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: "Baksik, Fred [USA]" <fred.baksik@mrcy.com>
Cc: grub-devel@gnu.org
Subject: Re: grub-2.06 fails to load 64bit Multiboot2 ELF with regions above
 4GiB
Message-ID: <20230623142453.fpjil55o6nktmaqt@tomti.i.net-space.pl>
References: <1d91e73944c94ae6b8f307127ee3b826@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
 <BN2P110MB1190647526DB7DF820B182F19258A@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <BN2P110MB1190647526DB7DF820B182F19258A@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Jun 2023 14:24:59 -0000

Hi,

On Fri, Jun 16, 2023 at 10:50:14AM +0000, Baksik, Fred [USA] via Grub-devel wrote:
>
> I tried report this issue to the bug-grub mailing list but didn’t see the Bug
> Tracker get updated.
> I’d like to get this reported so anyone else using multiboot2 to boot and
> embedded RTOS knows of this problem.
>  
> I also supplied a patch that fixes the issue.
>  
> Regards,
> Fred Baksik
> Sr Prin Software Engineer
> Systems | Mission
> Mercury Systems
> 6675 Shiloh Road East, Alpharetta, GA 30005
> +1_978.967.3405 office
>
> fred.baksik@mrcy.com | mrcy.com
>  
> From: Baksik, Fred [USA]
> Sent: Wednesday, May 24, 2023 9:14 AM
> To: bug-grub@gnu.org
> Subject: grub-2.06 fails to load 64bit Multiboot2 ELF with regions above 4GiB
>  
> GRUB2 fails to load a Multiboot2 ELF with loadable regions above 4GiB.  The
> error seen is “segment crosses 4 GiB border”.
>  
> The 4 GiB border check was added as part of “multiboot2: Add support for
> relocatable images” commit a620876e3b32e4ea0c9a7b3541fcb9a4dd4fb9eb.
> I believe this check should only apply when the multiboot2 image supports
> relocation via the MULTIBOOT_HEADER_TAG_RELOCATABLE tag.
>  
> Subject: [PATCH] multiboot2: check 4GiB limit for relocatable images only
>  
> ---
> grub-core/loader/multiboot_elfxx.c | 9 +++++----
> 1 file changed, 5 insertions(+), 4 deletions(-)
>  
> diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/
> multiboot_elfxx.c
> index f2318e0..0ac11f0 100644
> --- a/grub-core/loader/multiboot_elfxx.c
> +++ b/grub-core/loader/multiboot_elfxx.c
> @@ -92,10 +92,6 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>     highest_load = grub_max (highest_load, phdr(i)->p_paddr + phdr(i)-
> >p_memsz);
>        }
>  
> -#ifdef MULTIBOOT_LOAD_ELF64
> -  if (highest_load >= 0x100000000)
> -    return grub_error (GRUB_ERR_BAD_OS, "segment crosses 4 GiB border");
> -#endif
>  
>    if (mld->relocatable)
>      {
> @@ -106,6 +102,11 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>               (long) mld->align, mld->preference, load_size,
>               mld->avoid_efi_boot_services);
>  
> +#ifdef MULTIBOOT_LOAD_ELF64
> +      if (highest_load >= 0x100000000)
> +        return grub_error (GRUB_ERR_BAD_OS, "segment crosses 4 GiB border");
> +#endif
> +
>        if (load_size > mld->max_addr || mld->min_addr > mld->max_addr -
> load_size)
>     return grub_error (GRUB_ERR_BAD_OS, "invalid min/max address and/or load
> size");

Unfortunately your fix is incorrect. Here [1] is the explanation why.
The paragraph gives also some hints how to properly add 64-bit support
to the Multiboot2 protocol. I hope that helps.

Daniel

[1] https://www.gnu.org/software/grub/manual/multiboot2/multiboot.html#EFI-amd64-machine-state-with-boot-services-enabled

