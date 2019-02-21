Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwmG5-0005jU-3d
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 06:11:17 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35577)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1gwmG2-0005hV-MO
	for grub-devel@gnu.org; Thu, 21 Feb 2019 06:11:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1gwmG1-0000cu-O9
	for grub-devel@gnu.org; Thu, 21 Feb 2019 06:11:14 -0500
Received: from cheddar.halon.org.uk ([93.93.131.118]:56156)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <93sam@debian.org>) id 1gwmG1-0000bk-Hw
	for grub-devel@gnu.org; Thu, 21 Feb 2019 06:11:13 -0500
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.89)
	(envelope-from <93sam@debian.org>)
	id 1gwmFz-000352-9r; Thu, 21 Feb 2019 11:11:11 +0000
Received: from steve by tack.einval.org with local (Exim 4.89)
	(envelope-from <93sam@debian.org>)
	id 1gwmFP-0006ZM-8W; Thu, 21 Feb 2019 11:10:35 +0000
Date: Thu, 21 Feb 2019 11:10:35 +0000
From: Steve McIntyre <93sam@debian.org>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] arm64/efi: fix grub_efi_get_ram_base()
Message-ID: <20190221111029.ksuhn7rpbsisoq5w@tack.einval.com>
References: <20190221101508.17399-1-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190221101508.17399-1-leif.lindholm@linaro.org>
X-attached: none
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 93.93.131.118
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
X-List-Received-Date: Thu, 21 Feb 2019 11:11:15 -0000

On Thu, Feb 21, 2019 at 10:15:08AM +0000, Leif Lindholm wrote:
>grub_efi_get_ram_base() looks for the lowest available RAM address by
>traversing the memory map, comparing lowest address found so far.
>Due to a brain glitch, that "so far" was initialized to GRUB_UINT_MAX -
>completely preventing boot on systems without RAM below 4GB.
>
>Change the initial value to GRUB_EFI_MAX_USABLE_ADDRESS, as originally
>intended.
>
>Reported-by: Steve McIntyre <93sam@debian.org>
>Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>

Tested-by: Steve McIntyre <93sam@debian.org>

>---
> grub-core/kern/efi/mm.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
>
>diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
>index 42ad7c570..cfe9764b7 100644
>--- a/grub-core/kern/efi/mm.c
>+++ b/grub-core/kern/efi/mm.c
>@@ -653,7 +653,7 @@ grub_efi_get_ram_base(grub_addr_t *base_addr)
>   if (ret < 1)
>     return GRUB_ERR_BUG;
> 
>-  for (desc = memory_map, *base_addr = GRUB_UINT_MAX;
>+  for (desc = memory_map, *base_addr = GRUB_EFI_MAX_USABLE_ADDRESS;
>        (grub_addr_t) desc < ((grub_addr_t) memory_map + memory_map_size);
>        desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
>     if (desc->attribute & GRUB_EFI_MEMORY_WB)
>-- 
>2.11.0
>
>
-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
"I've only once written 'SQL is my bitch' in a comment. But that code 
 is in use on a military site..." -- Simon Booth


