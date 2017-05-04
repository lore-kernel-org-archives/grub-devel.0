Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d6OAk-0007v0-BU
	for mharc-grub-devel@gnu.org; Thu, 04 May 2017 17:20:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51080)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kilobyte@angband.pl>) id 1d6NjY-0002Pg-P8
	for grub-devel@gnu.org; Thu, 04 May 2017 16:52:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kilobyte@angband.pl>) id 1d6NjV-0005x5-Kl
	for grub-devel@gnu.org; Thu, 04 May 2017 16:52:20 -0400
Received: from tartarus.angband.pl ([89.206.35.136]:38374)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kilobyte@angband.pl>) id 1d6NjV-0005uL-Db
	for grub-devel@gnu.org; Thu, 04 May 2017 16:52:17 -0400
Received: from kilobyte by tartarus.angband.pl with local (Exim 4.89)
	(envelope-from <kilobyte@angband.pl>)
	id 1d6NjN-000696-8E; Thu, 04 May 2017 22:52:09 +0200
Date: Thu, 4 May 2017 22:52:09 +0200
From: Adam Borowski <kilobyte@angband.pl>
To: grub-devel@gnu.org
Cc: linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH] F2FS support
Message-ID: <20170504205208.6vpuvtnb47afcnbb@angband.pl>
References: <20170504181240.7923-1-jaegeuk@kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170504181240.7923-1-jaegeuk@kernel.org>
X-Junkbait: aaron@angband.pl, zzyx@angband.pl
User-Agent: NeoMutt/20170113 (1.7.2)
X-SA-Exim-Connect-IP: <locally generated>
X-SA-Exim-Mail-From: kilobyte@angband.pl
X-SA-Exim-Scanned: No (on tartarus.angband.pl); SAEximRunCond expanded to false
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 89.206.35.136
X-Mailman-Approved-At: Thu, 04 May 2017 17:20:25 -0400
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
X-List-Received-Date: Thu, 04 May 2017 20:52:21 -0000

On Thu, May 04, 2017 at 11:12:40AM -0700, Jaegeuk Kim wrote:
> "F2FS (Flash-Friendly File System) is flash-friendly file system which was merged
> into Linux kernel v3.8 in 2013.
> 
> The motive for F2FS was to build a file system that from the start, takes into
> account the characteristics of NAND flash memory-based storage devices (such as
> solid-state disks, eMMC, and SD cards).

Some reason "why?" would be nice.

Here's a rough comparison, class 4 SD card on a Pine64, median of 5:
* "git reset --hard" in a big empty tree:
  btrfs 3m45s, f2fs 4m, ext4 12m, xfs 16-18m (huge variance)
* "./configure && make -j4 && make test" (highly CPU-bound)
  f2fs 95s, btrfs 97s, xfs 120s, ext4 122s
* linear write of a single big file
  no meaningful differences

Ie, there's a drastic gain for using f2fs or btrfs.  But btrfs is... well,
btrfs.  It has both significant data safety features and "WTF" level caveats
that can result in abysmal performance, unexpected lack of space or even
data loss when handled by a naive user in ways that are perfectly safe for
most other filesystems.  Thus, it'd be irresponsible to unleash btrfs onto
an unprepared user.  Which leaves f2fs which works well with "install and
forget".

And there's a bunch of new machines that boot from SD/eMMC even on x86.


Meow!
-- 
Don't be racist.  White, amber or black, all beers should be judged based
solely on their merits.  Heck, even if occasionally a cider applies for a
beer's job, why not?
On the other hand, corpo lager is not a race.

