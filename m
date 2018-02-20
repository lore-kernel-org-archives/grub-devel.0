Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eoBr5-00013g-J4
	for mharc-grub-devel@gnu.org; Tue, 20 Feb 2018 12:37:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45669)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eoBr3-000124-Cc
	for grub-devel@gnu.org; Tue, 20 Feb 2018 12:37:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eoBr0-0006ok-2y
	for grub-devel@gnu.org; Tue, 20 Feb 2018 12:37:25 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:42288)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1eoBqz-0006nQ-Nt
	for grub-devel@gnu.org; Tue, 20 Feb 2018 12:37:22 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1828151AbeBTRaT (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 20 Feb 2018 18:30:19 +0100
Date: Tue, 20 Feb 2018 18:30:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: nvinson234@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [GRUB PARTUUID PATCH V5 1/3] Update grub_gpt_partentry;
	centralize guid prints
Message-ID: <20180220173019.GF29532@router-fw-old.local.net-space.pl>
References: <20180204194737.22662-1-nvinson234@gmail.com>
	<20180204194737.22662-2-nvinson234@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180204194737.22662-2-nvinson234@gmail.com>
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
X-List-Received-Date: Tue, 20 Feb 2018 17:37:26 -0000

On Sun, Feb 04, 2018 at 11:47:35AM -0800, Nicholas Vinson wrote:
> To help clean the code and simplify the code in util/grub-probe.c, this
> patch renames grub_gpt_part_type to grub_gpt_part_guid and updates
> grub_gpt_partentry to use this type for both the partition type GUID
> string and the partition GUID string entries.
>
> This patch also moves the GUID printing logic in util/grub-probe.c to a
> separate function.  This change allows the partuuid logic in the next
> commit to use the same printing logic without having to completely
> duplicate it.

One logical change per patch please...
And please add your SOB next time.

Daniel

