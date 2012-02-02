Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rskx4-0005A6-2D
	for mharc-grub-devel@gnu.org; Wed, 01 Feb 2012 19:55:02 -0500
Received: from eggs.gnu.org ([140.186.70.92]:40753)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1Rskx1-00058v-8S
	for grub-devel@gnu.org; Wed, 01 Feb 2012 19:55:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1Rskx0-0002ZS-C9
	for grub-devel@gnu.org; Wed, 01 Feb 2012 19:54:59 -0500
Received: from che.mayfirst.org ([209.234.253.108]:45252)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1Rskx0-0002ZO-7G
	for grub-devel@gnu.org; Wed, 01 Feb 2012 19:54:58 -0500
Received: from [192.168.23.207] (dsl254-070-154.nyc1.dsl.speakeasy.net
	[216.254.70.154])
	by che.mayfirst.org (Postfix) with ESMTPSA id 5E5B4F970
	for <grub-devel@gnu.org>; Wed,  1 Feb 2012 19:54:56 -0500 (EST)
Message-ID: <4F29DEF7.80009@fifthhorseman.net>
Date: Wed, 01 Feb 2012 19:55:19 -0500
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
User-Agent: Mozilla/5.0 (X11; Linux i686; rv:9.0) Gecko/20120125 Icedove/9.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: grub RAID heuristics (how can we avoid "superfluous RAID member (2
	found)")
X-Enigmail-Version: 1.3.4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 209.234.253.108
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Feb 2012 00:55:00 -0000

hi folks--

i was speaking with phcoder today on #grub, about getting messages like
this from grub when a partition that is part of a Linux SW RAID set
(with metadata 0.9x) is close to the end of its containing block device:

  superfluous RAID member (2 found)

Here's phcoder's explanation of the problem:

> 16:08 < phcoder> if you have < 64KiB between end of disk and end of partition 
>                  the metadata is exactly in the same place for either if the 
>                  whole disks are raided or only partitions. And no field which 
>                  allows to distinguish those
 [...]
> 16:09 < phcoder> thing is that mdraid format rounds it down to a 64K aligned 
>                  boundary
> 16:10 < dkg0> 64KiB aligned to the parent disk, or to the partition itself?
> 16:10 < phcoder> to whatever the host of the raid is. For your error to occur 
>                  it has to be both
> 16:10 < dkg0> hm, i suppose if the partition itself starts evenly aligned with 
>               a 64KiB boundary, it'd be the same thing.


It sounds like there might be some circumstances (e.g. a RAID0 set of
sda and sdb, creating md0, and a partition table on top of md0) where it
is legitimately difficult to decide the correct interpretation.

However, i think there might be a reasonable heuristic that can be used
in the case of RAID1 sets that would avoid the ambiguity (and the scary
messages/warnings to the user:

Select the smallest known block device that can completely enclose the
RAID member.  The larger block device(s) should not be considered to be
exporting that RAID.

these heuristics would mean that RAID1 sets with 0.9x metadata on any
sort of disklabel would only have their member components show up once
during a scan, rather than treating them as a duplicate.

phcoder mentioned that the RAID code was undergoing something of an
overhaul.  perhaps these heuristics could play into that update?

I'm not sure how to address it with RAID0 or RAID10, but if we could fix
the RAID1 case, that would be a big win for a lot of users.

Regards,

	--dkg

