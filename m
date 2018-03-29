Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1Z89-0001e4-7S
	for mharc-grub-devel@gnu.org; Thu, 29 Mar 2018 11:06:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45148)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f1Z85-0001dJ-4E
	for grub-devel@gnu.org; Thu, 29 Mar 2018 11:06:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f1Z80-00034S-CM
	for grub-devel@gnu.org; Thu, 29 Mar 2018 11:06:17 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:42977)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f1Z80-0002y8-1M
	for grub-devel@gnu.org; Thu, 29 Mar 2018 11:06:12 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1834258AbeC2PGK (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 29 Mar 2018 17:06:10 +0200
Date: Thu, 29 Mar 2018 17:06:10 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans de Goede <hdegoede@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Mike Travis <mike.travis@hpe.com>, Daniel Kiper <dkiper@net-space.pl>,
	Tony Ernst <tony.ernst@hpe.com>
Subject: Re: [PATCH 1/1] Fix PCIe LER when GRUB2 accesses non-enabled MMIO
	data from VGA
Message-ID: <20180329150610.GA11495@router-fw-old.local.net-space.pl>
References: <20180328164217.055369533@stormcage.americas.sgi.com>
	<20180328164217.181868854@stormcage.americas.sgi.com>
	<20180329090251.GA8512@router-fw-old.local.net-space.pl>
	<20180329092901.4epfxvesctcwnizp@mazu>
	<20180329093657.GA8913@router-fw-old.local.net-space.pl>
	<980198ab-0245-ac25-31ee-41ffcfbf0f58@hpe.com>
	<66da37fd-f861-1d2c-7de3-bde87fa2ae1d@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <66da37fd-f861-1d2c-7de3-bde87fa2ae1d@redhat.com>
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
X-List-Received-Date: Thu, 29 Mar 2018 15:06:20 -0000

On Thu, Mar 29, 2018 at 05:00:56PM +0200, Hans de Goede wrote:
> Hi,
>
> On 29-03-18 16:27, Mike Travis wrote:
> >
> >
> >On 3/29/2018 2:36 AM, Daniel Kiper wrote:
> >>On Thu, Mar 29, 2018 at 05:29:01PM +0800, Michael Chang wrote:
> >>>On Thu, Mar 29, 2018 at 11:02:51AM +0200, Daniel Kiper wrote:
> >>>>On Wed, Mar 28, 2018 at 11:42:18AM -0500, mike.travis@hpe.com wrote:
> >>>>>A GPU inserted into a PCIe I/O slot disappears during system startup.
> >>>>>The problem centers around GRUB and a specific VGA init function in
> >>>>>efi_uga.c.?? This causes an LER (link error recorvery) because the MMIO
> >>>>>memory has not been enabled before attempting access.
> >>>>>
> >>>>>The fix is to add the same coding used in other VGA drivers,
> >>>>>specifically
> >>>>>to add a check to insure that it is indeed a VGA controller.?? And then
> >>>>>enable the MMIO address space with the specific bits.
> >>>>>
> >>>>>Signed-off-by: Mike Travis <mike.travis@hpe.com>
> >>>>>Reviewed-by: Michael Chang <mchang@suse.com>
> >>>>>Reviewed-by: Daniel Kiper <dkiper@net-space.pl>
> >>>>
> >>>>Well, please do not add somebody RB tag if he/she did not explicitly
> >>>>asked you to do that. And even in that case I was not able to look at
> >>>>this patch in advance. So, my RB should not be here. Additionally, in
> >>>>this situation I would like to ask if Michael approved his RB?
> >>>
> >>>We did have discussion about the patch before it was submitted upstream
> >>>but I
> >>>did not ask for RB as well.
> >>>
> >>>>Anyway, patch LGTM except one nitpick. I will apply the patch, in a
> >>>>week or
> >>>>so, with Michael's RB if I get confirmation that he approved it earlier.
> >>>
> >>>As I did not ask for it, it has to be removed.
> >>
> >>OK, I will commit this patch without your RB.
> >>
> >>Daniel
> >>
> >
> >Sorry, I was not aware of this custom.?? I thought that if someone
> >reviewed the code then that was an indication that it should be noted. I
> >am aware of the more restrictive Acked-by which is normally sent by the
> >"acker" to the submitter.?? I will be more mindful of this in the
> >future.?? (This is my first posting to any of the GNU mail lists).

No problem.

> Reviewed-by actually is stronger then Acked-by at least that is
> what I believe, I've always interpreted these 2 as:
>
> Acked-by: foo:     Foo took a quick glance at the proposed changes and
> thinks this is a sensible change
> Reviewed-by: foo:  Foo did a detailed review of the code and did not find
> any issues

I think that you can take look at Documentation/process/submitting-patches.rst
in Linux kernel source. Most of us more or less adhere to this. Well, I think
that I should put something similar into GRUB2 tree.

Daniel

