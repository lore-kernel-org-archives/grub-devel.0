Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mY8zD-0007os-NP
	for mharc-grub-devel@gnu.org; Wed, 06 Oct 2021 11:37:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50998)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mY8zB-0007la-W6
 for grub-devel@gnu.org; Wed, 06 Oct 2021 11:37:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42877)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mY8zA-0005sm-Km
 for grub-devel@gnu.org; Wed, 06 Oct 2021 11:37:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36374 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2114353AbhJFPhe (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Oct 2021 17:37:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Oct 2021 17:37:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 8/8] tests: Use @BUILD_SHEBANG@ autoconf var instead
 of literal shell
Message-ID: <20211006153731.d3y6rhunzp5z3ac6@tomti.i.net-space.pl>
References: <cover.1629874373.git.development@efficientek.com>
 <40f77d41bfc7ca4dcda4975cd716bd9e10db7660.1629874373.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <40f77d41bfc7ca4dcda4975cd716bd9e10db7660.1629874373.git.development@efficientek.com>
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
X-List-Received-Date: Wed, 06 Oct 2021 15:37:38 -0000

On Wed, Aug 25, 2021 at 02:04:02AM -0500, Glenn Washburn wrote:
> This bring this test in line with the rest of the test scripts.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

