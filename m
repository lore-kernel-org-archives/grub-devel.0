Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dvStg-0000JA-QG
	for mharc-grub-devel@gnu.org; Fri, 22 Sep 2017 14:41:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32870)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dvSte-0000Ht-Do
	for grub-devel@gnu.org; Fri, 22 Sep 2017 14:41:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dvStZ-0004ej-PL
	for grub-devel@gnu.org; Fri, 22 Sep 2017 14:41:54 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:43371)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1dvStZ-0004c7-Km
	for grub-devel@gnu.org; Fri, 22 Sep 2017 14:41:49 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 0A569C1577; Fri, 22 Sep 2017 14:41:46 -0400 (EDT)
Date: Fri, 22 Sep 2017 14:41:46 -0400
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Frank Scheiner <frank.scheiner@web.de>,
	Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
	Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
Message-ID: <20170922184146.ytyjcqohy43p7w3f@csclub.uwaterloo.ca>
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
	<20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
	<75c02437-dba0-8a99-e1dd-d2409fea9caa@physik.fu-berlin.de>
	<20170921170224.2zzguz5o2ktcz4u5@csclub.uwaterloo.ca>
	<462ce670-a0df-279d-5db1-eee75feca2da@physik.fu-berlin.de>
	<20170921211448.e4m7txg4ye2c4g5t@csclub.uwaterloo.ca>
	<a0ea63ba-fd01-ae27-e610-898e57324d07@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a0ea63ba-fd01-ae27-e610-898e57324d07@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Fri, 22 Sep 2017 18:41:56 -0000

On Fri, Sep 22, 2017 at 11:49:38AM +0200, John Paul Adrian Glaubitz wrote:
> I was just wondering whether it makes sense for GRUB to use MS-DOS partition
> on a Mac, thinking it may be better than Mac partition tables, I was
> basically just thinking aloud. If it's not necessary for GRUB to work
> properly, then we can stick with the current partition scheme, of course.

Well it doesn't sound better, and would certainly be unfriendly do dual
booting with MacOS.

> FWIW, I made this change [1] to partman-partitioning now which will result
> to debian-installer using the same disk labels on ppc64 for the various
> sub-architectures as on powerpc. There are, of course, no 64-Bit OldWorld
> Macs, Cell CPUs and so on, but I guess my change is more elegant than duplicating
> the case statement for ppc64 and removing all the unsupported subarchitectures.

I would have thought the firmware on the mac would insist on an apple
partition table to boot.

-- 
Len Sorensen

