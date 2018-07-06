Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbVDU-00062c-AU
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 14:12:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33790)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fbVDR-00061C-Jn
	for grub-devel@gnu.org; Fri, 06 Jul 2018 14:12:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fbVDO-0008RS-EO
	for grub-devel@gnu.org; Fri, 06 Jul 2018 14:12:21 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:45260)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fbVDO-0008Ql-1l
	for grub-devel@gnu.org; Fri, 06 Jul 2018 14:12:18 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1849004AbeGFSMK (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 6 Jul 2018 20:12:10 +0200
Date: Fri, 6 Jul 2018 20:12:10 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Arindam Nath <arindam.nath@amd.com>
Subject: Re: [PATCH] i386/linux: add support for ext_lfb_base
Message-ID: <20180706181210.GD14342@router-fw-old.local.net-space.pl>
References: <20180627145541.3652-1-arindam.nath@amd.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180627145541.3652-1-arindam.nath@amd.com>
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
X-List-Received-Date: Fri, 06 Jul 2018 18:12:22 -0000

On Wed, Jun 27, 2018 at 08:25:41PM +0530, Arindam Nath wrote:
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
> Signed-off-by: Arindam Nath <arindam.nath@amd.com>
> ---
>  grub-core/loader/i386/linux.c | 2 ++
>  include/grub/i386/linux.h     | 5 ++++-
>  2 files changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
> index 083f9417c..1644e8132 100644
> --- a/grub-core/loader/i386/linux.c
> +++ b/grub-core/loader/i386/linux.c
> @@ -306,6 +306,8 @@ grub_linux_setup_video (struct linux_kernel_params *params)
>    params->lfb_line_len = mode_info.pitch;
>
>    params->lfb_base = (grub_size_t) framebuffer;

I think that you should add this:

#if defined (GRUB_MACHINE_EFI) && defined (__x86_64__)

> +  params->ext_lfb_base = (grub_size_t) (((grub_uint64_t)(grub_size_t) framebuffer) >> 32);
> +  params->capabilities |= VIDEO_CAPABILITY_64BIT_BASE;

#endif

.. or at least #ifdef __x86_64__...

>    params->lfb_size = ALIGN_UP (params->lfb_line_len * params->lfb_height, 65536);
>
>    params->red_mask_size = mode_info.red_mask_size;
> diff --git a/include/grub/i386/linux.h b/include/grub/i386/linux.h
> index da0ca3b83..e3f91e7c0 100644
> --- a/include/grub/i386/linux.h
> +++ b/include/grub/i386/linux.h
> @@ -188,8 +188,11 @@ struct linux_kernel_params
>    grub_uint16_t lfb_pages;		/* 32 */
>    grub_uint16_t vesa_attrib;		/* 34 */
>    grub_uint32_t capabilities;		/* 36 */
> +#define VIDEO_CAPABILITY_SKIP_QUIRKS	(1 << 0)
> +#define VIDEO_CAPABILITY_64BIT_BASE	(1 << 1)	/* Frame buffer base is 64-bit */

My I ask you to put this constants definitions at the
beginning of the file together with other constants?

Daniel

