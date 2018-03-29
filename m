Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1TzV-0000A6-D0
	for mharc-grub-devel@gnu.org; Thu, 29 Mar 2018 05:37:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39329)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f1TzT-00007B-Oa
	for grub-devel@gnu.org; Thu, 29 Mar 2018 05:37:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f1TzP-0007xn-Sw
	for grub-devel@gnu.org; Thu, 29 Mar 2018 05:37:03 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:42052)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f1TzP-0007xB-HP
	for grub-devel@gnu.org; Thu, 29 Mar 2018 05:36:59 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1834197AbeC2Jg5 (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 29 Mar 2018 11:36:57 +0200
Date: Thu, 29 Mar 2018 11:36:57 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	mike.travis@hpe.com, Tony Ernst <tony.ernst@hpe.com>,
	Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 1/1] Fix PCIe LER when GRUB2 accesses non-enabled MMIO
	data from VGA
Message-ID: <20180329093657.GA8913@router-fw-old.local.net-space.pl>
References: <20180328164217.055369533@stormcage.americas.sgi.com>
	<20180328164217.181868854@stormcage.americas.sgi.com>
	<20180329090251.GA8512@router-fw-old.local.net-space.pl>
	<20180329092901.4epfxvesctcwnizp@mazu>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180329092901.4epfxvesctcwnizp@mazu>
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
X-List-Received-Date: Thu, 29 Mar 2018 09:37:05 -0000

On Thu, Mar 29, 2018 at 05:29:01PM +0800, Michael Chang wrote:
> On Thu, Mar 29, 2018 at 11:02:51AM +0200, Daniel Kiper wrote:
> > On Wed, Mar 28, 2018 at 11:42:18AM -0500, mike.travis@hpe.com wrote:
> > > A GPU inserted into a PCIe I/O slot disappears during system startup.
> > > The problem centers around GRUB and a specific VGA init function in
> > > efi_uga.c.  This causes an LER (link error recorvery) because the MMIO
> > > memory has not been enabled before attempting access.
> > >
> > > The fix is to add the same coding used in other VGA drivers, specifically
> > > to add a check to insure that it is indeed a VGA controller.  And then
> > > enable the MMIO address space with the specific bits.
> > >
> > > Signed-off-by: Mike Travis <mike.travis@hpe.com>
> > > Reviewed-by: Michael Chang <mchang@suse.com>
> > > Reviewed-by: Daniel Kiper <dkiper@net-space.pl>
> >
> > Well, please do not add somebody RB tag if he/she did not explicitly
> > asked you to do that. And even in that case I was not able to look at
> > this patch in advance. So, my RB should not be here. Additionally, in
> > this situation I would like to ask if Michael approved his RB?
>
> We did have discussion about the patch before it was submitted upstream but I
> did not ask for RB as well.
>
> > Anyway, patch LGTM except one nitpick. I will apply the patch, in a week or
> > so, with Michael's RB if I get confirmation that he approved it earlier.
>
> As I did not ask for it, it has to be removed.

OK, I will commit this patch without your RB.

Daniel

