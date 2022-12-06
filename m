Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2Zzg-0003LE-HF
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2022 10:36:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p2Zzd-0003JM-W9
 for grub-devel@gnu.org; Tue, 06 Dec 2022 10:36:26 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p2Zzc-0002k2-EG
 for grub-devel@gnu.org; Tue, 06 Dec 2022 10:36:25 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54610 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S170179AbiLFPgS (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 6 Dec 2022 16:36:18 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 6 Dec 2022 16:36:15 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Jeremy Szu <jeremy.szu@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-core/loader/i386: Fix initrd maximum address overflow
Message-ID: <20221206153615.74wpg3xvpcjv6taf@tomti.i.net-space.pl>
References: <20221204122509.19627-1-jeremy.szu@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221204122509.19627-1-jeremy.szu@canonical.com>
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
X-List-Received-Date: Tue, 06 Dec 2022 15:36:26 -0000

On Sun, Dec 04, 2022 at 08:25:09PM +0800, Jeremy Szu wrote:
> The current i386 initrd be limited under 1G memory and it works in most
> compressed initrd. (also initrd_addr_max case reported by kernel)
>
> addr = (addr_max - aligned_size) & ~0xFFF;
>
> Above line to calculate the reasonable address to store the initrd.
>
> However, if initrd size is greater than 1G (or initrd_addr_max), then it
> will get overflow, especially in x86_64 arch.
>
> Therefore, add a check point to prevent it overflow as well as having a
> debug log for complex story of initrd addresses.
>
> Signed-off-by: Jeremy Szu <jeremy.szu@canonical.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

