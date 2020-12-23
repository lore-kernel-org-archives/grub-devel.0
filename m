Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ksDZy-0003AP-Oq
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2020 18:30:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45408)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ksDZw-00039l-Sk
 for grub-devel@gnu.org; Wed, 23 Dec 2020 18:30:00 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43813)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ksDZv-00031Y-0L
 for grub-devel@gnu.org; Wed, 23 Dec 2020 18:30:00 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42296 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S168481AbgLWX3y (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Dec 2020 00:29:54 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Dec 2020 00:29:52 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Richard Laager <rlaager@wiktel.com>, Doug Goldstein <cardoe@cardoe.com>,
 Colin Watson <cjwatson@ubuntu.com>
Subject: Re: [PATCH] zfs: fix LINUX_ROOT_DEVICE when grub-probe fails
Message-ID: <20201223232952.2d5keunaxjh6x3sd@tomti.i.net-space.pl>
References: <20201218022714.6329-1-cardoe@cardoe.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20201218022714.6329-1-cardoe@cardoe.com>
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
X-List-Received-Date: Wed, 23 Dec 2020 23:30:01 -0000

On Thu, Dec 17, 2020 at 08:27:14PM -0600, Doug Goldstein wrote:
> When grub-probe fails, the current code is to just stuff an empty result
> in which causes the user to not knowingly have a system that no longer
> boots. grub-probe can fail because the ZFS pool that contains the root
> filesystem might have features that grub does not yet support which is a
> common configuration for people with a rpool and a bpool. This behavior
> uses the zdb utility to dump the same value as the filesystem label
> would print.
>
> Signed-off-by: Doug Goldstein <cardoe@cardoe.com>

For an unknown reason xgettext hangs during build after this patch.
Could you check what is going on?

Daniel

