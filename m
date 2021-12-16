Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mxwJn-0004gG-6s
	for mharc-grub-devel@gnu.org; Thu, 16 Dec 2021 14:21:31 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45592)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mxwJg-0004cV-CZ
 for grub-devel@gnu.org; Thu, 16 Dec 2021 14:21:24 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49695)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mxwJf-000866-3s
 for grub-devel@gnu.org; Thu, 16 Dec 2021 14:21:24 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53474 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2125231AbhLPTVO (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Dec 2021 20:21:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Dec 2021 20:21:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>,
 James Bottomley <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH v5 5/9] cryptodisk: Improve cryptomount -u error message
Message-ID: <20211216192112.3puhunlcxiki4r4x@tomti.i.net-space.pl>
References: <cover.1639069499.git.development@efficientek.com>
 <53a2d29b494cdf476f6cccf4023e015a410e6f83.1639069499.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <53a2d29b494cdf476f6cccf4023e015a410e6f83.1639069499.git.development@efficientek.com>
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
X-List-Received-Date: Thu, 16 Dec 2021 19:21:24 -0000

On Thu, Dec 09, 2021 at 11:14:54AM -0600, Glenn Washburn wrote:
> When a cryptmount is specified with a UUID, but no cryptodisk backends find
> a disk with that UUID, return a more detailed message giving telling the
> user that they might not have a needed cryptobackend module loaded.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

