Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gmfVr-0002Hq-Id
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2019 08:57:47 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35900)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gmfVo-0002G6-Vi
	for grub-devel@gnu.org; Thu, 24 Jan 2019 08:57:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gmfVk-0001Qo-C3
	for grub-devel@gnu.org; Thu, 24 Jan 2019 08:57:41 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43434)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gmfVc-0001JN-Un
	for grub-devel@gnu.org; Thu, 24 Jan 2019 08:57:34 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47446 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1001449AbfAXN53 (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 24 Jan 2019 14:57:29 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 24 Jan 2019 14:57:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>,
	Peter Jones <pjones@redhat.com>, Jon Masters <jcm@redhat.com>,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>
Subject: Re: [PATCH v4 1/2] mkimage: Use EFI32_HEADER_SIZE define in arm-efi
	case
Message-ID: <20190124135727.ul6eshdgnebe4zso@tomti.i.net-space.pl>
References: <20190123153458.35215-1-agraf@suse.de>
	<20190123153458.35215-2-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190123153458.35215-2-agraf@suse.de>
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
X-List-Received-Date: Thu, 24 Jan 2019 13:57:45 -0000

On Wed, Jan 23, 2019 at 04:34:57PM +0100, Alexander Graf wrote:
> The efi-arm case was defining its own header size calculation, even though it's
> 100% identical to the common EFI32_HEADER_SIZE definition.
>
> So let's clean it up to use the common define.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

