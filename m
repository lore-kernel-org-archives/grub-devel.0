Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gm14E-00040i-51
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2019 13:46:34 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45376)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gm14A-0003yz-Uu
	for grub-devel@gnu.org; Tue, 22 Jan 2019 13:46:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gm13m-0004d0-35
	for grub-devel@gnu.org; Tue, 22 Jan 2019 13:46:17 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:38261)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gm13j-0004Iw-K8
	for grub-devel@gnu.org; Tue, 22 Jan 2019 13:46:04 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45100 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1271995AbfAVRjo (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 22 Jan 2019 18:39:44 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 22 Jan 2019 18:39:40 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Cristian Ciocaltea <cristian.ciocaltea@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2] uboot: Add the missing disk write operation support
Message-ID: <20190122173940.7l5qs2qnrkdss5l6@tomti.i.net-space.pl>
References: <20190122100210.26426-1-cristian.ciocaltea@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190122100210.26426-1-cristian.ciocaltea@gmail.com>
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
X-List-Received-Date: Tue, 22 Jan 2019 18:46:32 -0000

On Tue, Jan 22, 2019 at 12:02:10PM +0200, Cristian Ciocaltea wrote:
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
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>
> Changes since v1:
>  * Fix compiler error when building with '-Werror=discarded-qualifiers':
>    passing argument 2 of 'grub_uboot_dev_write' discards 'const'
>    qualifier from pointer target type

Pushed. Thanks!

Daniel

