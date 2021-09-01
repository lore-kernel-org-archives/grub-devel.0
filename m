Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLPMd-0008JF-Ne
	for mharc-grub-devel@gnu.org; Wed, 01 Sep 2021 08:29:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35928)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLPMa-0008Ep-JM
 for grub-devel@gnu.org; Wed, 01 Sep 2021 08:29:08 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35802)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLPMW-0005of-MH
 for grub-devel@gnu.org; Wed, 01 Sep 2021 08:29:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49266 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1966956AbhIAM3A (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 1 Sep 2021 14:29:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 1 Sep 2021 14:28:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] fs: Allow number of blocks in block list to be optional, 
 defaulting length to device length
Message-ID: <20210901122858.rhhbpn7pxvamtwka@tomti.i.net-space.pl>
References: <20210321180910.1828890-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210321180910.1828890-1-development@efficientek.com>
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
X-List-Received-Date: Wed, 01 Sep 2021 12:29:08 -0000

On Sun, Mar 21, 2021 at 01:09:10PM -0500, Glenn Washburn wrote:
> This is primarily useful to do something like "loopback newdev (dev)8+" to
> create a device that skips the first 4K, which may contain a container
> header, eg. a non-standard RAID1 header, that grub does not recognize. This
> would allow that container data to be potentially accessed up to the end of
> container, which may be necessary for some layouts that store data at the
> end. There is currently not a good way to programmatically get the number
> of sectors on a disk to set the appropriate length of the blocklist.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

