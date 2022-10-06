Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ogRBM-0000gi-A7
	for mharc-grub-devel@gnu.org; Thu, 06 Oct 2022 09:45:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54920)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ogRBF-0000aS-Bi
 for grub-devel@gnu.org; Thu, 06 Oct 2022 09:44:54 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35831)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ogRBD-000756-Do
 for grub-devel@gnu.org; Thu, 06 Oct 2022 09:44:52 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60562 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2158943AbiJFNmO (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 6 Oct 2022 15:42:14 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 6 Oct 2022 15:42:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] diskfilter: check calloc() result for NULL
Message-ID: <20221006134212.q7f3q7k3heydijcd@tomti.i.net-space.pl>
References: <20220821122236.32491-1-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220821122236.32491-1-dja@axtens.net>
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
X-List-Received-Date: Thu, 06 Oct 2022 13:44:54 -0000

On Sun, Aug 21, 2022 at 10:22:35PM +1000, Daniel Axtens wrote:
> With wildly corrupt inputs, we can end up trying to calloc a very
> large amount of memory, which will fail and give us a NULL pointer.
> We need to check that to avoid a crash. (And, even if we blocked
> such inputs, it is good practice to check the results of allocations
> anyway.)
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

