Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pVZsW-00056f-2H
	for mharc-grub-devel@gnu.org; Fri, 24 Feb 2023 10:20:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pVZsT-00053d-7Z
 for grub-devel@gnu.org; Fri, 24 Feb 2023 10:20:53 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pVZsQ-0003uE-Qb
 for grub-devel@gnu.org; Fri, 24 Feb 2023 10:20:52 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60750 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2167683AbjBXPUX (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 24 Feb 2023 16:20:23 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 24 Feb 2023 16:20:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests: grub_cmd_cryptomount should hard error when
 pre-requisites are not met
Message-ID: <20230224152019.2frpmdv6tmiyxftd@tomti.i.net-space.pl>
References: <20230216070821.2142245-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230216070821.2142245-1-development@efficientek.com>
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
X-List-Received-Date: Fri, 24 Feb 2023 15:20:53 -0000

On Thu, Feb 16, 2023 at 01:08:21AM -0600, Glenn Washburn wrote:
> Tests should be SKIP'd only when they do not apply to a particular target.
> Hard errors are for when the test should run but can not be setup properly.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

