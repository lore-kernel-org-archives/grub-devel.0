Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ofNKd-0000eN-M9
	for mharc-grub-devel@gnu.org; Mon, 03 Oct 2022 11:26:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50156)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ofNKc-0000eF-3D
 for grub-devel@gnu.org; Mon, 03 Oct 2022 11:26:10 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56987)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ofNKY-0000nZ-UA
 for grub-devel@gnu.org; Mon, 03 Oct 2022 11:26:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47840 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2156411AbiJCP0D (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 3 Oct 2022 17:26:03 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 3 Oct 2022 17:26:00 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tuan Phan <tphan@ventanamicro.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix __clzsi2 logic
Message-ID: <20221003152600.n5gyqa3yichfapal@tomti.i.net-space.pl>
References: <20220929220026.29621-1-tphan@ventanamicro.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220929220026.29621-1-tphan@ventanamicro.com>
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
X-List-Received-Date: Mon, 03 Oct 2022 15:26:10 -0000

On Thu, Sep 29, 2022 at 03:00:26PM -0700, Tuan Phan wrote:
> Fix the incorrect return value of __clzsi2 function.
>
> Fixes: e795b90 ("RISC-V: Add libgcc helpers for clz")
> Signed-off-by: Tuan Phan <tphan@ventanamicro.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> but...

> ---
>  grub-core/kern/compiler-rt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/compiler-rt.c b/grub-core/kern/compiler-rt.c
> index 2057c2e0c..55ae9f97e 100644
> --- a/grub-core/kern/compiler-rt.c
> +++ b/grub-core/kern/compiler-rt.c
> @@ -431,7 +431,7 @@ __clzsi2 (grub_uint32_t val)
>
>    for (; j; j >>= 1)
>      {
> -      if ((temp = val) >> j)
> +      if ((temp = (val >> j)))

... I will drop redundant brackets from here to be in line with things
in the libgcc...

Daniel

