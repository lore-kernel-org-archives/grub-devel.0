Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1muzAB-0002mh-3c
	for mharc-grub-devel@gnu.org; Wed, 08 Dec 2021 10:47:23 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58178)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1muzA9-0002mK-9H
 for grub-devel@gnu.org; Wed, 08 Dec 2021 10:47:21 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36571)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1muzA7-0001WY-O8
 for grub-devel@gnu.org; Wed, 08 Dec 2021 10:47:21 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38706 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2120191AbhLHPrP (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Dec 2021 16:47:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Dec 2021 16:47:08 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH 4/6] mm: document grub_free
Message-ID: <20211208154708.teg3wyckeq2ga5bj@tomti.i.net-space.pl>
References: <20211124152250.1040794-1-dja@axtens.net>
 <20211124152250.1040794-5-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211124152250.1040794-5-dja@axtens.net>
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
X-List-Received-Date: Wed, 08 Dec 2021 15:47:21 -0000

On Thu, Nov 25, 2021 at 02:22:48AM +1100, Daniel Axtens wrote:
> grub_free () posesses a surprising number of quirks, and also
> uses single-letter variable names confusingly to iterate through
> the free list.
>
> Document what's going on.
>
> Use prev and cur to iterate over the free list.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

