Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nPW2a-0005YQ-1T
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2022 15:57:44 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44940)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nPW2X-0005Px-Q2
 for grub-devel@gnu.org; Wed, 02 Mar 2022 15:57:41 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43499)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nPW2W-000540-9R
 for grub-devel@gnu.org; Wed, 02 Mar 2022 15:57:41 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43166 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1970757AbiCBU5g (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 2 Mar 2022 21:57:36 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 2 Mar 2022 21:57:34 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Chad Kimes <chkimes@github.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] Fix vlan networking on little-endian systems
Message-ID: <20220302205734.hgknranmbexp3fjs@tomti.i.net-space.pl>
References: <20220302192122.263829-1-chkimes@github.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220302192122.263829-1-chkimes@github.com>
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
X-List-Received-Date: Wed, 02 Mar 2022 20:57:42 -0000

On Wed, Mar 02, 2022 at 02:21:22PM -0500, Chad Kimes via Grub-devel wrote:
> Vlan configuration seems to have never worked on little-endian systems. This is
> likely because VLANTAG_IDENTIFIER is not byte-swapped before copying into the
> net buffer, nor is vlantag. We can resolve this by using grub_cpu_to_be16 and
> its inverse when copying vlan info to/from the net buffer.
>
> Signed-off-by: Chad Kimes <chkimes@github.com>

Thank you for fixing this.

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

