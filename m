Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pVCWj-0004Ag-2A
	for mharc-grub-devel@gnu.org; Thu, 23 Feb 2023 09:24:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pVCWh-0004AV-00
 for grub-devel@gnu.org; Thu, 23 Feb 2023 09:24:51 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pVCWf-0004KD-JH
 for grub-devel@gnu.org; Thu, 23 Feb 2023 09:24:50 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49338 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2176898AbjBWOVw (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 23 Feb 2023 15:21:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 23 Feb 2023 15:21:50 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/3] GDB script fixes
Message-ID: <20230223142150.wlbkh5ljqvzprubn@tomti.i.net-space.pl>
References: <cover.1677003806.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1677003806.git.development@efficientek.com>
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
X-List-Received-Date: Thu, 23 Feb 2023 14:24:51 -0000

On Tue, Feb 21, 2023 at 12:28:45PM -0600, Glenn Washburn wrote:
> This series is the first 3 patches of the previous series "GDB script fixes
> and improvements", which I think it better to break into separate logical
> series. These are (most of) the fixes from that that series that stand alone.
>
> Glenn
>
> Glenn Washburn (3):
>   gdb: Fix redirection issue in dump_module_sections
>   gdb: Prevent wrapping when writing to .segments.tmp
>   gdb: If no modules have been loaded, do not try to load module symbols

For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

