Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mY8wP-0002H7-1T
	for mharc-grub-devel@gnu.org; Wed, 06 Oct 2021 11:34:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50544)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mY8wM-0002Dz-SA
 for grub-devel@gnu.org; Wed, 06 Oct 2021 11:34:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42867)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mY8wJ-0001w1-CQ
 for grub-devel@gnu.org; Wed, 06 Oct 2021 11:34:42 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36368 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2117149AbhJFPef (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Oct 2021 17:34:35 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Oct 2021 17:34:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 7/8] tests: Exit with skipped exit code when test not
 performed
Message-ID: <20211006153433.ktxugzxtzobtt6k2@tomti.i.net-space.pl>
References: <cover.1629874373.git.development@efficientek.com>
 <47afc3569a32b3890c3b80028ee1c67d29aaf2cc.1629874373.git.development@efficientek.com>
 <20210917214249.0bf788fd@ubuntu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210917214249.0bf788fd@ubuntu>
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
X-List-Received-Date: Wed, 06 Oct 2021 15:34:43 -0000

On Fri, Sep 17, 2021 at 09:42:49PM +0000, Glenn Washburn wrote:
> On Wed, 25 Aug 2021 02:04:01 -0500
> Glenn Washburn <development@efficientek.com> wrote:
>
> > These tests were not performed and therefore did not pass, nor fail.
> > This fixes misleading test exit code where, for instance, the
> > pseries_test will pass on i386-pc, which is not a pseries
> > architecture.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  tests/ahci_test.in          |  8 ++++----
> >  tests/cdboot_test.in        |  8 ++++----
> >  tests/core_compress_test.in |  2 +-
> >  tests/ehci_test.in          |  8 ++++----
> >  tests/fddboot_test.in       | 16 ++++++++--------
> >  tests/grub_cmd_date.in      |  2 +-
> >  tests/grub_cmd_set_date.in  |  6 +++---
> >  tests/hddboot_test.in       |  6 +++---
> >  tests/netboot_test.in       | 12 ++++++------
> >  tests/ohci_test.in          |  8 ++++----
> >  tests/partmap_test.in       |  8 ++++----
> >  tests/pata_test.in          |  6 +++---
> >  tests/pseries_test.in       |  2 +-
> >  tests/uhci_test.in          |  8 ++++----
> >  14 files changed, 50 insertions(+), 50 deletions(-)
>
> I missed that the test for grub_cmd_sleep.in on sparc64-ieee1275 should
> be skipped as well. Its a trivial change and will add it on the next
> revision of this series after review.

You can add "Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>" to
this patch too...

Daniel

