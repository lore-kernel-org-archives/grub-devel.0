Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1em1Ob-0005x8-S8
	for mharc-grub-devel@gnu.org; Wed, 14 Feb 2018 13:03:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53132)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1em1OY-0005vn-Ot
	for grub-devel@gnu.org; Wed, 14 Feb 2018 13:03:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1em1OT-0006Ib-PW
	for grub-devel@gnu.org; Wed, 14 Feb 2018 13:03:02 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:60683)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1em1OT-0006GI-Dp
	for grub-devel@gnu.org; Wed, 14 Feb 2018 13:02:57 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1820496AbeBNRyT (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 14 Feb 2018 18:54:19 +0100
Date: Wed, 14 Feb 2018 18:54:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Steve McIntyre <93sam@debian.org>,
	Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] Make grub-install check for errors from efibootmgr
Message-ID: <20180214175419.GA30373@router-fw-old.local.net-space.pl>
References: <20180130174405.GA11729@router-fw-old.local.net-space.pl>
	<20180131214936.19655-1-steve@einval.com>
	<20180206152923.GA15664@router-fw-old.local.net-space.pl>
	<20180214153042.qfrv4wiedz6k2rz5@tack.einval.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180214153042.qfrv4wiedz6k2rz5@tack.einval.com>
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
X-List-Received-Date: Wed, 14 Feb 2018 18:03:05 -0000

On Wed, Feb 14, 2018 at 03:30:48PM +0000, Steve McIntyre wrote:
> Apologies for the delayed response - just found this in the archives
> but for some reason I never got it in my inbox. Weird... :-/
>
> On Tue, Feb 06, 2018 at 04:29:23PM +0100, Daniel Kiper wrote:
> >On Wed, Jan 31, 2018 at 09:49:36PM +0000, Steve McIntyre wrote:
> >> Code is currently ignoring errors from efibootmgr, giving users
> >> clearly bogus output like:
> >>
> >>         Setting up grub-efi-amd64 (2.02~beta3-4) ...
> >>         Installing for x86_64-efi platform.
> >>         Could not delete variable: No space left on device
> >>         Could not prepare Boot variable: No space left on device
> >>         Installation finished. No error reported.
> >>
> >> and then potentially unbootable systems. If efibootmgr fails,
> >> grub-install should know that and report it!
> >>
> >> We've been using this patch in Debian now for some time, with no ill
> >
> >s/this/similar/? If you are OK I will change that during commit.
>
> Yup, perfect. :-)
>
> >If there are no objections I will commit this in a week or so.
>
> Please...

Applied!

> --
> Steve McIntyre, Cambridge, UK.                                steve@einval.com
> We don't need no education.
> We don't need no thought control.

Ha! :-)))

Daniel

