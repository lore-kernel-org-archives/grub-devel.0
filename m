Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEUhi-0001am-Pw
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 08:55:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qEUhc-0001RA-RP
 for grub-devel@gnu.org; Wed, 28 Jun 2023 08:55:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qEUha-00024V-RG
 for grub-devel@gnu.org; Wed, 28 Jun 2023 08:55:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36350 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2193589AbjF1MzE (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 28 Jun 2023 14:55:04 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 28 Jun 2023 14:55:03 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Subject: Re: [PATCH 0/4] Various corrections
Message-ID: <20230628125503.3p24p5pjcyuqdpgy@tomti.i.net-space.pl>
References: <cover.1687946750.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1687946750.git.development@efficientek.com>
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
X-List-Received-Date: Wed, 28 Jun 2023 12:55:21 -0000

On Wed, Jun 28, 2023 at 05:10:06AM -0500, Glenn Washburn wrote:
> These are all fairly trivial changes, so I lumped them together.
>
> Glenn
>
> Glenn Washburn (4):
>   misc: Fix typo
>   misc: Add space after comma in function argument list
>   docs: Minor corrections
>   docs: Add missing assumption

For all patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

