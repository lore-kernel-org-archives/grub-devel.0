Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1go5rn-0000BC-O9
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2019 07:18:19 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44140)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1go5rl-0000B6-Lp
	for grub-devel@gnu.org; Mon, 28 Jan 2019 07:18:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1go5rg-00007H-3g
	for grub-devel@gnu.org; Mon, 28 Jan 2019 07:18:17 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:51571)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1go5rf-0008Qp-OG
	for grub-devel@gnu.org; Mon, 28 Jan 2019 07:18:12 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52616 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1833518AbfA1MSE (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 28 Jan 2019 13:18:04 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 28 Jan 2019 13:18:01 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>,
	Peter Jones <pjones@redhat.com>, Jon Masters <jcm@redhat.com>
Subject: Re: [PATCH v5 1/3] mkimage: Use EFI32_HEADER_SIZE define in arm-efi
	case
Message-ID: <20190128121801.zr52dvgdka4qmvgx@tomti.i.net-space.pl>
References: <20190125114516.12127-1-agraf@suse.de>
	<20190125114516.12127-2-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190125114516.12127-2-agraf@suse.de>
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
X-List-Received-Date: Mon, 28 Jan 2019 12:18:18 -0000

On Fri, Jan 25, 2019 at 12:45:14PM +0100, Alexander Graf wrote:
> The efi-arm case was defining its own header size calculation, even though it's
> 100% identical to the common EFI32_HEADER_SIZE definition.
>
> So let's clean it up to use the common define.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

