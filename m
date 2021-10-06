Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mY8qp-00026S-5y
	for mharc-grub-devel@gnu.org; Wed, 06 Oct 2021 11:28:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49662)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mY8qn-00021k-QO
 for grub-devel@gnu.org; Wed, 06 Oct 2021 11:28:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42851)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mY8qk-0005v2-HO
 for grub-devel@gnu.org; Wed, 06 Oct 2021 11:28:57 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36354 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2114357AbhJFP2u (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Oct 2021 17:28:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Oct 2021 17:28:48 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 6/8] tests: A failure of mktemp should cause the test
 script to exit with code 99
Message-ID: <20211006152848.g2k2qzahvlf66aba@tomti.i.net-space.pl>
References: <cover.1629874373.git.development@efficientek.com>
 <fcb2b7a066caf2cff38eebace616e293fd9c4e70.1629874373.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fcb2b7a066caf2cff38eebace616e293fd9c4e70.1629874373.git.development@efficientek.com>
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
X-List-Received-Date: Wed, 06 Oct 2021 15:28:58 -0000

On Wed, Aug 25, 2021 at 02:04:00AM -0500, Glenn Washburn wrote:
> A test exiting with code 99 means that there was an error in the test itself
> and not a failure in the thing being tested (also known as a hard error).
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

