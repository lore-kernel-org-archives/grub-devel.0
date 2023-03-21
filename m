Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pec6I-0005l2-Px
	for mharc-grub-devel@gnu.org; Tue, 21 Mar 2023 09:32:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pec6G-0005kk-MV
 for grub-devel@gnu.org; Tue, 21 Mar 2023 09:32:28 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pec6F-0004l2-4V
 for grub-devel@gnu.org; Tue, 21 Mar 2023 09:32:28 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34844 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2181581AbjCUNcK (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 21 Mar 2023 14:32:10 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 21 Mar 2023 14:32:05 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.vnet.ibm.com>
Cc: grub-devel@gnu.org, brking@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 meghanaprakash@in.ibm.com, rharwood@redhat.com,
 mlewando@redhat.com, mchang@suse.com, msuchanek@suse.com
Subject: Re: [PATCH] ieee1275 : extended support in options vector5
Message-ID: <20230321133205.zzdwhp73m4ech3zr@tomti.i.net-space.pl>
References: <20230317093811.23906-1-avnish@linux.vnet.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230317093811.23906-1-avnish@linux.vnet.ibm.com>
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
X-List-Received-Date: Tue, 21 Mar 2023 13:32:28 -0000

On Fri, Mar 17, 2023 at 03:08:11PM +0530, Avnish Chouhan wrote:
> This patch enables the multiple options in Options Vector5.

May I ask you to add an explanation to the commit message why this patch
is needed? Additionally, please name and, at least shortly, explain all
added options.

> Signed-off-by: Avnish Chouhan <avnish@linux.vnet.ibm.com>
> Reviewed-by: Brian King <brking@linux.vnet.ibm.com>

I have not seen Brian adding this in public. Please do not add any RBs
which were never ever given in public.

> ---
>  grub-core/kern/ieee1275/init.c | 43 ++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 42 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/ieee1275/init.c b/grub-core/kern/ieee1275/init.c
> index 7337e28..6f0eeee 100644
> --- a/grub-core/kern/ieee1275/init.c
> +++ b/grub-core/kern/ieee1275/init.c
> @@ -72,6 +72,42 @@ extern char _end[];
>  grub_addr_t grub_ieee1275_original_stack;
>  #endif
>
> +/* Options vector5 properties */
> +
> +#define LPAR                0x80
> +#define SPLPAR              0x40
> +#define DYN_RCON_MEM        0x20
> +#define LARGE_PAGES         0x10
> +#define DONATE_DCPU_CLS     0x2

s/0x2/0x02/

> +#define PCI_EXP             0x1

s/0x1/0x01/

> +#define BYTE2               (LPAR | SPLPAR | DYN_RCON_MEM | LARGE_PAGES | DONATE_DCPU_CLS | PCI_EXP)
> +
> +#define CMOC                0x80
> +#define EXT_CMO             0x40
> +#define CMO                 (CMOC | EXT_CMO)
> +
> +#define ASSOC_REF           0x80
> +#define AFFINITY            0x40
> +#define NUMA                0x20
> +#define ASSOCIATIVITY       (ASSOC_REF | AFFINITY | NUMA)
> +
> +#define HOTPLUG_INTRPT      0x4
> +#define HPT_RESIZE          0x1

Please add as many zeros as needed before [14] as above.

And now I think I would split this patch into two. In the first patch
I would convert existing plain numbers to constants. Then I would add
new options in the second patch.

Daniel

