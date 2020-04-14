Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jORsI-0003xd-Cn
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2020 16:09:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45033)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jORsE-0003my-Se
 for grub-devel@gnu.org; Tue, 14 Apr 2020 16:09:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jORsD-0007FC-NB
 for grub-devel@gnu.org; Tue, 14 Apr 2020 16:09:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39779)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jORsD-0007ER-CR
 for grub-devel@gnu.org; Tue, 14 Apr 2020 16:09:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55714 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1949563AbgDNUJb (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 14 Apr 2020 22:09:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 14 Apr 2020 22:09:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Zide Chen <zide.chen@intel.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH V4] multiboot2: Implement quirk-modules-after-kernel
Message-ID: <20200414200928.mh3vqbkisqftxk2v@tomti.i.net-space.pl>
References: <20200407210859.215-1-zide.chen@intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200407210859.215-1-zide.chen@intel.com>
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
X-List-Received-Date: Tue, 14 Apr 2020 20:09:36 -0000

Hi Zide,

On Tue, Apr 07, 2020 at 02:08:59PM -0700, Zide Chen wrote:
> In contrast to Mulitboot, in Mulitboot2, there is currently no way to
> control where to load the modules to. This could be a problem, e.g., the
> OS loaded by Multiboot2 needs to reserve low address for some particular
> purposes and not for loading modules.
>
> This patch implements the quirk quirk-modules-after-kernel to load modules
> to address after the kernel for Multiboot2 by reusing the implementation
> for Multiboot:
>
> - remove "ifndef GRUB_USE_MULTIBOOT2" that is handling this quirk.
> - define separate variables for both Multiboot and Multiboot2, e.g.,
>   grub_multiboot_quirks, highest_load, etc.
> - in grub_multiboot2_load(): calculate the highest load address of raw
>   image and assign it to grub_multiboot2_highest_load.
> - the existing code in multiboot_elfxx.c is able to calculate the
>   highest_load for Mutiboot2 already.
>
> Currently, lowest address for Multiboot2 modules allocation was 0x0.
> With this patch, the lowest module load address is set to 1MB even if this
> quirk is not enabled.
>
> Tested on KBL NUC loading ACRN Hypervisor.

OK, I understand the need but I do not like the solution. I would prefer
if you extend Multiboot2 protocol specification [1] with an additional
tag. I think that it should allow a user to specify above/below the
kernel (just a 32-bit bitfield) and specific address in the memory
(64-bit). Specific address should have a preference. So, the new tag
should have at least two members. If you decide to go that way I would
like to see updates to the Multiboot2 specification first. If we are OK
with the proposed changes then you can go and write the code for GRUB.
Is it OK for you?

Last but not least, this change is not GRUB 2.06 release material.
However, I am happy to get it after the release.

If you have any questions just drop me a line.

Daniel

