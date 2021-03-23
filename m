Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOi4I-0004rj-MC
	for mharc-grub-devel@gnu.org; Tue, 23 Mar 2021 10:31:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47548)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lOi4C-0004oW-52
 for grub-devel@gnu.org; Tue, 23 Mar 2021 10:31:32 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38390)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lOi49-0001GT-Vz
 for grub-devel@gnu.org; Tue, 23 Mar 2021 10:31:31 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43812 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S170390AbhCWObY (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 23 Mar 2021 15:31:24 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 23 Mar 2021 15:31:21 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Miguel =?iso-8859-1?Q?=C1ngel?= Arruga Vivas 
	<rosen644835@gmail.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org
Subject: Re: GRUB 2.06~rc1 released
Message-ID: <20210323143121.ir7kr46jfmjopxjk@tomti.i.net-space.pl>
References: <20210312195745.42xh57cmbk5lxspd@tomti.i.net-space.pl>
 <87ft0nryrc.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87ft0nryrc.fsf@gmail.com>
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
X-List-Received-Date: Tue, 23 Mar 2021 14:31:32 -0000

Hey,

On Mon, Mar 22, 2021 at 04:31:19PM +0100, Miguel Ángel Arruga Vivas wrote:
> Hi,
>
> Daniel Kiper <daniel.kiper@oracle.com> writes:
>
> > Translators can use http://alpha.gnu.org/pub/gnu/grub/grub-2.06~rc1.pot for translation.
> > The pot signature is available at http://alpha.gnu.org/pub/gnu/grub/grub-2.06~rc1.pot.sig
>
> Sorry for the delay to report, but during translation I noticed that two
> messages from the POT file have a problem related to the usage of
> PRI[ux]GRUB_UINT64_T on format strings. This isn't supported by GNU
> Gettext as explained on its manual[1], therefore the strings aren't
> extracted properly by xgettext.

Thank you for the report!

> The attached patch provides a trivial solution close to the one proposed
> by the manual.

Could you send this patch using "git send-email"?

> From 750ab1afaf54c61d14419b7a5610856879f4851c Mon Sep 17 00:00:00 2001
> From: =?UTF-8?q?Miguel=20=C3=81ngel=20Arruga=20Vivas?=
>  <rosen644835@gmail.com>
> Date: Mon, 22 Mar 2021 16:12:41 +0100
> Subject: [PATCH] i18n: Format large integers before the translation message.
>
> GNU gettext only supports C99 macros for integral types, more specific
> macros should be used to format the number to a string before the
> internationalization, as explained on the section of gettext's manual
> "Preparing Strings":
> <http://www.gnu.org/software/gettext/manual/html_node/Preparing-Strings.html#No-string-concatenation>

Could you add your SOB here?

...and some nits below...

> ---
>  grub-core/disk/luks2.c             |  5 ++++-
>  grub-core/efiemu/i386/loadcore64.c | 14 ++++++++++----
>  grub-core/kern/arm64/dl.c          | 12 ++++++++----
>  grub-core/kern/ia64/dl.c           | 12 ++++++++----
>  grub-core/kern/riscv/dl.c          | 13 +++++++++----
>  grub-core/kern/sparc64/dl.c        | 11 +++++++----
>  grub-core/kern/x86_64/dl.c         | 12 ++++++++----
>  7 files changed, 54 insertions(+), 25 deletions(-)
>
> diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> index 125e8609a..5525e3c66 100644
> --- a/grub-core/disk/luks2.c
> +++ b/grub-core/disk/luks2.c
> @@ -612,6 +612,7 @@ luks2_recover_key (grub_disk_t source,
>    /* Try all keyslot */
>    for (json_idx = 0; json_idx < size; json_idx++)
>      {
> +      char indexstr[21]; /* log10 (2^64) ~ 20, plus nul character.  */
>        typeof (source->total_sectors) max_crypt_sectors = 0;
>
>        grub_errno = GRUB_ERR_NONE;
> @@ -732,11 +733,13 @@ luks2_recover_key (grub_disk_t source,
>  	  continue;
>  	}
>
> +      grub_snprintf (indexstr, sizeof (indexstr) - 1, "%" PRIuGRUB_UINT64_T,
> +		     keyslot.idx);
>        /*
>         * TRANSLATORS: It's a cryptographic key slot: one element of an array
>         * where each element is either empty or holds a key.
>         */
> -      grub_printf_ (N_("Slot \"%" PRIuGRUB_UINT64_T "\" opened\n"), keyslot.idx);
> +      grub_printf_ (N_("Slot \"%s\" opened\n"), indexstr);
>
>        candidate_key_len = keyslot.key_size;
>        break;
> diff --git a/grub-core/efiemu/i386/loadcore64.c b/grub-core/efiemu/i386/loadcore64.c
> index 7316efc39..ea0b207c2 100644
> --- a/grub-core/efiemu/i386/loadcore64.c
> +++ b/grub-core/efiemu/i386/loadcore64.c
> @@ -121,10 +121,16 @@ grub_arch_efiemu_relocate_symbols64 (grub_efiemu_segment_t segs,
>  		      return err;
>                      break;
>  		  default:
> -		    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> -				       N_("relocation 0x%" PRIxGRUB_UINT64_T
> -					  " is not implemented yet"),
> -				       ELF_R_TYPE (rel->r_info));
> +		    {
> +		      char rel_info[17]; /* log16 (2^64) = 16, plus nul.  */

Please add empty line here and s/nul/NUL/.

> +		      grub_snprintf (rel_info, sizeof (rel_info) - 1,
> +				     "%" PRIxGRUB_UINT64_T,
> +				     ELF_R_TYPE (rel->r_info));
> +		      return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> +					 N_("relocation 0x%s"
> +					    " is not implemented yet"),
> +					 rel_info);

Please merge all these 3 lines into one, i.e:
  N_("relocation 0x%s" is not implemented yet"), rel_info);

> +		    }
>  		  }
>  	      }
>  	  }
> diff --git a/grub-core/kern/arm64/dl.c b/grub-core/kern/arm64/dl.c
> index 401672374..566bb84e0 100644
> --- a/grub-core/kern/arm64/dl.c
> +++ b/grub-core/kern/arm64/dl.c
> @@ -183,10 +183,14 @@ grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr,
>  	  break;
>
>  	default:
> -	  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> -			     N_("relocation 0x%" PRIxGRUB_UINT64_T
> -				" is not implemented yet"),
> -			     ELF_R_TYPE (rel->r_info));
> +	  {
> +	    char rel_info[17]; /* log16 (2^64) = 16, plus nul.  */

Ditto and below please...

Does this patch fix all PRI* translation issues?

When I get next version of patch from you I will rebuild and update pot file.

Daniel

