Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQG2t-0000eG-MN
	for mharc-grub-devel@gnu.org; Mon, 13 May 2019 14:51:31 -0400
Received: from eggs.gnu.org ([209.51.188.92]:59070)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hQG2r-0000cA-Cq
	for grub-devel@gnu.org; Mon, 13 May 2019 14:51:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hQG2q-0007eV-Iw
	for grub-devel@gnu.org; Mon, 13 May 2019 14:51:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:45235)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hQG2q-0007da-70
	for grub-devel@gnu.org; Mon, 13 May 2019 14:51:28 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39458 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000201AbfEMSvY (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 13 May 2019 20:51:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 13 May 2019 20:51:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Jacob Kroon <jacob.kroon@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v5] probe: Support probing for GPT partition UUID with -g
Message-ID: <20190513185121.cc6mo227b2bgm4mw@tomti.i.net-space.pl>
References: <20190513133222.2373-1-jacob.kroon@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190513133222.2373-1-jacob.kroon@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Mon, 13 May 2019 18:51:30 -0000

On Mon, May 13, 2019 at 03:32:22PM +0200, Jacob Kroon wrote:
> Linux supports root=PARTUUID=<partuuid> boot argument, so add
> support for probing it. Compared to the fs UUID, the partition
> UUID does not change when reformatting a partition.
>
> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

