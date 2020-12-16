Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kpVf6-0004Pf-Se
	for mharc-grub-devel@gnu.org; Wed, 16 Dec 2020 07:12:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43726)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kpVf4-0004PM-B2
 for grub-devel@gnu.org; Wed, 16 Dec 2020 07:12:06 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:58794)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kpVf1-0007wp-OD
 for grub-devel@gnu.org; Wed, 16 Dec 2020 07:12:06 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47900 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1113724AbgLPML4 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 16 Dec 2020 13:11:56 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 16 Dec 2020 13:11:53 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v9 1/6] luks2: Convert to crypt sectors from grub native
 sectors
Message-ID: <20201216121153.bm3gtjjgxnameoeh@tomti.i.net-space.pl>
References: <cover.1608074336.git.development@efficientek.com>
 <2254f177df156e3390867165315b0d141464c2de.1608074337.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2254f177df156e3390867165315b0d141464c2de.1608074337.git.development@efficientek.com>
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
X-List-Received-Date: Wed, 16 Dec 2020 12:12:06 -0000

On Tue, Dec 15, 2020 at 05:31:06PM -0600, Glenn Washburn wrote:
> The function grub_disk_native_sectors(source) returns the number of sectors
> of source in grub native (512-byte) sectors, not source sized sectors. So
> the conversion needs to use GRUB_DISK_SECTOR_BITS. the grub native sector
> size.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

