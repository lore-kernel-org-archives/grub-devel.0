Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pmafm-0002Uj-6c
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2023 09:38:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pmafk-0002UT-Kg
 for grub-devel@gnu.org; Wed, 12 Apr 2023 09:38:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pmafh-0004cj-N7
 for grub-devel@gnu.org; Wed, 12 Apr 2023 09:38:03 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37092 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2178917AbjDLNaK (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Apr 2023 15:30:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Apr 2023 15:30:07 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests/util/grub-fs-tester: Add missing redirect to
 /dev/null
Message-ID: <20230412133007.foefw73sno373uq5@tomti.i.net-space.pl>
References: <20230410031557.896101-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230410031557.896101-1-development@efficientek.com>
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
X-List-Received-Date: Wed, 12 Apr 2023 13:38:04 -0000

On Mon, Apr 10, 2023 at 03:15:57AM +0000, Glenn Washburn wrote:
> In filesystem timestamp test, a check is done to verify that the timestamp
> for a file as reported in Linux by the filesystem is within a few seconds
> of the timestamp as reported by GRUB. This is done by grepping the output
> of GRUB's ls command for the timestamp as reported by the filesystem in
> Linux and for each of 3 seconds past that timestamp. All of these checks
> except one redirect the output of grep to /dev/null. Fix this exception
> to behave as the other checks.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

