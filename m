Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mYTAC-0001Uh-Hl
	for mharc-grub-devel@gnu.org; Thu, 07 Oct 2021 09:10:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56704)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mYTA7-0001Oi-UL
 for grub-devel@gnu.org; Thu, 07 Oct 2021 09:10:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:44332)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mYTA6-0000LR-5b
 for grub-devel@gnu.org; Thu, 07 Oct 2021 09:10:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39464 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2107920AbhJGNKJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 7 Oct 2021 15:10:09 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 7 Oct 2021 15:10:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 00/10] More test fixes/improvements
Message-ID: <20211007131006.zmnrllfz53maldyb@tomti.i.net-space.pl>
References: <20210917230404.1587915-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210917230404.1587915-1-development@efficientek.com>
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
X-List-Received-Date: Thu, 07 Oct 2021 13:10:18 -0000

On Fri, Sep 17, 2021 at 11:03:54PM +0000, Glenn Washburn wrote:
> Here is another patch series of changes needed to get the make check tests
> passing on fairly recent Ubuntu/Debian systems, though most of the fixes
> are for issues on fairly old systems as well (eg. reiser fixes). The FAT
> volume label change is only needed on fairly recent systems because up until
> very recently a fairly old version of dosfstools has been used which didn't
> do invalid character checking.
>
> Glenn
>
> Glenn Washburn (10):
>   tests: Rename variable filtime -> filetime as its meant to be
>   tests: mkreiserfs only supports 4096 block size
>   tests: Disable reiserfs tests for old format because newer kernels do
>     not support them
>   tests: mkfs.btrfs now supports only 4k sector sizes and above
>   tests: Only test minix3 volumes of 1k block size
>   tests: Change FAT volume label to be with in the valid character range
>   tests: Skip hfs test only when mac_roman module is not loaded and not
>     loadable
>   grub-shell: Boot PowerPC using PMU instead of CUDA for power
>     management
>   tests: Output list of devices when partmap fails
>   tests: Do not delete filesystem images on error

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> except patch #8.

You do not need to repost whole series. Just send the patches which did
not get my RB for this and earlier series.

Daniel

