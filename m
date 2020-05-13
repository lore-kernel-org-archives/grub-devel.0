Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jYthV-00086n-7M
	for mharc-grub-devel@gnu.org; Wed, 13 May 2020 11:53:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41872)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jYthT-00086g-IC
 for grub-devel@gnu.org; Wed, 13 May 2020 11:53:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39181)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jYthS-0007FS-71
 for grub-devel@gnu.org; Wed, 13 May 2020 11:53:39 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54820 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1951736AbgEMPxf (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 13 May 2020 17:53:35 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 13 May 2020 17:53:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Zide Chen <zide.chen@intel.com>
Cc: grub-devel@gnu.org
Subject: Re: [MULTIBOOT2 SPEC PATCH V2] multiboot2: Add module load and
 preference tag
Message-ID: <20200513155331.rnwjyoqjxd6j4f65@tomti.i.net-space.pl>
References: <20200507220923.271-1-zide.chen@intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200507220923.271-1-zide.chen@intel.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/13 11:53:35
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Wed, 13 May 2020 15:53:39 -0000

On Thu, May 07, 2020 at 03:09:23PM -0700, Zide Chen wrote:
> In the cases of users have preferences over Multiboot2 module load
> addresses, currently GRUB has no way to achieve it.
>
> Similar to the relocatable header tag, this new tag allows users to
> specify the minimum and maximum load addresses, and other load
> preferences on Multiboot2 modules.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  doc/multiboot.texi | 41 +++++++++++++++++++++++++++++++++++++++++
>  doc/multiboot2.h   | 11 +++++++++++
>  2 files changed, 52 insertions(+)
>
> diff --git a/doc/multiboot.texi b/doc/multiboot.texi
> index df8a0d056e76..758ef7fd1e2d 100644
> --- a/doc/multiboot.texi
> +++ b/doc/multiboot.texi
> @@ -356,6 +356,7 @@ executable header.
>  * Module alignment tag::
>  * EFI boot services tag::
>  * Relocatable header tag::
> +* Module load preferences tag::

Please bump spec version to 2.1.

>  @end menu
>
> @@ -730,6 +731,46 @@ Boot loader should follow it. @samp{0} means none, @samp{1} means
>  load image at lowest possible address but not lower than min_addr
>  and @samp{2} means load image at highest possible address but not
>  higher than max_addr.
> +
> +@node Module load preferences tag
> +@subsection Module load preferences tag
> +
> +@example
> +@group
> +        +-------------------+
> +u16     | type = 11         |
> +u16     | flags             |
> +u32     | size = 20         |
> +u32     | min_addr          |
> +u32     | max_addr          |

I have an itching to add "align" member here like in the relocatable
header tag. I can imagine that some kernels may want aligned modules. If
you do that then we have to resolve conflict with the module alignment
tag. I think if both tags are in the image header then the bootloader
should use max(align, PAGE_SIZE). This behavior should be described in
one way or another next to both tags.

> +u32     | preference        |
> +        +-------------------+
> +@end group
> +@end example
> +

Please describe shortly what this tag does. You can find good example in
relocatable header tag.

> +This tag is independent to the relocatable header tag. All of the

This sentence should go to the end of the tag description.

> +address fields in this tag are physical addresses.
> +
> +The meaning of each field is as follows:
> +
> +@table @code
> +@item min_addr
> +Lowest possible physical address at which any modules should be
> +loaded. The bootloader cannot load any part of any modules below
> +this address.
> +
> +@item max_addr
> +Highest possible physical address at which any loaded modules should
> +end. The bootloader cannot load any part of any modules above this
> +address.
> +
> +@item preference
> +It contains load address placement suggestion for boot loader.
> +Boot loader should follow it. @samp{0} means load modules not lower
> +than min_addr and not higher than max_addr, but no preference on either
> +lower or higher address. @samp{1} means load modules at lowest possible
> +address but not lower than min_addr. @samp{2} means load modules at
> +highest possible address but not higher than max_addr.

Please copy preference description from relocatable header tag and
replace "image" with "module".

Daniel

