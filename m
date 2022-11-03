Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oqcOZ-0005Vz-46
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2022 11:44:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oqcOT-0005Rl-DJ
 for grub-devel@gnu.org; Thu, 03 Nov 2022 11:44:40 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oqcOP-0003C8-Cl
 for grub-devel@gnu.org; Thu, 03 Nov 2022 11:44:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42418 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152252AbiKCPoa (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Nov 2022 16:44:30 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Nov 2022 16:44:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: "t.feng" <fengtao40@huawei.com>
Cc: grub-devel@gnu.org, yanan@huawei.com, zhaowei23@huawei.com
Subject: Re: [PATCH] multiboot: fix memory leak
Message-ID: <20221103154427.tqesvzzafhcyfb4q@tomti.i.net-space.pl>
References: <20221028125201.443553-1-fengtao40@huawei.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221028125201.443553-1-fengtao40@huawei.com>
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
X-List-Received-Date: Thu, 03 Nov 2022 15:44:40 -0000

On Fri, Oct 28, 2022 at 08:52:01PM +0800, t.feng via Grub-devel wrote:
> The commit eb33e61b3 (multiboot: fix memory leak) did not fix all
> issues. Fix all of them right now.
>
> Fixes: eb33e61b3 (multiboot: fix memory leak)

Much better. Thank you!

However, please add

Signed-off-by: "t.feng" <fengtao40@huawei.com>

... or something like that here.

> ---
>  grub-core/loader/multiboot_elfxx.c | 23 ++++++++++++++---------
>  1 file changed, 14 insertions(+), 9 deletions(-)
>
> diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/multiboot_elfxx.c
> index b76451f73..8cd96537f 100644
> --- a/grub-core/loader/multiboot_elfxx.c
> +++ b/grub-core/loader/multiboot_elfxx.c
> @@ -246,10 +246,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>  	return grub_errno;
>
>        if (grub_file_seek (mld->file, ehdr->e_shoff) == (grub_off_t) -1)
> -	{
> -	  grub_free (shdr);
> -	  return grub_errno;
> -	}
> +	goto fail;
>
>        if (grub_file_read (mld->file, shdr, shnum * ehdr->e_shentsize)
>                != (grub_ssize_t) shnum * ehdr->e_shentsize)
> @@ -257,7 +254,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>  	  if (!grub_errno)
>  	    grub_error (GRUB_ERR_FILE_READ_ERROR, N_("premature end of file %s"),
>  			mld->filename);
> -	  return grub_errno;
> +	  goto fail;
>  	}
>
>        for (shdrptr = shdr, i = 0; i < shnum;
> @@ -268,7 +265,10 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>  	  grub_addr_t target;
>
>  	  if (mld->mbi_ver >= 2 && (sh->sh_type == SHT_REL || sh->sh_type == SHT_RELA))
> -	    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "ELF files with relocs are not supported yet");
> +	    {
> +	      grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "ELF files with relocs are not supported yet");
> +	      goto fail;
> +	    }
>
>  	  /* This section is a loaded section,
>  	     so we don't care.  */
> @@ -286,14 +286,15 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>  						  mld->avoid_efi_boot_services);
>  	  if (err != GRUB_ERR_NONE)
>  	    {
> +	      grub_errno = err;

This assignment...

>  	      grub_dprintf ("multiboot_loader", "Error loading shdr %d\n", i);

... should be moved here. Otherwise grub_dprintf() may wipe error code
stored in grub_errno.

> -	      return err;
> +	      goto fail;
>  	    }

Otherwise patch LGTM.

Daniel

