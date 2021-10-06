Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mY8oq-0006RI-6b
	for mharc-grub-devel@gnu.org; Wed, 06 Oct 2021 11:26:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49400)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mY8on-0006N9-Fb
 for grub-devel@gnu.org; Wed, 06 Oct 2021 11:26:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42847)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mY8ok-0004QV-Hl
 for grub-devel@gnu.org; Wed, 06 Oct 2021 11:26:53 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36350 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2114357AbhJFP0o (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Oct 2021 17:26:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Oct 2021 17:26:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 5/8] tests: Make setup errors in grub-fs-tester hard
 errors
Message-ID: <20211006152636.s7eennc5gyyosmoe@tomti.i.net-space.pl>
References: <cover.1629874373.git.development@efficientek.com>
 <af85ae97f6776e22540bca60b314810dc38b3ec3.1629874373.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <af85ae97f6776e22540bca60b314810dc38b3ec3.1629874373.git.development@efficientek.com>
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
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 06 Oct 2021 15:26:54 -0000

On Wed, Aug 25, 2021 at 02:03:59AM -0500, Glenn Washburn wrote:
> When a test program fails because it failed to setup the test properly, this
> does not indicate a failure in what is attempting to be tested because the
> test is never run. So exit with a hard error exit status to note this
> difference. This will allow easier detection of tests that are not actually
> being run and those that are really failing.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

