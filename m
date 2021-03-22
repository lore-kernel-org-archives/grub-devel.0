Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOMym-0005bU-Cd
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2021 12:00:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43606)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lOMyf-0005X6-5b
 for grub-devel@gnu.org; Mon, 22 Mar 2021 12:00:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:36994)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lOMyc-0007Yh-M8
 for grub-devel@gnu.org; Mon, 22 Mar 2021 12:00:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42302 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2097534AbhCVQAR (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 22 Mar 2021 17:00:17 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 22 Mar 2021 17:00:15 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vincent =?iso-8859-1?Q?Stehl=E9?= <vincent.stehle@laposte.net>
Cc: grub-devel@gnu.org, Grant Likely <grant.likely@arm.com>,
 Peter Jones <pjones@redhat.com>, Leif Lindholm <leif@nuviainc.com>
Subject: Re: [PATCH] arm/efi: fix ram base detection
Message-ID: <20210322160015.sfpzc52twysubybe@tomti.i.net-space.pl>
References: <20210312165455.22346-1-vincent.stehle@laposte.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20210312165455.22346-1-vincent.stehle@laposte.net>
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
X-List-Received-Date: Mon, 22 Mar 2021 16:00:27 -0000

On Fri, Mar 12, 2021 at 05:54:55PM +0100, Vincent Stehlé via Grub-devel wrote:
> On 32b Arm platforms, grub allocates memory for the initrd in the first
> 512MB of DRAM. To do so, the grub_efi_get_ram_base() function will be
> called to compute the DRAM base. Currently this function returns the lowest
> start address of all memory regions with attribute write-back.
>
> However, if for example a small memory region with type reserved and
> attribute write-back is present at the bottom of the memory map, it will be
> chosen as DRAM base and initrd memory allocation will fail with:
>
>   error: out of memory.
>
>   Press any key to continue...
>
> This is indeed the case with qemu arm machine virt when the secure world is
> enabled and TF-A and OP-TEE are used. The secure world firmware will
> reserve secure memory, resulting in the following EFI memory map:
>
>   Type      Physical start  - end             #Pages        Size Attributes
>   reserved  000000000e100000-000000000effffff 00000f00     15MiB WB
>   conv-mem  0000000040000000-0000000047ef9fff 00007efa 130024KiB WB
>   ACPI-rec  0000000047efa000-0000000047f05fff 0000000c     48KiB WB
>   conv-mem  0000000047f06000-000000006d4f9fff 000255f4 612304KiB WB
>   ldr-data  000000006d4fa000-000000006d4fafff 00000001      4KiB WB
>  ...
>
> In this case, the DRAM base is computed as 0xe100000, while it should be
> 0x40000000 instead.
>
> Fix this issue by considering only conventional memory with attribute
> write-back for DRAM base computation.
>
> This is similar to what is done by Peter Jones in commit 3c1a5d940be5
> ("arm/arm64 loader: Better memory allocation and error messages.") in
> Fedora's grub[1]. This patch reduces the modifications to a minimum.
>
> [1]: https://github.com/rhboot/grub2.git
>
> Fixes: bad144c60f66 ("efi: Add grub_efi_get_ram_base() function for arm64")
> Suggested-by: Grant Likely <grant.likely@arm.com>
> Signed-off-by: Vincent Stehlé <vincent.stehle@laposte.net>
> Cc: Peter Jones <pjones@redhat.com>
> Cc: Leif Lindholm <leif.lindholm@linaro.org>

s/leif.lindholm@linaro.org/leif@nuviainc.com/

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

> ---
>  grub-core/kern/efi/mm.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index 0cdb063bb..abf8772bc 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -677,7 +677,8 @@ grub_efi_get_ram_base(grub_addr_t *base_addr)
>    for (desc = memory_map, *base_addr = GRUB_EFI_MAX_USABLE_ADDRESS;
>         (grub_addr_t) desc < ((grub_addr_t) memory_map + memory_map_size);
>         desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
> -    if (desc->attribute & GRUB_EFI_MEMORY_WB)
> +    if (desc->type == GRUB_EFI_CONVENTIONAL_MEMORY &&
> +        desc->attribute & GRUB_EFI_MEMORY_WB)
>        *base_addr = grub_min (*base_addr, desc->physical_start);
>
>    grub_free(memory_map);
> --
> 2.30.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

