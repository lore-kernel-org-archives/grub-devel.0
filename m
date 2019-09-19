Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iAtKZ-0004Fe-Tv
	for mharc-grub-devel@gnu.org; Thu, 19 Sep 2019 06:06:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49711)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iAtKV-000491-LC
 for grub-devel@gnu.org; Thu, 19 Sep 2019 06:06:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iAtKU-0007uu-FR
 for grub-devel@gnu.org; Thu, 19 Sep 2019 06:06:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:40051)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iAtKU-0007uP-5I
 for grub-devel@gnu.org; Thu, 19 Sep 2019 06:06:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52894 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1925002AbfISKGW (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 19 Sep 2019 12:06:22 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 19 Sep 2019 12:06:20 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Andreas Schwab <schwab@suse.de>, agraf@csgraf.de
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-install: Define default platform for RISC-V
Message-ID: <20190919100620.jrndwrq6mglv6pof@tomti.i.net-space.pl>
References: <mvmh86iwka6.fsf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <mvmh86iwka6.fsf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 19 Sep 2019 10:06:30 -0000

Adding Alex...

In general "Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>"
but I would to hear Alex's opinion here too...

Daniel

On Thu, Aug 15, 2019 at 04:55:13PM +0200, Andreas Schwab wrote:
> Signed-off-by: Andreas Schwab <schwab@suse.de>
> ---
>  util/grub-install.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 8a55ad4b8..8970b73aa 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -324,6 +324,14 @@ get_default_platform (void)
>     return "arm64-efi";
>  #elif defined (__amd64__) || defined (__x86_64__) || defined (__i386__)
>     return grub_install_get_default_x86_platform ();
> +#elif defined (__riscv)
> +#if __riscv_xlen == 32
> +   return "riscv32-efi";
> +#elif __riscv_xlen == 64
> +   return "riscv64-efi";
> +#else
> +   return NULL;
> +#endif
>  #else
>     return NULL;
>  #endif
> --
> 2.22.1
>
> --
> Andreas Schwab, SUSE Labs, schwab@suse.de
> GPG Key fingerprint = 0196 BAD8 1CE9 1970 F4BE  1748 E4D4 88E3 0EEA B9D7
> "And now for something completely different."
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

