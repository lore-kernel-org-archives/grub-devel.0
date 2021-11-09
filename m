Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mkQyO-0002iM-Gu
	for mharc-grub-devel@gnu.org; Tue, 09 Nov 2021 08:15:37 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53990)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mkQyG-0002ce-Bc
 for grub-devel@gnu.org; Tue, 09 Nov 2021 08:15:28 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:47659)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mkQyD-0004Hg-Mf
 for grub-devel@gnu.org; Tue, 09 Nov 2021 08:15:28 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41074 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2117414AbhKINPU (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 9 Nov 2021 14:15:20 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 9 Nov 2021 14:15:16 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, leif@nuviainc.com, stefanb@linux.ibm.com,
	ps@pks.im
Subject: Re: [PATCH 08/19] mm: Drop unused unloading of modules on OOM
Message-ID: <20211109131516.t32viv52cuoilxfl@tomti.i.net-space.pl>
References: <20211012073008.4059133-1-dja@axtens.net>
 <20211012073008.4059133-9-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211012073008.4059133-9-dja@axtens.net>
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
X-List-Received-Date: Tue, 09 Nov 2021 13:15:33 -0000

On Tue, Oct 12, 2021 at 06:29:57PM +1100, Daniel Axtens wrote:
> From: Patrick Steinhardt <ps@pks.im>
>
> In `grub_memalign ()`, there's a commented section which would allow for
> unloading of unneeded modules in case where there is not enough free
> memory available to satisfy a request. Given that this code is never
> compiled in, let's remove it together with `grub_dl_unload_unneeded()`
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>

You should add your SOB here.

Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

