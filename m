Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1olWon-00043I-83
	for mharc-grub-devel@gnu.org; Thu, 20 Oct 2022 10:46:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60482)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1olWo6-0003U3-A3
 for grub-devel@gnu.org; Thu, 20 Oct 2022 10:46:05 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:52250)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1olWo1-0005P0-KQ
 for grub-devel@gnu.org; Thu, 20 Oct 2022 10:46:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44262 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2157497AbiJTOpx (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Oct 2022 16:45:53 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Oct 2022 16:45:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: "t.feng" <fengtao40@huawei.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, yanan@huawei.com,
 zhaowei23@huawei.com
Subject: Re: [PATCH] multiboot: fix memory leak
Message-ID: <20221020144522.fdaws6sqshb5yvyw@tomti.i.net-space.pl>
References: <20221015104112.2274927-1-fengtao40@huawei.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221015104112.2274927-1-fengtao40@huawei.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 20 Oct 2022 14:46:06 -0000

On Sat, Oct 15, 2022 at 06:41:12PM +0800, t.feng via Grub-devel wrote:
> follow up the commit:
> eb33e61b31902a5493468895aaf83fa0b4f5f59d
>
> it seems that old commit can not fix memory leak completely.

The commit message should look more or less like that:

The commit eb33e61b3 (multiboot: fix memory leak) did not fix all
issues. Fix all of them right now.

Fixes: eb33e61b3 (multiboot: fix memory leak)

Signed-off-by: t.feng <fengtao40@huawei.com>

> ---
>  grub-core/loader/multiboot_elfxx.c | 17 +++++++++--------
>  1 file changed, 9 insertions(+), 8 deletions(-)
>
> diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/multiboot_elfxx.c
> index b76451f73..056992d80 100644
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

There is an additional leak in line 271. Please fix it too and double
check there are no other ones.

> @@ -286,14 +283,15 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>  						  mld->avoid_efi_boot_services);
>  	  if (err != GRUB_ERR_NONE)
>  	    {
> +	      grub_errno = err;
>  	      grub_dprintf ("multiboot_loader", "Error loading shdr %d\n", i);
> -	      return err;
> +	      goto fail;
>  	    }
>  	  src = get_virtual_current_address (ch);
>  	  target = get_physical_target_address (ch);
>
>  	  if (grub_file_seek (mld->file, sh->sh_offset) == (grub_off_t) -1)
> -	    return grub_errno;
> +	    goto fail;
>
>            if (grub_file_read (mld->file, src, sh->sh_size)
>                != (grub_ssize_t) sh->sh_size)
> @@ -301,16 +299,19 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>  	      if (!grub_errno)
>  		grub_error (GRUB_ERR_FILE_READ_ERROR, N_("premature end of file %s"),
>  			    mld->filename);
> -	      return grub_errno;
> +	      goto fail;
>  	    }
>  	  sh->sh_addr = target;
>  	}
>        GRUB_MULTIBOOT (add_elfsyms) (shnum, ehdr->e_shentsize,
>  				    shstrndx, shdr);
> +      return GRUB_ERR_NONE;
>      }
>
>  #undef phdr
>
> +fail:

Missing space before "fail:" label.

> +  grub_free (shdr);
>    return grub_errno;
>  }

Daniel

