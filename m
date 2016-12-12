Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cGUeI-0002WI-9N
	for mharc-grub-devel@gnu.org; Mon, 12 Dec 2016 12:44:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49819)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cGTfH-0006MK-8A
	for grub-devel@gnu.org; Mon, 12 Dec 2016 11:41:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cGTfB-0007Dl-If
	for grub-devel@gnu.org; Mon, 12 Dec 2016 11:41:23 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:54974)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cGTfB-0007D4-8s
	for grub-devel@gnu.org; Mon, 12 Dec 2016 11:41:17 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1689673AbcLLQlP (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 12 Dec 2016 17:41:15 +0100
Date: Mon, 12 Dec 2016 17:41:15 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: stanislav.kholmanskikh@oracle.com, grub-devel@gnu.org
Cc: vasily.isaenko@oracle.com
Subject: Re: [PATCH V3 2/2] ofnet: implement the receive buffer
Message-ID: <20161212164115.GC6640@router-fw-old.local.net-space.pl>
References: <1481555019-15777-1-git-send-email-stanislav.kholmanskikh@oracle.com>
	<1481555019-15777-3-git-send-email-stanislav.kholmanskikh@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1481555019-15777-3-git-send-email-stanislav.kholmanskikh@oracle.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 12 Dec 2016 16:41:27 -0000

On Mon, Dec 12, 2016 at 06:03:39PM +0300, Stanislav Kholmanskikh wrote:
> get_card_packet() from ofnet.c allocates a netbuff based on the device's MTU:
>
>  nb = grub_netbuff_alloc (dev->mtu + 64 + 2);
>
> In the case when the MTU is large, and the received packet is
> relatively small, this leads to allocation of significantly more memory,
> than it's required. An example could be transmission of TFTP packets
> with 0x400 blksize via a network card with 0x10000 MTU.
>
> This patch implements a per-card receive buffer in a way similar to efinet.c,
> and makes get_card_packet() allocate a netbuff of the received data size.
>
> Signed-off-by: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

