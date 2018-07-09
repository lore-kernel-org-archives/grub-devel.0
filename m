Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fcVCQ-0004ah-Rn
	for mharc-grub-devel@gnu.org; Mon, 09 Jul 2018 08:23:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52428)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fcVCP-0004Zd-09
	for Grub-devel@gnu.org; Mon, 09 Jul 2018 08:23:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fcVCM-00066E-9t
	for Grub-devel@gnu.org; Mon, 09 Jul 2018 08:23:25 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:48878)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fcVCL-00062G-TS
	for Grub-devel@gnu.org; Mon, 09 Jul 2018 08:23:22 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1849151AbeGIKUZ (ORCPT <rfc822;Grub-devel@gnu.org>);
	Mon, 9 Jul 2018 12:20:25 +0200
Date: Mon, 9 Jul 2018 12:20:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Goffredo Baroncelli <kreijack@inwind.it>
Cc: The development of GNU GRUB <Grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 1/9] btrfs: Add support for reading a filesystem with a
	RAID 5 or RAID 6 profile.
Message-ID: <20180709102015.GB6464@router-fw-old.local.net-space.pl>
References: <20180619173956.7356-1-kreijack@inwind.it>
	<20180619173956.7356-2-kreijack@inwind.it>
	<ddf79047-5095-bb41-ed12-03d8412b507a@inwind.it>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ddf79047-5095-bb41-ed12-03d8412b507a@inwind.it>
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
X-List-Received-Date: Mon, 09 Jul 2018 12:23:25 -0000

On Sun, Jul 08, 2018 at 05:51:37PM +0200, Goffredo Baroncelli wrote:
> A gentle ping.

Sorry for delay. I remember about this patchset but I am swamped with other stuff.
I will take a look at it this week.

Daniel

