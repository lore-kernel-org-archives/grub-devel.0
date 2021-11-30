Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ms6Ow-0001rr-9T
	for mharc-grub-devel@gnu.org; Tue, 30 Nov 2021 11:54:42 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52414)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ms6Ou-0001ri-Rk
 for grub-devel@gnu.org; Tue, 30 Nov 2021 11:54:40 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52623)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ms6Oo-0006QC-Od
 for grub-devel@gnu.org; Tue, 30 Nov 2021 11:54:40 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53592 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2119137AbhK3QyW (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 30 Nov 2021 17:54:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 30 Nov 2021 17:54:16 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@debian.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] minilzo: Update to minilzo-2.10
Message-ID: <20211130165416.cv6bvoujfm6c27u4@tomti.i.net-space.pl>
References: <YaQWtOFeo+PE6GPr@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <YaQWtOFeo+PE6GPr@riva.ucam.org>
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
X-List-Received-Date: Tue, 30 Nov 2021 16:54:41 -0000

On Sun, Nov 28, 2021 at 11:54:28PM +0000, Colin Watson wrote:
> minilzo fails to build on a number of Debian release architectures
> (armel, mips64el, mipsel, ppc64el) with errors such as:
>
>   ../../grub-core/lib/minilzo/minilzo.c: In function 'lzo_memops_get_le16':
>   ../../grub-core/lib/minilzo/minilzo.c:3479:11: error: dereferencing type-punned pointer will break strict-aliasing rules [-Werror=strict-aliasing]
>    3479 |         * (lzo_memops_TU2p) (lzo_memops_TU0p) (dd) = * (const lzo_memops_TU2p) (const lzo_memops_TU0p) (ss); \
>         |           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>   ../../grub-core/lib/minilzo/minilzo.c:3530:5: note: in expansion of macro 'LZO_MEMOPS_COPY2'
>    3530 |     LZO_MEMOPS_COPY2(&v, ss);
>         |     ^~~~~~~~~~~~~~~~
>
> The latest upstream version is 2.10, so updating to it seems like a good
> idea on general principles, and it fixes builds on all the above
> architectures.
>
> The update procedure documented in the GRUB Developers Manual worked; I
> just updated the version numbers to make it clear that it's been
> executed recently.
>
> Signed-off-by: Colin Watson <cjwatson@debian.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

