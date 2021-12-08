Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1muyuY-00032T-S9
	for mharc-grub-devel@gnu.org; Wed, 08 Dec 2021 10:31:14 -0500
Received: from eggs.gnu.org ([209.51.188.92]:54052)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1muyuX-0002zY-GU
 for grub-devel@gnu.org; Wed, 08 Dec 2021 10:31:13 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36535)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1muyuU-0005He-Jz
 for grub-devel@gnu.org; Wed, 08 Dec 2021 10:31:12 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38670 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2120192AbhLHPbG (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Dec 2021 16:31:06 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Dec 2021 16:31:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH 3/6] mm: grub_real_malloc: make small allocs comment
 match code
Message-ID: <20211208153104.3qf2pwu2dheaxxfb@tomti.i.net-space.pl>
References: <20211124152250.1040794-1-dja@axtens.net>
 <20211124152250.1040794-4-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211124152250.1040794-4-dja@axtens.net>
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
X-List-Received-Date: Wed, 08 Dec 2021 15:31:13 -0000

On Thu, Nov 25, 2021 at 02:22:47AM +1100, Daniel Axtens wrote:
> Small allocations move the region's *first pointer. The comment
> says that this happens for allocations under 64K. The code says
> it's for allocations under 32K. Commit 45bf8b3a7549 changed the
> code intentionally: make the comment match.
>
> Fixes: 45bf8b3a7549 ("  * grub-core/kern/mm.c (grub_real_malloc): Decrease cut-off of moving the")
> Signed-off-by: Daniel Axtens <dja@axtens.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

