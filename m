Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1olVHq-0008Oh-MN
	for mharc-grub-devel@gnu.org; Thu, 20 Oct 2022 09:08:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59376)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1olVHd-0007zM-Vh
 for grub-devel@gnu.org; Thu, 20 Oct 2022 09:08:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:52105)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1olVHb-00051R-6q
 for grub-devel@gnu.org; Thu, 20 Oct 2022 09:08:25 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44066 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152259AbiJTNIV (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Oct 2022 15:08:21 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Oct 2022 15:08:18 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] diskfilter: don't make a RAID array with more than 1024
 disks
Message-ID: <20221020130818.fgojutkk23mt5ht4@tomti.i.net-space.pl>
References: <20221019092322.1299368-1-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221019092322.1299368-1-dja@axtens.net>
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
X-List-Received-Date: Thu, 20 Oct 2022 13:08:37 -0000

On Wed, Oct 19, 2022 at 08:23:22PM +1100, Daniel Axtens wrote:
> This is 'belt and braces' with commit 12e20a6a695f ("disk/diskfilter:
> Check calloc() result for NULL"): we end up trying to use too much memory
> in situations like corrupted Linux software raid setups purporting to
> use a huge number of disks. Simply refuse to permit such configurations.
>
> 1024 is a bit arbitrary, yes, and I feel a bit like I'm tempting fate
> here, but I think 1024 disks in an array (that grub has to read to boot!)
> should be enough for anyone.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

