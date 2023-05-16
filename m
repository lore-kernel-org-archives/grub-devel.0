Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pyujY-0001ZN-6u
	for mharc-grub-devel@gnu.org; Tue, 16 May 2023 09:28:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pyujW-0001Z9-9T
 for grub-devel@gnu.org; Tue, 16 May 2023 09:28:54 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pyujU-0007kv-Ut
 for grub-devel@gnu.org; Tue, 16 May 2023 09:28:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39792 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2188862AbjEPN2u (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 16 May 2023 15:28:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 16 May 2023 15:28:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] INSTALL: Use exfat-utils package instead of exfatprogs
Message-ID: <20230516132849.nix7znvxwsu2aec4@tomti.i.net-space.pl>
References: <20230514042120.229775-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230514042120.229775-1-development@efficientek.com>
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
X-List-Received-Date: Tue, 16 May 2023 13:28:54 -0000

On Sat, May 13, 2023 at 11:21:20PM -0500, Glenn Washburn wrote:
> The exfat-utils package is an older package complementing exfat-fuse, and
> was the only exfat tools for a long time. The exfat filesystem testing code
> was written with these tools in mind. A newer project exfatprogs appears to
> be of better quality and functionality and was written to complement the
> somewhat new exfat kernel module. Ideally we should be using the newer
> exfatprogs. However, the commandline interface for mkfs.exfat is different
> between the two. So we can't use the exfatprogs tools until the test scripts
> have been updated to account for this. Recommend installing exfat-utils
> instead of exfatprogs for now.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

