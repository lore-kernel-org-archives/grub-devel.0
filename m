Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjtBP-0000WK-AM
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2019 16:57:11 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53044)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjtBN-0000VV-S1
	for grub-devel@gnu.org; Wed, 16 Jan 2019 16:57:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjtBM-0001Zg-Cd
	for grub-devel@gnu.org; Wed, 16 Jan 2019 16:57:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:39253)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gjtBL-0001Km-S4
	for grub-devel@gnu.org; Wed, 16 Jan 2019 16:57:08 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38998 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1273067AbfAPV47 (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 16 Jan 2019 22:56:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 16 Jan 2019 22:56:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Cristian Ciocaltea <cristian.ciocaltea@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] uboot: Add the missing disk write operation support
Message-ID: <20190116215656.uyv3izw5ls3sffd7@tomti.i.net-space.pl>
References: <20190115145956.21088-1-cristian.ciocaltea@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190115145956.21088-1-cristian.ciocaltea@gmail.com>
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
X-List-Received-Date: Wed, 16 Jan 2019 21:57:10 -0000

On Tue, Jan 15, 2019 at 04:59:56PM +0200, Cristian Ciocaltea wrote:
> uboot_disk_write() is currently lacking the write support
> to storage devices because, historically, those devices did not
> implement block_write() in U-Boot.
>
> The solution has been tested using a patched U-Boot loading
> and booting GRUB in a QEMU vexpress-a9 environment.
> The disk write operations were triggered with GRUB's save_env
> command.
>
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will apply this patch in a week or so.

Daniel

