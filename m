Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fwo2I-0001WW-Kj
	for mharc-grub-devel@gnu.org; Mon, 03 Sep 2018 08:32:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34846)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fwo2G-0001WN-Pm
	for grub-devel@gnu.org; Mon, 03 Sep 2018 08:32:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fwo2D-00041o-Js
	for grub-devel@gnu.org; Mon, 03 Sep 2018 08:32:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:40343)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fwo2D-000406-5G
	for grub-devel@gnu.org; Mon, 03 Sep 2018 08:32:49 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1864557AbeICMco (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 3 Sep 2018 14:32:44 +0200
Date: Mon, 3 Sep 2018 14:32:44 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Goffredo Baroncelli <kreijack@inwind.it>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 7/9] btrfs: Add support for recovery for a RAID 5 btrfs
	profiles.
Message-ID: <20180903123244.GA25567@router-fw-old.i.net-space.pl>
References: <20180603185348.1780-1-kreijack@inwind.it>
	<20180603185348.1780-8-kreijack@inwind.it>
	<20180614130353.GG6436@router-fw-old.local.net-space.pl>
	<3fe621c5-b200-3d8d-dcaf-1699e3f405e6@inwind.it>
	<a710b1c8-560a-3a08-2ae0-5c0f076b14c1@inwind.it>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a710b1c8-560a-3a08-2ae0-5c0f076b14c1@inwind.it>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Mon, 03 Sep 2018 12:32:53 -0000

On Mon, Jun 18, 2018 at 08:12:22PM +0200, Goffredo Baroncelli wrote:
> On 06/14/2018 09:05 PM, Goffredo Baroncelli wrote:
> >>> +
> >>> +cleanup:
> >> Space before the label please.
> >> I have asked about earlier.
> > The line before the label is already a space; Am I missing something
>
> I think that now I understand: are you requiring a space before the
> label *on the same line* ?

Yep!

> I found this style in some grub code, but this is not used everywhere
> (ntfs.c and nilfs dont have the space, but xfs has it ).

I know but I prefer label with space before it.

Daniel

