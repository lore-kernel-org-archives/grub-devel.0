Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1TSa-0006di-JT
	for mharc-grub-devel@gnu.org; Thu, 29 Mar 2018 05:03:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60110)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f1TSV-0006bh-17
	for grub-devel@gnu.org; Thu, 29 Mar 2018 05:03:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f1TSQ-0003Ah-RS
	for grub-devel@gnu.org; Thu, 29 Mar 2018 05:02:58 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:41990)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f1TSQ-000394-Fw
	for grub-devel@gnu.org; Thu, 29 Mar 2018 05:02:54 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1834181AbeC2JCv (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 29 Mar 2018 11:02:51 +0200
Date: Thu, 29 Mar 2018 11:02:51 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: mike.travis@hpe.com
Cc: grub-devel <grub-devel@gnu.org>, Daniel Kiper <dkiper@net-space.pl>,
	Michael Chang <mchang@suse.com>, Tony Ernst <tony.ernst@hpe.com>
Subject: Re: [PATCH 1/1] Fix PCIe LER when GRUB2 accesses non-enabled MMIO
	data from VGA
Message-ID: <20180329090251.GA8512@router-fw-old.local.net-space.pl>
References: <20180328164217.055369533@stormcage.americas.sgi.com>
	<20180328164217.181868854@stormcage.americas.sgi.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180328164217.181868854@stormcage.americas.sgi.com>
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
X-List-Received-Date: Thu, 29 Mar 2018 09:03:03 -0000

On Wed, Mar 28, 2018 at 11:42:18AM -0500, mike.travis@hpe.com wrote:
> A GPU inserted into a PCIe I/O slot disappears during system startup.
> The problem centers around GRUB and a specific VGA init function in
> efi_uga.c.  This causes an LER (link error recorvery) because the MMIO
> memory has not been enabled before attempting access.
>
> The fix is to add the same coding used in other VGA drivers, specifically
> to add a check to insure that it is indeed a VGA controller.  And then
> enable the MMIO address space with the specific bits.
>
> Signed-off-by: Mike Travis <mike.travis@hpe.com>
> Reviewed-by: Michael Chang <mchang@suse.com>
> Reviewed-by: Daniel Kiper <dkiper@net-space.pl>

Well, please do not add somebody RB tag if he/she did not explicitly
asked you to do that. And even in that case I was not able to look at
this patch in advance. So, my RB should not be here. Additionally, in
this situation I would like to ask if Michael approved his RB?

Anyway, patch LGTM except one nitpick. I will apply the patch, in a week or
so, with Michael's RB if I get confirmation that he approved it earlier.

> ---
> v1:change class to subclass, remove parens around "enable mem" code
> ---
>  grub-2.02/grub-core/video/efi_uga.c |   15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
>
> Index: grub-2.02/grub-core/video/efi_uga.c
> ===================================================================
> --- grub-2.02.orig/grub-core/video/efi_uga.c
> +++ grub-2.02/grub-core/video/efi_uga.c
> @@ -95,9 +95,18 @@ find_card (grub_pci_device_t dev, grub_p
>  {
>    struct find_framebuf_ctx *ctx = data;
>    grub_pci_address_t addr;
> +  grub_pci_address_t rcaddr;

This line should be together with the addr. I will fix it before
committing the patch.

Thank you for doing the work.

Daniel

