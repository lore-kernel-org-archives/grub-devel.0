Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mON60-0007k1-35
	for mharc-grub-devel@gnu.org; Thu, 09 Sep 2021 12:40:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57966)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mON5y-0007jD-4t
 for grub-devel@gnu.org; Thu, 09 Sep 2021 12:40:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34699)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mON5s-00024j-Mu
 for grub-devel@gnu.org; Thu, 09 Sep 2021 12:40:13 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50434 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2114763AbhIIQkE (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 9 Sep 2021 18:40:04 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 9 Sep 2021 18:40:01 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Lukasz Hawrylko <lukasz.hawrylko@linux.intel.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] multiboot2: Implement the new module load and
 preferences tag
Message-ID: <20210909164001.ccovm6slgfw5jaqm@tomti.i.net-space.pl>
References: <94ff59f2d22c6f1fcb06.1629124471@lhawrylk-desk.ger.corp.intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <94ff59f2d22c6f1fcb06.1629124471@lhawrylk-desk.ger.corp.intel.com>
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
X-List-Received-Date: Thu, 09 Sep 2021 16:40:14 -0000

On Mon, Aug 16, 2021 at 04:34:31PM +0200, Lukasz Hawrylko wrote:
> In contrast to Mulitboot, in Mulitboot2, there is currently no way to
> control where to load the modules to. This could be a problem, e.g., the
> OS loaded by Multiboot2 needs to reserve low address for some particular
> purposes and not for loading modules.
>
> This new tag gives it flexibility to control the modules load addresses,
> which is independent to whether the kernel relocatable tag is present or
> not.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> Signed-off-by: Lukasz Hawrylko <lukasz.hawrylko@intel.com>
>
> diff -r 7fb546da47c0 -r 94ff59f2d22c grub-core/loader/multiboot.c
> --- a/grub-core/loader/multiboot.c	Thu Jul 15 17:35:28 2021 +0200
> +++ b/grub-core/loader/multiboot.c	Mon Aug 16 12:02:52 2021 +0200
> @@ -363,12 +363,15 @@
>  		 int argc, char *argv[])
>  {
>    grub_file_t file = 0;
> -  grub_ssize_t size;
> +  grub_size_t size;

Why do you change this? If you need that change it requires an
explanation and probably begs for separate patch.

>    void *module = NULL;
>    grub_addr_t target;
>    grub_err_t err;
>    int nounzip = 0;
>    grub_uint64_t lowest_addr = 0;
> +  grub_uint64_t max_addr;

grub_uint64_t lowest_addr = 0, max_addr;

> +  grub_size_t align = MULTIBOOT_MOD_ALIGN;

s/grub_size_t/grub_uint32_t/?

> +  int preference = GRUB_RELOCATOR_PREFERENCE_NONE;
>
>    if (argc == 0)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> @@ -401,11 +404,33 @@
>    size = grub_file_size (file);
>    if (size)
>    {
> +    max_addr = UP_TO_TOP32 (size);
> +
> +#ifdef GRUB_USE_MULTIBOOT2
> +    if (grub_multiboot2_mlp.relocatable)
> +      {
> +        lowest_addr = grub_multiboot2_mlp.min_addr;
> +        max_addr = grub_multiboot2_mlp.max_addr;
> +        preference = grub_multiboot2_mlp.preference;
> +
> +        if (grub_multiboot2_mlp.align)
> +          {
> +            align = grub_max(grub_multiboot2_mlp.align, align);

Missing space between grub_max and "(".

> +          }

I would drop these curly brackets.

> +        if (size > max_addr || lowest_addr > max_addr - size)
> +          {
> +            grub_file_close (file);
> +            return grub_error (GRUB_ERR_BAD_ARGUMENT, "invalid min/max address and/or load size for modules");
> +          }
> +      }
> +#endif
> +
>      grub_relocator_chunk_t ch;
>      err = grub_relocator_alloc_chunk_align (GRUB_MULTIBOOT (relocator), &ch,
> -					    lowest_addr, UP_TO_TOP32 (size),
> -					    size, MULTIBOOT_MOD_ALIGN,
> -					    GRUB_RELOCATOR_PREFERENCE_NONE, 1);
> +					    lowest_addr, max_addr,
> +					    size, align,
> +					    preference, 1);
>      if (err)
>        {
>  	grub_file_close (file);
> @@ -427,7 +452,7 @@
>        return err;
>      }
>
> -  if (size && grub_file_read (file, module, size) != size)
> +  if (size && grub_file_read (file, module, size) != (grub_ssize_t)size)

???

>      {
>        grub_file_close (file);
>        if (!grub_errno)
> diff -r 7fb546da47c0 -r 94ff59f2d22c grub-core/loader/multiboot_mbi2.c
> --- a/grub-core/loader/multiboot_mbi2.c	Thu Jul 15 17:35:28 2021 +0200
> +++ b/grub-core/loader/multiboot_mbi2.c	Mon Aug 16 12:02:52 2021 +0200
> @@ -75,6 +75,7 @@
>  static void *elf_sections;
>  static int keep_bs = 0;
>  static grub_uint32_t load_base_addr;
> +struct module_load_preferences grub_multiboot2_mlp;
>
>  void
>  grub_multiboot2_add_elfsyms (grub_size_t num, grub_size_t entsize,
> @@ -114,6 +115,7 @@
>    struct multiboot_header_tag *tag;
>    struct multiboot_header_tag_address *addr_tag = NULL;
>    struct multiboot_header_tag_relocatable *rel_tag;
> +  struct multiboot_header_tag_module_load_preferences *mod_load_tag;
>    int entry_specified = 0, efi_entry_specified = 0;
>    grub_addr_t entry = 0, efi_entry = 0;
>    grub_uint32_t console_required = 0;
> @@ -123,6 +125,7 @@
>
>    mld.mbi_ver = 2;
>    mld.relocatable = 0;
> +  grub_multiboot2_mlp.relocatable = 0;

I would prefer if you use mld for this. Of course you have to rename
members then, e.g. mld.mod_relocatable.

Daniel

