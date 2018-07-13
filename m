Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fdwa8-00071a-DD
	for mharc-grub-devel@gnu.org; Fri, 13 Jul 2018 07:49:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50618)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fdwa4-000710-VN
	for grub-devel@gnu.org; Fri, 13 Jul 2018 07:49:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fdwa1-00043Q-TA
	for grub-devel@gnu.org; Fri, 13 Jul 2018 07:49:49 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:56349)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fdwa1-000426-G8
	for grub-devel@gnu.org; Fri, 13 Jul 2018 07:49:45 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1851290AbeGMLtb (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 13 Jul 2018 13:49:31 +0200
Date: Fri, 13 Jul 2018 13:49:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Arindam Nath <arindam.nath@amd.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
	Arindam Nath <anath.amd@gmail.com>
Subject: Re: [PATCH v3] i386/linux: add support for ext_lfb_base
Message-ID: <20180713114931.GA16864@router-fw-old.local.net-space.pl>
References: <20180712115419.GA6526@router-fw-old.local.net-space.pl>
	<20180712133249.21381-1-arindam.nath@amd.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180712133249.21381-1-arindam.nath@amd.com>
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
X-List-Received-Date: Fri, 13 Jul 2018 11:49:50 -0000

On Thu, Jul 12, 2018 at 07:02:49PM +0530, Arindam Nath wrote:
> From: Arindam Nath <anath.amd@gmail.com>
>
> Signed-off-by: Arindam Nath <arindam.nath@amd.com>
> ---
> Cc: Daniel Kiper <dkiper@net-space.pl>
> ---
> v1:
>
> The EFI Graphics Output Protocol can return a 64-bit
> linear frame buffer address in some firmware/BIOS
> implementations. We currently only store the lower
> 32-bits in the lfb_base. This will eventually be
> passed to Linux kernel and the efifb driver will
> incorrectly interpret the framebuffer address as
> 32-bit address.
>
> The Linux kernel has already added support to handle
> 64-bit linear framebuffer address in the efifb driver
> since quite some time now.
>
> This patch adds the support for 64-bit linear frame
> buffer address in GRUB to address the above mentioned
> scenario.
>
> v2: changes suggested by Daniel
>
>   - added #if defined (GRUB_MACHINE_EFI) && defined (__x86_64__)
>   - moved constant definitions to the beginning of header file
>
> v3: changes suggested by Daniel
>
>   - moved patch version info below SOB
>   - added empty lines above and below the modified lines
>   - removed unnecessary #if and #endif from header file

Code looks good but the commit message is a mess. The commit message
should look like this in your editor.


i386/linux: add support for ext_lfb_base

The EFI Graphics Output Protocol can return a 64-bit
linear frame buffer address in some firmware/BIOS
implementations. We currently only store the lower
32-bits in the lfb_base. This will eventually be
passed to Linux kernel and the efifb driver will
incorrectly interpret the framebuffer address as
32-bit address.

The Linux kernel has already added support to handle
64-bit linear framebuffer address in the efifb driver
since quite some time now.

This patch adds the support for 64-bit linear frame
buffer address in GRUB to address the above mentioned
scenario.

Signed-off-by: Arindam Nath <arindam.nath@amd.com>
---
Cc: Daniel Kiper <dkiper@net-space.pl>

v2: changes suggested by Daniel
  - added #if defined (GRUB_MACHINE_EFI) && defined (__x86_64__)
  - moved constant definitions to the beginning of header file

v3: changes suggested by Daniel
  - moved patch version info below SOB
  - added empty lines above and below the modified lines
  - removed unnecessary #if and #endif from header file


I will fix that before committing the patch. I will do
that in a week or so if there are no objections.

Next time please adhere to the commit message layout presented above.

Thank you for doing the work.

Daniel

