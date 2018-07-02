Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fZy9C-0002Y1-0k
	for mharc-grub-devel@gnu.org; Mon, 02 Jul 2018 08:41:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60436)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fZy9A-0002Wt-1V
	for grub-devel@gnu.org; Mon, 02 Jul 2018 08:41:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fZy96-0002vP-24
	for grub-devel@gnu.org; Mon, 02 Jul 2018 08:41:36 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:38158)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fZy95-0002uv-ML
	for grub-devel@gnu.org; Mon, 02 Jul 2018 08:41:31 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1848192AbeGBMlV (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 2 Jul 2018 14:41:21 +0200
Date: Mon, 2 Jul 2018 14:41:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: "phcoder@gmail.com" <phcoder@gmail.com>,
	"Nath, Arindam" <Arindam.Nath@amd.com>
Subject: Re: [PATCH] i386/linux: add support for ext_lfb_base
Message-ID: <20180702124121.GB1111@router-fw-old.local.net-space.pl>
References: <20180627145541.3652-1-arindam.nath@amd.com>
	<MWHPR12MB151856BE5AE4D70ACAD82A639C4E0@MWHPR12MB1518.namprd12.prod.outlook.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <MWHPR12MB151856BE5AE4D70ACAD82A639C4E0@MWHPR12MB1518.namprd12.prod.outlook.com>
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
X-List-Received-Date: Mon, 02 Jul 2018 12:41:37 -0000

On Fri, Jun 29, 2018 at 12:18:29PM +0000, Nath, Arindam wrote:
> > -----Original Message-----
> > From: Arindam Nath <anath.amd@gmail.com> On Behalf Of Arindam Nath
> > Sent: Wednesday, June 27, 2018 8:26 PM
> > To: grub-devel@gnu.org
> > Cc: Nath, Arindam <Arindam.Nath@amd.com>
> > Subject: [PATCH] i386/linux: add support for ext_lfb_base
> >
> > The EFI Graphics Output Protocol can return a 64-bit
> > linear frame buffer address in some firmware/BIOS
> > implementations. We currently only store the lower
> > 32-bits in the lfb_base. This will eventually be
> > passed to Linux kernel and the efifb driver will
> > incorrectly interpret the framebuffer address as
> > 32-bit address.
> >
> > The Linux kernel has already added support to handle
> > 64-bit linear framebuffer address in the efifb driver
> > since quite some time now.
> >
> > This patch adds the support for 64-bit linear frame
> > buffer address in GRUB to address the above mentioned
> > scenario.
> >
> > Signed-off-by: Arindam Nath <arindam.nath@amd.com>
> > ---
> >  grub-core/loader/i386/linux.c | 2 ++
> >  include/grub/i386/linux.h     | 5 ++++-
> >  2 files changed, 6 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
> > index 083f9417c..1644e8132 100644
> > --- a/grub-core/loader/i386/linux.c
> > +++ b/grub-core/loader/i386/linux.c
> > @@ -306,6 +306,8 @@ grub_linux_setup_video (struct linux_kernel_params
> > *params)
> >    params->lfb_line_len = mode_info.pitch;
> >
> >    params->lfb_base = (grub_size_t) framebuffer;
> > +  params->ext_lfb_base = (grub_size_t) (((grub_uint64_t)(grub_size_t)
> > framebuffer) >> 32);
> > +  params->capabilities |= VIDEO_CAPABILITY_64BIT_BASE;
> >    params->lfb_size = ALIGN_UP (params->lfb_line_len * params->lfb_height,
> > 65536);
> >
> >    params->red_mask_size = mode_info.red_mask_size;
> > diff --git a/include/grub/i386/linux.h b/include/grub/i386/linux.h
> > index da0ca3b83..e3f91e7c0 100644
> > --- a/include/grub/i386/linux.h
> > +++ b/include/grub/i386/linux.h
> > @@ -188,8 +188,11 @@ struct linux_kernel_params
> >    grub_uint16_t lfb_pages;		/* 32 */
> >    grub_uint16_t vesa_attrib;		/* 34 */
> >    grub_uint32_t capabilities;		/* 36 */
> > +#define VIDEO_CAPABILITY_SKIP_QUIRKS	(1 << 0)
> > +#define VIDEO_CAPABILITY_64BIT_BASE	(1 << 1)	/* Frame buffer base
> > is 64-bit */
> > +  grub_uint32_t ext_lfb_base;		/* 3a */
> >
> > -  grub_uint8_t padding3[0x40 - 0x3a];
> > +  grub_uint8_t padding3[0x40 - 0x3e];
> >
> >    grub_uint16_t apm_version;		/* 40 */
> >    grub_uint16_t apm_code_segment;	/* 42 */
> > --
> > 2.17.1
>
> Could you help review the changes?

I have just come back from the vacation. So, I will take a look
at this probably this week after clearing my backlog.

By the way, please remember that the reviewers are also busy with
other stuff and they may not be able to review the patches on day
to day basis. So, please give them a week or two to do that. If this
does not happen in that timeframe then just bump the thread but
not earlier please.

Daniel

