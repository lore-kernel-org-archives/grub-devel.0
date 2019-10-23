Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNEHx-0005gZ-KO
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2019 06:54:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46520)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iNEHs-0005bp-HF
 for grub-devel@gnu.org; Wed, 23 Oct 2019 06:54:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iNEHp-0000Wh-NN
 for grub-devel@gnu.org; Wed, 23 Oct 2019 06:54:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56351)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iNEHn-0000Sm-NJ
 for grub-devel@gnu.org; Wed, 23 Oct 2019 06:54:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33714 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1862109AbfJWKyO (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 23 Oct 2019 12:54:14 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 23 Oct 2019 12:54:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Eric McCorkle <eric@metricspace.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: FreeBSD support
Message-ID: <20191023105412.bjodbraj7bw25z6r@tomti.i.net-space.pl>
References: <9fba1095-3b4e-e1d4-33cd-04655833ea91@metricspace.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9fba1095-3b4e-e1d4-33cd-04655833ea91@metricspace.net>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 23 Oct 2019 10:54:47 -0000

Hi Eric,

On Sat, Oct 12, 2019 at 09:41:50AM -0400, Eric McCorkle wrote:
> Hi all,
>
> I finally got a chance to resume work on FreeBSD support recently.
> Here's where things are:
>
> * I can boot on an EFI platform, however, the efifb driver never turns
> the screen on, so the screen is blank until the X11 DRM driver takes
> over (I know why this is, see below)
>
> * grub_install doesn't properly detect what modules to link into the
> image, so you have to manually tell it to load whatever you need to
> detect the filesystem (ex: zfs, ufs, bsd, etc)
>
>
> Other than that, everything is fine as far as I can tell.
>
> As for the screen issue, it comes down to a change that I'm looking into
> making.  The FreeBSD kernel has the ability to send data into the kernel
> using what amounts to synthetic loadable modules.  It creates ELF images
> containing the data synthetically in memory.
>
> This capacity is used in two ways with an EFI boot: to send EFI terminal
> data to the efifb driver, and to pass keys from the loader to the
> kernel.  The latter is only used for GELI for now, with the older
> environment variable method being supported but deprecated.  The EFI
> terminal data used to be send in via environment variables, but that was
> replaced with the synthetic modules method.
>
> So basically, I need to implement the synthetic modules functionality in
> GRUB, assuming it already doesn't exist.
>
> As for the grub_install problem, I suspect that's just a matter of
> debugging it on FreeBSD.

Thank you for doing the work. I am looking forward for your patches.

Daniel

