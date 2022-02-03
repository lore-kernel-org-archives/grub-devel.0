Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nFgPt-00061W-6c
	for mharc-grub-devel@gnu.org; Thu, 03 Feb 2022 13:01:09 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35756)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nFgPg-0005yh-Ts
 for grub-devel@gnu.org; Thu, 03 Feb 2022 13:00:59 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:45535)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nFgPc-0007CK-0y
 for grub-devel@gnu.org; Thu, 03 Feb 2022 13:00:56 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54762 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2129774AbiBCSAi (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Feb 2022 19:00:38 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Feb 2022 19:00:32 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Vladimir Serbinenko <phcoder@gmail.com>, grub-devel@gnu.org
Subject: Re: [PATCH 0/2] Add check-native and check-nonnative as make targets
Message-ID: <20220203180032.2t3knk7bfydwb7fc@tomti.i.net-space.pl>
References: <cover.1642038982.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1642038982.git.development@efficientek.com>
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
X-List-Received-Date: Thu, 03 Feb 2022 18:00:59 -0000

On Wed, Jan 12, 2022 at 08:19:02PM -0600, Glenn Washburn wrote:
> Tests can be put into two categories, native (tests that run on the build
> system) and non-native (tests run in QEMU). For any two targets (even of
> completely different architectures), the native tests will be running the
> same binary code (because they will be compiled for and run on the build
> machine), and thus will have the same result. So when building and
> running tests for multiple targets on a build machine, the native tests on
> need be run once. This can decrease the runtime of a multi-target test run
> significantly (like hours). This patch series makes it possible to run only
> run the non-native tests (skipping the native tests) by partitioning the set
> of tests into native and non-native based on whether QEMU is used by the test.
> The first patch is not necessary, but makes things look cleaner.

For both Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

