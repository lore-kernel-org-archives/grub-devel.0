Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f0Tmu-0007Pq-Az
	for mharc-grub-devel@gnu.org; Mon, 26 Mar 2018 11:11:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55774)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f0Tmn-0007Jh-Dp
	for grub-devel@gnu.org; Mon, 26 Mar 2018 11:11:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f0Tmk-0004Bm-9q
	for grub-devel@gnu.org; Mon, 26 Mar 2018 11:11:49 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:35759)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f0Tmj-00047h-Tl
	for grub-devel@gnu.org; Mon, 26 Mar 2018 11:11:46 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1829229AbeCZPLn (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 26 Mar 2018 17:11:43 +0200
Date: Mon, 26 Mar 2018 17:11:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: mike.travis@hpe.com
Cc: Tony Ernst <tony.ernst@hpe.com>, Michael Chang <mchang@suse.com>,
	grub-devel@gnu.org
Subject: Re: [PATCH 1/1] Fix PCIe LER when GRUB2 accesses non-enabled MMIO
	data from VGA
Message-ID: <20180326151143.GF13283@router-fw-old.local.net-space.pl>
References: <20180323191132.701444498@stormcage.americas.sgi.com>
	<20180323191145.581426496@stormcage.americas.sgi.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180323191145.581426496@stormcage.americas.sgi.com>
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
X-List-Received-Date: Mon, 26 Mar 2018 15:11:55 -0000

On Fri, Mar 23, 2018 at 02:11:33PM -0500, Mike Travis wrote:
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
> ---
>  grub-2.02/grub-core/video/efi_uga.c |   15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
>
> Index: grub-2.02/grub-core/video/efi_uga.c
> ===================================================================
> --- grub-2.02/grub-core/video/efi_uga.c.orig
> +++ grub-2.02/grub-core/video/efi_uga.c
> @@ -95,9 +95,19 @@ find_card (grub_pci_device_t dev, grub_p
>  {
>    struct find_framebuf_ctx *ctx = data;
>    grub_pci_address_t addr;
> +  grub_uint32_t class;

s/class/subclass/

>    addr = grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
> -  if (grub_pci_read (addr) >> 24 == 0x3)
> +  class = grub_pci_read (addr);

subclass = (grub_pci_read (addr) >> 16) & 0xffff;

> +  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_SUBCLASS_VGA)

if (subclass != GRUB_PCI_CLASS_SUBCLASS_VGA)

> +    return 0;
> +
> +  /* Enable MEM address spaces */
> +  {
> +    grub_pci_address_t rcaddr = grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
> +    grub_pci_write_word (rcaddr, grub_pci_read_word (rcaddr) | GRUB_PCI_COMMAND_MEM_ENABLED);
> +  }

Please drop these curly brackets.

Daniel

