Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLP6Q-0007yk-1F
	for mharc-grub-devel@gnu.org; Wed, 01 Sep 2021 08:12:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60402)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLP6O-0007ti-9J
 for grub-devel@gnu.org; Wed, 01 Sep 2021 08:12:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35783)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLP6M-0005jx-PM
 for grub-devel@gnu.org; Wed, 01 Sep 2021 08:12:23 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49254 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2106054AbhIAMMG (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 1 Sep 2021 14:12:06 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 1 Sep 2021 14:12:03 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] command: Add silent mode to read command to suppress
 input echo
Message-ID: <20210901121203.6ifq53r2pvu33yhd@tomti.i.net-space.pl>
References: <20210321202219.1947765-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210321202219.1947765-1-development@efficientek.com>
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
X-List-Received-Date: Wed, 01 Sep 2021 12:12:24 -0000

On Sun, Mar 21, 2021 at 03:22:19PM -0500, Glenn Washburn wrote:
> This conforms to the behavior of the -s option of the bash read command.
>
> docs/grub: Document the -s option for the read command.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

