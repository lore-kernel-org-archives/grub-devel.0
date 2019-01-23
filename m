Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gmFaz-0002jS-3u
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2019 05:17:21 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35260)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gmFax-0002iI-K0
	for grub-devel@gnu.org; Wed, 23 Jan 2019 05:17:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gmFaw-0008Fz-DC
	for grub-devel@gnu.org; Wed, 23 Jan 2019 05:17:19 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:40693)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gmFaw-0008AH-12
	for grub-devel@gnu.org; Wed, 23 Jan 2019 05:17:18 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46260 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1271478AbfAWKRP (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 23 Jan 2019 11:17:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 23 Jan 2019 11:17:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org, Alexander Graf <agraf@suse.de>
Subject: Re: [PATCH] linux, efi, arm*, fdt: break FDT extra allocation space
	out into a #define
Message-ID: <20190123101712.pvcbs2pb4sh3aelh@tomti.i.net-space.pl>
References: <20190122165941.3034-1-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190122165941.3034-1-leif.lindholm@linaro.org>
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
X-List-Received-Date: Wed, 23 Jan 2019 10:17:20 -0000

On Tue, Jan 22, 2019 at 04:59:41PM +0000, Leif Lindholm wrote:
> A certain amount of dynamic space is required for the handover from
> GRUB/Linux-EFI-stub. This entails things like initrd addresses,
> address-cells entries and associated strings.
>
> But move this into a proper centralised #define rather than live-code
> it in the loader.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>

Pushed. Thanks!

Daniel

