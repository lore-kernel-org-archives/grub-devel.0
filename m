Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kIvNL-0008Hf-27
	for mharc-grub-devel@gnu.org; Thu, 17 Sep 2020 10:59:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53672)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kIvNJ-0008Db-HK
 for grub-devel@gnu.org; Thu, 17 Sep 2020 10:59:05 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58543)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kIvNH-0000Rb-Is
 for grub-devel@gnu.org; Thu, 17 Sep 2020 10:59:05 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47156 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1949617AbgIQO7A (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 17 Sep 2020 16:59:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 17 Sep 2020 16:58:57 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] shim_lock: Enable module for all EFI platforms
Message-ID: <20200917145857.u5zo5h74qyraimvn@tomti.i.net-space.pl>
References: <20200729071109.48906-1-tianjia.zhang@linux.alibaba.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200729071109.48906-1-tianjia.zhang@linux.alibaba.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/17 09:41:33
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Thu, 17 Sep 2020 14:59:05 -0000

On Wed, Jul 29, 2020 at 03:11:09PM +0800, Tianjia Zhang wrote:
> Like tpm, the module is only enabled for x86_64, but there's nothing
> specific to x86_64 in the implementation and can be enabled for all
> EFI platforms.
>
> Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
> ---
>  grub-core/Makefile.core.def | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 166b444c7..b5f47fc41 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -950,7 +950,7 @@ module = {
>  module = {
>    name = shim_lock;
>    common = commands/efi/shim_lock.c;
> -  enable = x86_64_efi;
> +  enable = efi;

Did you test this with x86 32-bit EFI builds and e.g. ARM64 EFI builds?

Daniel

