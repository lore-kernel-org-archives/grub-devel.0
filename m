Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1muysM-0001Mj-Cx
	for mharc-grub-devel@gnu.org; Wed, 08 Dec 2021 10:28:58 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53520)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1muysK-0001MY-Ib
 for grub-devel@gnu.org; Wed, 08 Dec 2021 10:28:56 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36528)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1muysJ-0004yb-3O
 for grub-devel@gnu.org; Wed, 08 Dec 2021 10:28:56 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38666 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2123795AbhLHP2s (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Dec 2021 16:28:48 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Dec 2021 16:28:45 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH 2/6] mm: clarify grub_real_malloc
Message-ID: <20211208152845.xe7kbexwabvyulhr@tomti.i.net-space.pl>
References: <20211124152250.1040794-1-dja@axtens.net>
 <20211124152250.1040794-3-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211124152250.1040794-3-dja@axtens.net>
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
X-List-Received-Date: Wed, 08 Dec 2021 15:28:56 -0000

On Thu, Nov 25, 2021 at 02:22:46AM +1100, Daniel Axtens wrote:
> When iterating through the singly linked list of free blocks,
> grub_real_malloc uses p and q for the current and previous blocks
> respectively. This isn't super clear, so swap to using prev and cur.
>
> This makes another quirk more obvious. The comment at the top of
> grub_real_malloc might lead you to believe that the function will
> allocate from *first if there is space in that block.
>
> It actually doesn't do that, and it can't do that with the current
> data structures. If we used up all of *first, we would need to change
> the ->next of the previous block to point to *first->next, but we
> can't do that because it's a singly linked list and we don't have
> access to *first's previous block.
>
> What grub_real_malloc actually does is set *first to the initial
> previous block, and *first->next is the block we try to allocate
> from. That allows us to keep all the data structures consistent.
>
> Document that.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

