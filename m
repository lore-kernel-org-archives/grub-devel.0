Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8O2k-0004Dy-51
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 07:45:30 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38639)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8O2i-0004Ds-Po
	for grub-devel@gnu.org; Mon, 25 Mar 2019 07:45:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8O2g-0000br-Vp
	for grub-devel@gnu.org; Mon, 25 Mar 2019 07:45:28 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:55993)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8O2f-0000a3-05
	for grub-devel@gnu.org; Mon, 25 Mar 2019 07:45:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59198 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1680769AbfCYLpV (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 25 Mar 2019 12:45:21 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 25 Mar 2019 12:45:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: grub-devel@gnu.org, Eric Snowberg <eric.snowberg@oracle.com>
Subject: Re: [PATCH] ieee1275: Include a.out header in assembly of sparc64
	boot loader
Message-ID: <20190325114519.eh2rlizprw5hfbos@tomti.i.net-space.pl>
References: <20190322063553.10295-1-glaubitz@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190322063553.10295-1-glaubitz@physik.fu-berlin.de>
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
X-List-Received-Date: Mon, 25 Mar 2019 11:45:29 -0000

On Fri, Mar 22, 2019 at 07:35:55AM +0100, John Paul Adrian Glaubitz wrote:
> Recent versions of binutils dropped support for the a.out and COFF
> formats on sparc64 targets. Since the boot loader on sparc64 is
> supposed to be an a.out binary and the a.out header entries are
> rather simple to calculate in our case, we just write the header
> ourselves instead of relying on external tools to do that.
>
> Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>

LGTM, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Eric, are you OK with this patch?

Daniel

