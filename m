Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gZwht-0008Pd-9G
	for mharc-grub-devel@gnu.org; Thu, 20 Dec 2018 06:41:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46655)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gZwhr-0008PT-Ou
	for grub-devel@gnu.org; Thu, 20 Dec 2018 06:41:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gZwhn-0002rV-DS
	for grub-devel@gnu.org; Thu, 20 Dec 2018 06:41:35 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:50161)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gZwhm-0002om-TC
	for grub-devel@gnu.org; Thu, 20 Dec 2018 06:41:31 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36170 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1887981AbeLTLg6 (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 20 Dec 2018 12:36:58 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 20 Dec 2018 12:36:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Liming Sun <lsun@mellanox.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: Question about how to submit a grub2 patch
Message-ID: <20181220113656.gcfcxgojljpsg6pk@tomti.i.net-space.pl>
References: <DB6PR05MB322327F0EF4B0C1CAF447D25A1BE0@DB6PR05MB3223.eurprd05.prod.outlook.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DB6PR05MB322327F0EF4B0C1CAF447D25A1BE0@DB6PR05MB3223.eurprd05.prod.outlook.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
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
X-List-Received-Date: Thu, 20 Dec 2018 11:41:36 -0000

Hi Liming,

On Wed, Dec 19, 2018 at 04:20:06PM +0000, Liming Sun wrote:
> Hi,
>
> When using grub2 from some Linux distribution, we found that it
> doesn't seem to support EFI_VLAN_PATH (device path passed from EFI
> with VLAN information).  I have a small patch, part of which like
> below. There seems to be multiple versions and git repos on the
> internet. What's the right way to submit it for code review?

Please use the master branch from git://git.savannah.gnu.org/grub.git
And "git format-patch" and "git send-email" are your friends.

Daniel

PS Please be patient. Holiday season is coming and at least I will not
   be looking at the list until the second week of January.

