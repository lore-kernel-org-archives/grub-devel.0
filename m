Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f0TKK-0000ON-J1
	for mharc-grub-devel@gnu.org; Mon, 26 Mar 2018 10:42:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47153)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f0TKI-0000Lw-4H
	for grub-devel@gnu.org; Mon, 26 Mar 2018 10:42:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f0TKE-0000GS-Ph
	for grub-devel@gnu.org; Mon, 26 Mar 2018 10:42:22 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:35708)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f0TKE-0000Et-E6
	for grub-devel@gnu.org; Mon, 26 Mar 2018 10:42:18 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1829322AbeCZOmQ (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 26 Mar 2018 16:42:16 +0200
Date: Mon, 26 Mar 2018 16:42:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: grub@jelmail.com, grub-devel@gnu.org
Cc: TJ <grub-devel@iam.tj>
Subject: Re: [PATCH 1/7] Cryptomount support LUKS detached header
Message-ID: <20180326144216.GC13283@router-fw-old.local.net-space.pl>
References: <20180314094504.6177-1-grub@jelmail.com>
	<20180314130551.GC21143@router-fw-old.local.net-space.pl>
	<593f8408-d54b-ab12-2660-f15d55418acb@jelmail.com>
	<20180322123824.GA7226@router-fw-old.local.net-space.pl>
	<42f5392e-575d-2d06-6476-006107773c71@iam.tj>
	<422cd640-4ddc-9c51-7ced-46a9d16846a3@jelmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <422cd640-4ddc-9c51-7ced-46a9d16846a3@jelmail.com>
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
X-List-Received-Date: Mon, 26 Mar 2018 14:42:23 -0000

On Mon, Mar 26, 2018 at 02:10:48PM +0100, John Lane wrote:
> On 22/03/18 14:22, TJ wrote:
> > On 22/03/18 12:38, Daniel Kiper wrote:
> >> Hi John,
> >>
> >> On Wed, Mar 14, 2018 at 07:00:11PM +0000, John Lane wrote:
> >>> On 14/03/18 13:05, Daniel Kiper wrote:
> >>>> On Wed, Mar 14, 2018 at 09:44:58AM +0000, John Lane wrote:
> >>>>> From: John Lane <john@lane.uk.net>
> >>>>
> >>>> I have just skimmed through the series. First of all, most if not
> >>>> all patches beg for full blown commit messages. Just vague statements
> >>>> in the subject are insufficient for me. And please add patch 0 which
> >>>> introduces the series. git send-email --compose is your friend.
> >>>>
> >>>> Daniel
> >>>>
> >>>
> >>> Sorry Daniel, this isn't something I do that often - submitting patches
> >>
> >> Not a problem.
> >>
> >>> to ML. Do you want me to resubmit them again, or is the below ok for you ?
> >>
> >> Please resubmit whole patch series and do not forget to take into
> >> account comments posted by others.
> >>
> >> Daniel
> >
> > I've spent a couple of days doing a thorough review of this patch series.
> >
> > Firstly I want to say a big thanks to John for bringing this along -
> > it's long been a large missing piece of the LUKS support.
>
> Thanks for that. I will take a look at the below and try and work a
> patch series as you suggest. But it might take a few days to find some
> time to dedicate to it, due to other commitments I have right now.
>
> I'll report back when I have something to show.

Not a problem, we how it works. We are patiently looking forward for the patches.

Daniel

