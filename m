Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nHT4v-0001la-98
	for mharc-grub-devel@gnu.org; Tue, 08 Feb 2022 11:10:53 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58122)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nHT4k-0001be-V5
 for grub-devel@gnu.org; Tue, 08 Feb 2022 11:10:48 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36065)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nHT4f-0008Oo-RW
 for grub-devel@gnu.org; Tue, 08 Feb 2022 11:10:40 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33866 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2112221AbiBHQKe (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 8 Feb 2022 17:10:34 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 8 Feb 2022 17:10:32 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Vladimir Serbinenko <phcoder@gmail.com>, grub-devel@gnu.org
Subject: Re: [PATCH 2/2] tests: Add check-native and check-nonnative make
 targets
Message-ID: <20220208161032.a64aq2xil6ovt7u3@tomti.i.net-space.pl>
References: <cover.1642038982.git.development@efficientek.com>
 <d334efa2c0aa0b2a30c67459c522947ceffc6ff3.1642038982.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d334efa2c0aa0b2a30c67459c522947ceffc6ff3.1642038982.git.development@efficientek.com>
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
X-List-Received-Date: Tue, 08 Feb 2022 16:10:49 -0000

On Wed, Jan 12, 2022 at 08:19:04PM -0600, Glenn Washburn wrote:
> This allows for testing only tests that run directly on the build machine or
> only tests that run in a virtualized environment. When testing multiple
> targets on the same build machine the native tests only need to be run once
> for all targets. Whereas, the nonnative tests must be run for each target
> because the test is potentially compiled differently for each target.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

This patch makes bootstrap unhappy:
  Makefile.am:27: warning: check_SCRIPTS multiply defined in condition TRUE ...
  conf/Makefile.common:107: ... 'check_SCRIPTS' previously defined here
  Makefile.am:10:   'conf/Makefile.common' included from here
  Makefile.am:28: warning: check_PROGRAMS multiply defined in condition TRUE ...
  conf/Makefile.common:110: ... 'check_PROGRAMS' previously defined here
  Makefile.am:10:   'conf/Makefile.common' included from here
  Makefile.am:29: warning: TESTS multiply defined in condition TRUE ...
  conf/Makefile.common:128: ... 'TESTS' previously defined here
  Makefile.am:10:   'conf/Makefile.common' included from here

I have just taken patch #1.

Daniel

