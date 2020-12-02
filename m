Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkVsF-0006D2-Ib
	for mharc-grub-devel@gnu.org; Wed, 02 Dec 2020 12:25:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59954)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kkVsA-0006A8-LB
 for grub-devel@gnu.org; Wed, 02 Dec 2020 12:24:59 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:34997)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kkVs8-000823-Qs
 for grub-devel@gnu.org; Wed, 02 Dec 2020 12:24:58 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39540 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S151489AbgLBRYy (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 2 Dec 2020 18:24:54 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 2 Dec 2020 18:24:51 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v6 03/12] luks2: Remove unused argument in grub_error
Message-ID: <20201202172451.2qeckep75fxliy2w@tomti.i.net-space.pl>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1606467382.git.development@efficientek.com>
 <8527be145fcccf8b8acd155102cd66248141c794.1606467382.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8527be145fcccf8b8acd155102cd66248141c794.1606467382.git.development@efficientek.com>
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
X-List-Received-Date: Wed, 02 Dec 2020 17:25:00 -0000

On Fri, Nov 27, 2020 at 03:03:35AM -0600, Glenn Washburn wrote:
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

