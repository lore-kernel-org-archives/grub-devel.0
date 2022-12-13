Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p57v4-0002lU-OW
	for mharc-grub-devel@gnu.org; Tue, 13 Dec 2022 11:14:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p57v2-0002hC-Ii
 for grub-devel@gnu.org; Tue, 13 Dec 2022 11:14:12 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p57v0-00029C-3P
 for grub-devel@gnu.org; Tue, 13 Dec 2022 11:14:12 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46878 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2169631AbiLMQOF (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 13 Dec 2022 17:14:05 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 13 Dec 2022 17:14:03 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, development@efficientek.com,
 diegodo@linux.vnet.ibm.com, dja@axtens.net, sudhakar@linux.ibm.com,
 nasastry@in.ibm.com
Subject: Re: [PATCH v2 3/6] ieee1275: support runtime memory claiming
Message-ID: <20221213161403.zqxqvcm7nbwhxtkz@tomti.i.net-space.pl>
References: <20221201211201.2915206-1-stefanb@linux.ibm.com>
 <20221201211201.2915206-4-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221201211201.2915206-4-stefanb@linux.ibm.com>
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
X-List-Received-Date: Tue, 13 Dec 2022 16:14:12 -0000

On Thu, Dec 01, 2022 at 04:11:58PM -0500, Stefan Berger wrote:
> From: Daniel Axtens <dja@axtens.net>
>
> On powerpc-ieee1275, we are running out of memory trying to verify
> anything. This is because:
>
>  - we have to load an entire file into memory to verify it. This is
>    difficult to change with appended signatures.
>  - We only have 32MB of heap.
>  - Distro kernels are now often around 30MB.
>
> So we want to be able to claim more memory from OpenFirmware for our heap
> at runtime.
>
> There are some complications:
>
>  - The grub mm code isn't the only thing that will make claims on
>    memory from OpenFirmware:
>
>     * PFW/SLOF will have claimed some for their own use.
>
>     * The ieee1275 loader will try to find other bits of memory that we
>       haven't claimed to place the kernel and initrd when we go to boot.
>
>     * Once we load Linux, it will also try to claim memory. It claims
>       memory without any reference to /memory/available, it just starts
>       at min(top of RMO, 768MB) and works down. So we need to avoid this
>       area. See arch/powerpc/kernel/prom_init.c as of v5.11.
>
>  - The smallest amount of memory a ppc64 KVM guest can have is 256MB.
>    It doesn't work with distro kernels but can work with custom kernels.
>    We should maintain support for that. (ppc32 can boot with even less,
>    and we shouldn't break that either.)
>
>  - Even if a VM has more memory, the memory OpenFirmware makes available
>    as Real Memory Area can be restricted. Even with our CAS work, an LPAR
>    on a PowerVM box is likely to have only 512MB available to OpenFirmware
>    even if it has many gigabytes of memory allocated.
>
> What should we do?
>
> We don't know in advance how big the kernel and initrd are going to be,
> which makes figuring out how much memory we can take a bit tricky.
>
> To figure out how much memory we should leave unused, I looked at:
>
>  - an Ubuntu 20.04.1 ppc64le pseries KVM guest:
>     vmlinux: ~30MB
>     initrd:  ~50MB
>
>  - a RHEL8.2 ppc64le pseries KVM guest:
>     vmlinux: ~30MB
>     initrd:  ~30MB
>
> So to give us a little wriggle room, I think we want to leave at least
> 128MB for the loader to put vmlinux and initrd in memory and leave Linux
> with space to satisfy its early allocations.
>
> Allow other space to be allocated at runtime.
>
> Tested-by: Stefan Berger <stefanb@linux.ibm.com>
> Signed-off-by: Daniel Axtens <dja@axtens.net>

[...]

> +static grub_err_t grub_ieee1275_mm_add_region (grub_size_t size, unsigned int flags)

static grub_err_t
grub_ieee1275_mm_add_region (grub_size_t size, unsigned int flags)

> +{
> +  grub_uint32_t total = size;
> +  grub_uint32_t free_memory = 0;
> +
> +  grub_dprintf ("ieee1275", "mm requested region of size %x, flags %x\n",
> +               size, flags);
> +
> +  /*
> +   * Update free memory each time, which is a bit inefficient but guards us
> +   * against a situation where some OF driver goes out to firmware for
> +   * memory and we don't realise.
> +   */
> +  grub_machine_mmap_iterate (count_free, &free_memory);
> +
> +  /* Ensure we leave enough space to boot. */
> +  if (free_memory <= RUNTIME_MIN_SPACE + size)
> +    {
> +      grub_dprintf ("ieee1275", "Cannot satisfy allocation and retain minimum runtime space\n");
> +      return GRUB_ERR_OUT_OF_MEMORY;
> +    }
> +
> +  grub_dprintf ("ieee1275", "free = 0x%x\n", free_memory);
> +
> +  if (flags & GRUB_MM_ADD_REGION_CONSECUTIVE)
> +    {
> +      /* first try rounding up hard for the sake of speed */
> +      total = grub_max (ALIGN_UP(size, 1024 * 1024) + 1024 * 1024, 32 * 1024 * 1024);

s/ALIGN_UP(/ALIGN_UP (/

> +      total = grub_min (free_memory - RUNTIME_MIN_SPACE, total);
> +
> +      grub_dprintf ("ieee1275", "looking for %x bytes of memory (%x requested)\n", total, size);
> +
> +      grub_machine_mmap_iterate (region_claim, &total);
> +      grub_dprintf ("ieee1275", "get memory from fw %s\n", total == 0 ? "succeeded" : "failed");
> +
> +      /* fallback: requested size + padding for a grub_mm_header_t and region */

This...

> +      if (total != 0)
> +        {
> +          total = size + 48;

... and this should be dropped. I think this patch set, [1], [2], solves
this kinds of problems in general. Please take a look...

> +          total = grub_min (free_memory - RUNTIME_MIN_SPACE, total);
> +
> +          grub_dprintf ("ieee1275", "fallback for %x bytes of memory (%x requested)\n", total, size);
> +
> +          grub_machine_mmap_iterate (region_claim, &total);
> +          grub_dprintf ("ieee1275", "fallback from fw %s\n", total == 0 ? "succeeded" : "failed");
> +        }
> +    }
> +  else
> +    {
> +      /* provide padding for a grub_mm_header_t and region */
> +      total = size + 48;

Ditto... And then probably total can be dropped too...

> +      total = grub_min (free_memory - RUNTIME_MIN_SPACE, total);
> +      grub_machine_mmap_iterate (heap_init, &total);
> +      grub_dprintf ("ieee1275", "get noncontig memory from fw %s\n", total == 0 ? "succeeded" : "failed");
> +    }
> +
> +  if (total == 0)
> +    return GRUB_ERR_NONE;
> +  else
> +    return GRUB_ERR_OUT_OF_MEMORY;
> +}

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2022-11/msg00147.html
[2] https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00115.html

