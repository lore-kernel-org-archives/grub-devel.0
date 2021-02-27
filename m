Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lFy57-0003GS-8J
	for mharc-grub-devel@gnu.org; Sat, 27 Feb 2021 06:48:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:58512)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFy55-0003GM-M8
 for grub-devel@gnu.org; Sat, 27 Feb 2021 06:48:19 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:44084)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFy53-0000cV-8L
 for grub-devel@gnu.org; Sat, 27 Feb 2021 06:48:19 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60158 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2089135AbhB0LsO (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 27 Feb 2021 12:48:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 27 Feb 2021 12:48:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 10/13] error: Use format code PRIxGRUB_UINT64_T for
 64-bit arg in grub_error
Message-ID: <20210227114811.c76qgobduj7atkw7@tomti.i.net-space.pl>
References: <cover.1613700218.git.development@efficientek.com>
 <a79ba834de8031a4fb0c9cfa4068c463b3cf2796.1613700218.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a79ba834de8031a4fb0c9cfa4068c463b3cf2796.1613700218.git.development@efficientek.com>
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
X-List-Received-Date: Sat, 27 Feb 2021 11:48:19 -0000

On Thu, Feb 18, 2021 at 08:47:11PM -0600, Glenn Washburn wrote:
> The macro ELF_R_TYPE does not change the underlying type. Here its argument
> is a 64-bit Elf64_Xword. Make sure the format code matches.
>
> For the riscv architecture, rel->r_info could be either Elf32_Xword or
> Elf64_Xword depending on if 32 or 64-bit risc is being built. So cast to
> 64-bit value regardless.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/efiemu/i386/loadcore64.c | 3 ++-
>  grub-core/kern/arm64/dl.c          | 3 ++-
>  grub-core/kern/ia64/dl.c           | 3 ++-
>  grub-core/kern/riscv/dl.c          | 5 +++--
>  grub-core/kern/sparc64/dl.c        | 3 ++-
>  grub-core/kern/x86_64/dl.c         | 3 ++-
>  6 files changed, 13 insertions(+), 7 deletions(-)
>
> diff --git a/grub-core/efiemu/i386/loadcore64.c b/grub-core/efiemu/i386/loadcore64.c
> index 18facf47f..3e9a71cfd 100644
> --- a/grub-core/efiemu/i386/loadcore64.c
> +++ b/grub-core/efiemu/i386/loadcore64.c
> @@ -122,7 +122,8 @@ grub_arch_efiemu_relocate_symbols64 (grub_efiemu_segment_t segs,
>                      break;
>  		  default:
>  		    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> -				       N_("relocation 0x%x is not implemented yet"),
> +				       N_("relocation 0x%"PRIxGRUB_UINT64_T

Next time please add space between '"' and PRIxGRUB_UINT64_T.
I will fix this before committing.

> +					  " is not implemented yet"),
>  				       ELF_R_TYPE (rel->r_info));
>  		  }
>  	      }
> diff --git a/grub-core/kern/arm64/dl.c b/grub-core/kern/arm64/dl.c
> index fb0337319..b04fed18a 100644
> --- a/grub-core/kern/arm64/dl.c
> +++ b/grub-core/kern/arm64/dl.c
> @@ -184,7 +184,8 @@ grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr,
>
>  	default:
>  	  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> -			     N_("relocation 0x%x is not implemented yet"),
> +			     N_("relocation 0x%"PRIxGRUB_UINT64_T

Ditto and below...

> +				" is not implemented yet"),
>  			     ELF_R_TYPE (rel->r_info));
>  	}
>      }
> diff --git a/grub-core/kern/ia64/dl.c b/grub-core/kern/ia64/dl.c
> index ebcf31629..ddf240976 100644
> --- a/grub-core/kern/ia64/dl.c
> +++ b/grub-core/kern/ia64/dl.c
> @@ -137,7 +137,8 @@ grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr,
>  	  break;
>  	default:
>  	  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> -			     N_("relocation 0x%x is not implemented yet"),
> +			     N_("relocation 0x%"PRIxGRUB_UINT64_T
> +				" is not implemented yet"),
>  			     ELF_R_TYPE (rel->r_info));
>  	}
>      }
> diff --git a/grub-core/kern/riscv/dl.c b/grub-core/kern/riscv/dl.c
> index 6fb8385ef..77f5b7648 100644
> --- a/grub-core/kern/riscv/dl.c
> +++ b/grub-core/kern/riscv/dl.c
> @@ -331,8 +331,9 @@ grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr,
>  	  break;
>  	default:
>  	  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> -			     N_("relocation 0x%x is not implemented yet"),
> -			     ELF_R_TYPE (rel->r_info));
> +			     N_("relocation 0x%"PRIxGRUB_UINT64_T
> +				" is not implemented yet"),
> +			     (grub_uint64_t)ELF_R_TYPE (rel->r_info));

Missing space between "(grub_uint64_t)" and ELF_R_TYPE().

Daniel

