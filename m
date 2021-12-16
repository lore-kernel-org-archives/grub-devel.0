Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mxvDq-0001jw-Cv
	for mharc-grub-devel@gnu.org; Thu, 16 Dec 2021 13:11:18 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58056)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mxvDo-0001jo-NL
 for grub-devel@gnu.org; Thu, 16 Dec 2021 13:11:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49543)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mxvDn-0001xs-1o
 for grub-devel@gnu.org; Thu, 16 Dec 2021 13:11:16 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53348 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2094985AbhLPSLM (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Dec 2021 19:11:12 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Dec 2021 19:11:10 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: Michael Chang <grub-devel@gnu.org>
Subject: Re: [PATCH v2] Use full btrfs bootloader area
Message-ID: <20211216181110.rgyezu5gotoxhl6p@tomti.i.net-space.pl>
References: <20211213062549.13085-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211213062549.13085-1-mchang@suse.com>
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
X-List-Received-Date: Thu, 16 Dec 2021 18:11:16 -0000

On Mon, Dec 13, 2021 at 02:25:49PM +0800, Michael Chang via Grub-devel wrote:
> Up to now GRUB can only embed to the first 64 KiB before primary
> superblock of btrfs, effectively limiting the size that could
> consequently pose restrictions to feature enablement like advanced zstd
> compression.
>
> This patch attempts to utilize full unused area reserved by btrfs for
> bootloader outlined in the document [1] where this paragraph quoted.
>
> "The first 1MiB on each device is unused with the exception of primary
> superblock that is on the offset 64KiB and spans 4KiB."
>
> Apart from that, adjacent sectors to superblock and first block group
> are not used for embedding in case of overflow and logged access to
> adjacent sectors could be useful to tracing it up.
>
> This patch has been tested to provide out of the box support to btrfs
> zstd compression with which GRUB has been installed to the partition.
>
> [1] https://btrfs.wiki.kernel.org/index.php/Manpage/btrfs(5)#BOOTLOADER_SUPPORT
>
> Signed-off-by: Michael Chang <mchang@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

