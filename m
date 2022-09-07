Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oVzqJ-0003Ob-AQ
	for mharc-grub-devel@gnu.org; Wed, 07 Sep 2022 14:32:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39804)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oVzqF-0003Mh-FC
 for grub-devel@gnu.org; Wed, 07 Sep 2022 14:32:03 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60957)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oVzqD-0004vN-7H
 for grub-devel@gnu.org; Wed, 07 Sep 2022 14:32:03 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60992 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2150992AbiIGSb4 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 7 Sep 2022 20:31:56 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 7 Sep 2022 20:31:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Theodore Ts'o <tytso@mit.edu>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] fs/ext2: ignore the large_dir incompat feature
Message-ID: <20220907183153.67sfomf3pu4qfc4i@tomti.i.net-space.pl>
References: <20220831024159.1219231-1-tytso@mit.edu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220831024159.1219231-1-tytso@mit.edu>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 07 Sep 2022 18:32:04 -0000

On Tue, Aug 30, 2022 at 10:41:59PM -0400, Theodore Ts'o wrote:
> Recently, ext4 added the a large_dRecently, ext4 added the a large_dir
> feature, which adds support for a 3 level htree directory support.
>
> Grub supports existing file systems with htree directories by ignoring
> their existence, and since the index nodes for the hash tree look like
> deleted directory entries (by design), grub can simply do a brute
> force O(n) linear search of directories.  The same is true for 3 level
> deep htrees indicated by large_dir feature flag.
>
> Hence, it is safe for gub to ignore the large_dir incompat feature.
>
> Fixes: https://savannah.gnu.org/bugs/?61606
>
> Signed-off-by: Theodore Ts'o <tytso@mit.edu>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

> ---
>
> I submitted this patch back in December 2021, not realizing that
> apparently no one is actually scanning the bug tracking system on
> savannah.gnu.org even though it is listed as the official bug tracking
> system for GRUB.  So I'm trying to submit this via grub-devel.

Thank you for sending this to grub-devel. Sadly due to lack of resources
we are not able to actively check our bug tracking system. I will update
the GRUB web page appropriately. Sorry for inconvenience.

Daniel

