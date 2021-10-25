Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mf7Rf-0005jV-Hx
	for mharc-grub-devel@gnu.org; Mon, 25 Oct 2021 17:23:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44976)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mf7Rc-0005ij-NH
 for grub-devel@gnu.org; Mon, 25 Oct 2021 17:23:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:51255)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mf7RZ-0002aT-U3
 for grub-devel@gnu.org; Mon, 25 Oct 2021 17:23:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39828 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2118900AbhJYVXT (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 25 Oct 2021 23:23:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 25 Oct 2021 23:23:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] Print module name on license check failure
Message-ID: <20211025212315.lunakv6kle2yhqw4@tomti.i.net-space.pl>
References: <20211020151912.6779-1-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211020151912.6779-1-rharwood@redhat.com>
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
X-List-Received-Date: Mon, 25 Oct 2021 21:23:49 -0000

On Wed, Oct 20, 2021 at 11:19:13AM -0400, Robbie Harwood wrote:
> Before performing the license check, resolve the module name so that it
> can be printed if the license check fails.  Prior to this change, grub
> would only indicate that the check had been failed, but not by what
> module.  This made it difficult to track down either the problem module,
> or debug the false positive further.
>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  grub-core/kern/dl.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/kern/dl.c b/grub-core/kern/dl.c
> index 48f8a7907..90e83e4d4 100644
> --- a/grub-core/kern/dl.c
> +++ b/grub-core/kern/dl.c
> @@ -457,14 +457,16 @@ grub_dl_find_section (Elf_Ehdr *e, const char *name)
>     Be sure to understand your license obligations.
>  */
>  static grub_err_t
> -grub_dl_check_license (Elf_Ehdr *e)
> +grub_dl_check_license (grub_dl_t mod, Elf_Ehdr *e)
>  {
>    Elf_Shdr *s = grub_dl_find_section (e, ".module_license");
>    if (s && (grub_strcmp ((char *) e + s->sh_offset, "LICENSE=GPLv3") == 0
>  	    || grub_strcmp ((char *) e + s->sh_offset, "LICENSE=GPLv3+") == 0
>  	    || grub_strcmp ((char *) e + s->sh_offset, "LICENSE=GPLv2+") == 0))
>      return GRUB_ERR_NONE;
> -  return grub_error (GRUB_ERR_BAD_MODULE, "incompatible license");
> +  return grub_error (GRUB_ERR_BAD_MODULE,
> +		     "incompatible license in module %s: %s", mod->name,
> +		     (char *) e + s->sh_offset);

The Covertiy complains with this:

  *** CID 361072:  Null pointer dereferences  (FORWARD_NULL)
  /grub-core/kern/dl.c: 467 in grub_dl_check_license()
  461     {
  462       Elf_Shdr *s = grub_dl_find_section (e, ".module_license");
  463       if (s && (grub_strcmp ((char *) e + s->sh_offset, "LICENSE=GPLv3") == 0
  464     	    || grub_strcmp ((char *) e + s->sh_offset, "LICENSE=GPLv3+") == 0
  465     	    || grub_strcmp ((char *) e + s->sh_offset, "LICENSE=GPLv2+") == 0))
  466         return GRUB_ERR_NONE;
  >>>     CID 361072:  Null pointer dereferences  (FORWARD_NULL)
  >>>     Dereferencing null pointer "s".
  467       return grub_error (GRUB_ERR_BAD_MODULE, "incompatible license in module %s: %s",
  468     		     mod->name, (char *) e + s->sh_offset);
  469     }

I think you should rework the if conditional and split it into two parts.
First you should check if s is not NULL. If it is then print an error, e.g.
"no license section in %s module". Then second if checking for licenses.

Additionally, I think we trust to widely input from the ELF files here.
I would limit all comparisons and messages to first e.g. 64 characters
from the "(char *) e + s->sh_offset". This begs for second patch.

Daniel

