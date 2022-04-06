Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nc9DT-0001ep-KJ
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2022 13:13:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51732)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nc9DR-0001eK-Th
 for grub-devel@gnu.org; Wed, 06 Apr 2022 13:13:09 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:53725)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nc9DQ-00055Z-D0
 for grub-devel@gnu.org; Wed, 06 Apr 2022 13:13:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39690 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2127819AbiDFRNC (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Apr 2022 19:13:02 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Apr 2022 19:13:00 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH v8 0/7] Cryptodisk detached headers and key files
Message-ID: <20220406171300.y6o4kgbvjgehxfc4@tomti.i.net-space.pl>
References: <cover.1641092534.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1641092534.git.development@efficientek.com>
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
X-List-Received-Date: Wed, 06 Apr 2022 17:13:10 -0000

On Sat, Jan 01, 2022 at 09:52:53PM -0600, Glenn Washburn wrote:
> This patch series is an updated version of the v7 sent by Denis Carikli with
> modifications to reflect changes in argument passing to crypto backends. The
> previous patch #6 titled "Add support for LUKS1 key files" has been removed
> as its not needed anymore. Patches #6 and #7 are new, for updating the
> cryptomount help string and adding support for detached headers in the LUKS2
> crypto backend, respectively.
>
> I modified the commit tags from v7 as seemed appropriate to me, but they may
> not be desirable as-is.
>
> Glenn
>
> Denis 'GNUtoo' Carikli (2):
>   cryptodisk: luks: unify grub_cryptodisk_dev function names
>   cryptodisk: geli: unify grub_cryptodisk_dev function names
>
> Glenn Washburn (3):
>   cryptodisk: enable the backends to implement detached headers
>   cryptodisk: Improve cryptomount short help string
>   luks2: Add detached header support
>
> John Lane (2):
>   cryptodisk: add support for LUKS1 detached headers
>   cryptodisk: enable the backends to implement key files

I think most of the patches if not all require shorter or longer
explanation why they are needed, what they are doing, etc. One liner
subject is not enough for this patch series. Additionally, there are
missing additions to the documentation. Please correct that and I will
continue reviewing the series.

Daniel

