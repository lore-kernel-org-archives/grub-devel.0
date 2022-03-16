Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUYEb-000276-GR
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2022 14:18:58 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33094)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nUYEW-000261-CU
 for grub-devel@gnu.org; Wed, 16 Mar 2022 14:18:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58467)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nUYES-0003mb-C6
 for grub-devel@gnu.org; Wed, 16 Mar 2022 14:18:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33786 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2136474AbiCPSRP (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 16 Mar 2022 19:17:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 16 Mar 2022 19:17:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] grub-mkimage: Only check aarch64 relocations when
 built for aarch64
Message-ID: <20220316181713.4ouhs6ow6ejcbrfs@tomti.i.net-space.pl>
References: <a0802259765b7304c38d9b48cad152fcd970ef19.1647451397.git.darren.kenny@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a0802259765b7304c38d9b48cad152fcd970ef19.1647451397.git.darren.kenny@oracle.com>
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
X-List-Received-Date: Wed, 16 Mar 2022 18:18:52 -0000

On Wed, Mar 16, 2022 at 05:25:04PM +0000, Darren Kenny wrote:
> Coverity flagged the switch checks for R_AARCH64_* as being logically
> dead code, since it could never happen on x86 due to the masking of the
> values earlier in the code.
>
> A check for building on __ARM_ARCH (which gcc and clang define) and for
> MKIMAGE_ELF64 (which GRUB defines) has been added to avoid this dead
> code being built in.
>
> Fixes: CID 158599
>
> Signed-off-by: Darren Kenny <darren.kenny@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

