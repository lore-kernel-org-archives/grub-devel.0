Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p81O7-00076P-UE
	for mharc-grub-devel@gnu.org; Wed, 21 Dec 2022 10:52:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p81O5-00075c-99
 for grub-devel@gnu.org; Wed, 21 Dec 2022 10:52:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p81O3-0004KG-VB
 for grub-devel@gnu.org; Wed, 21 Dec 2022 10:52:08 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43274 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2162454AbiLUPwF (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 21 Dec 2022 16:52:05 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 21 Dec 2022 16:52:02 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: peterz@infradead.org
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH v2 3/3] pci: Rename GRUB_PCI_CLASS_*
Message-ID: <20221221155202.j5yjmbvo6thuc2jt@tomti.i.net-space.pl>
References: <20220826110142.966628595@alderlake.programming.kicks-ass.net>
 <20220826111358.371003497@alderlake.programming.kicks-ass.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220826111358.371003497@alderlake.programming.kicks-ass.net>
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
X-List-Received-Date: Wed, 21 Dec 2022 15:52:09 -0000

On Fri, Aug 26, 2022 at 01:01:45PM +0200, peterz@infradead.org wrote:
> Glenn suggested to rename the existing PCI_CLASS defines to have
> explicit class and subclass names.
>
> Suggested-by: Glenn Washburn <development@efficientek.com>
> Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

