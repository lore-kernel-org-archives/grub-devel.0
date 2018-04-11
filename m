Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f6BAW-0004jZ-GX
	for mharc-grub-devel@gnu.org; Wed, 11 Apr 2018 04:31:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41761)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f6BAS-0004hu-6N
	for grub-devel@gnu.org; Wed, 11 Apr 2018 04:31:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f6BAN-0000Y8-FR
	for grub-devel@gnu.org; Wed, 11 Apr 2018 04:31:48 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:38762)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f6BAN-0000XD-16
	for grub-devel@gnu.org; Wed, 11 Apr 2018 04:31:43 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1835617AbeDKIbi (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 11 Apr 2018 10:31:38 +0200
Date: Wed, 11 Apr 2018 10:31:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Nick Vinson <nvinson234@gmail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: [GRUB PARTUUID PATCH V9 4/5] Update grub script template files
Message-ID: <20180411083138.GB2642@router-fw-old.local.net-space.pl>
References: <cover.1523131110.git.nvinson234@gmail.com>
	<215c48d12d36aec6c8c2c48a4be325fc743d764c.1523131110.git.nvinson234@gmail.com>
	<20180410205228.GB25917@router-fw-old.local.net-space.pl>
	<25902d38-4c37-9c9a-19b0-aeda756c8613@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <25902d38-4c37-9c9a-19b0-aeda756c8613@gmail.com>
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
X-List-Received-Date: Wed, 11 Apr 2018 08:31:49 -0000

On Tue, Apr 10, 2018 at 08:00:04PM -0700, Nick Vinson wrote:
> On 04/10/2018 01:52 PM, Daniel Kiper wrote:
> > On Sat, Apr 07, 2018 at 04:28:13PM -0700, Nicholas Vinson wrote:
> >> Update grub-mkconfig.in and 10_linux.in to support grub-probe's new
> >> partuuid target.  Update grub.texi documentation.  The following table
> >> shows how GRUB_DISABLE_LINUX_UUID, GRUB_DISABLE_LINUX_PARTUUID, and
> >> initramfs detection interact:
> >>
> >> Initramfs  GRUB_DISABLE_LINUX_PARTUUID  GRUB_DISABLE_LINUX_UUID  Linux Root
> >> detected   Set                          Set                      ID Method
> >>
> >> False      False                        False                    part UUID
> >> False      False                        True                     part UUID
> >> False      True                         False                    dev name
> >> False      True                         True                     dev name
> >> True       False                        False                    fs UUID
> >> True       False                        True                     part UUID
> >> True       True                         False                    fs UUID
> >> True       True                         True                     dev name
> >
> > What will happen if GRUB_DISABLE_LINUX_PARTUUID and/or GRUB_DISABLE_LINUX_UUID
> > are not set? I think that you can avoid that by setting defaults. You do that
> > for GRUB_DISABLE_LINUX_PARTUUID in next patch but GRUB_DISABLE_LINUX_UUID
> > does not have any default.
> >
>
> If they're not set, then that's the same as them being set to 'False'.
> I should have worded my table above a bit differently and used Yes/No
> instead of True/False as that is really what it is trying to convey.

IMO it will be more confusing. I think that I would use lowercase
false/true as it is used in the script and below the table I would
add a note that <VARIABLE_UNSET> == false or something like that.

> I.E. If there is no initramfs detected and GRUB_DISABLE_LINUX_PARTUUID
> is not set and GRUB_DISABLE_LINUX_UUID is not set, set the kernel root
> variable to "root=PARTUUID=...".
>
> In the scripts, the only value explicitly checked for is 'true'.
> Anything else (including unset) is considered false.

OK, perfect!

> >> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
> >> ---
> >>  docs/grub.texi          | 10 ++++++++++
> >>  util/grub-mkconfig.in   |  3 +++
> >>  util/grub.d/10_linux.in | 18 +++++++++++++++---
> >
> > Could you update util/grub.d/20_linux_xen.in too?
>
> Let me see what I can do.  I have never worked with xen before, so I do
> not know much about it.

This should be easy. However, if you are not sure please drop me a line.

> >>  3 files changed, 28 insertions(+), 3 deletions(-)
> >>
> >> diff --git a/docs/grub.texi b/docs/grub.texi
> >> index 65b4bbeda..06f0afe45 100644
> >> --- a/docs/grub.texi
> >> +++ b/docs/grub.texi
> >> @@ -1424,6 +1424,16 @@ the Linux kernel, using a @samp{root=UUID=...} kernel parameter.  This is
> >>  usually more reliable, but in some cases it may not be appropriate.  To
> >>  disable the use of UUIDs, set this option to @samp{true}.
> >>
> >> +@item GRUB_DISABLE_LINUX_PARTUUID
> >> +If @command{grub-mkconfig} cannot identify the root filesystem via its
> >> +universally-unique indentifier (UUID), @command{grub-mkconfig} will use the UUID
> >> +of the partition containing the filesystem to identify the root filesystem to
> >> +the Linux kernel via a @samp{root=PARTUUID=...} kernel parameter.  This is not
> >> +as reliable as using the filesystem UUID, but is more reliable than using the
> >> +Linux device names.  When enabled, this option requires the Linux kernel version
> >
> > s/When enabled, /When enabled, GRUB_DISABLE_LINUX_PARTUUID set to false, /
> > or something like that. Otherwise it is unclear.
>
> I'll clean up the wording in the next release.

Thanks a lot!

By the way, should not we merge patches 4 and 5 into one patch?

Daniel

