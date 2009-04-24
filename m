Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LxL8l-0008Ed-28
	for mharc-grub-devel@gnu.org; Fri, 24 Apr 2009 09:08:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LxL8i-0008EL-Mq
	for grub-devel@gnu.org; Fri, 24 Apr 2009 09:08:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LxL8g-0008CC-Va
	for grub-devel@gnu.org; Fri, 24 Apr 2009 09:08:23 -0400
Received: from [199.232.76.173] (port=60824 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LxL8g-0008C2-Qn
	for grub-devel@gnu.org; Fri, 24 Apr 2009 09:08:22 -0400
Received: from ironport-smtp01.maxnet.net.nz ([123.100.71.100]:59664)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1LxL8f-0005pk-OZ
	for grub-devel@gnu.org; Fri, 24 Apr 2009 09:08:22 -0400
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: ApoEAI9W8UnAqAK+/2dsb2JhbADRK4N0BQ
X-IronPort-AV: E=Sophos;i="4.40,241,1238932800"; d="scan'208";a="118951907"
Received: from smtp01.maxnet.net.nz ([123.100.71.110])
	by ironport-smtp01.maxnet.net.nz with ESMTP; 25 Apr 2009 01:08:18 +1200
Received: from [192.168.2.190] (121-73-135-210.cable.telstraclear.net
	[121.73.135.210])
	by smtp01.maxnet.net.nz (Postfix) with ESMTPA id 8666EA3B6F
	for <grub-devel@gnu.org>; Sat, 25 Apr 2009 01:08:18 +1200 (NZST)
From: Daniel Reurich <daniel@centurion.net.nz>
To: grub-devel@gnu.org
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Sat, 25 Apr 2009 01:08:13 +1200
Message-Id: <1240578493.4507.2212.camel@ezra>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Booting from Raid5 whole disk array.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 24 Apr 2009 13:08:25 -0000

Hi,

I have been playing with booting from Raid5 and managed to hack together
a fix for the grub-setup to make grub install correctly on Raid5 disk
sets.  It's not pretty yet but it worked for installing onto a raid5
whole disk set and having it boot.  I will start creating a proper set
of patches to submit soon. 

This boots fine except for the partition table that the kernel sees on
1st disk is for the size of the whole raid volume, and complains about
trying to access beyond the end of the device until the kernels raid
driver starts up and assembles the array.

Another problem with booting of a raid 5 diskset is that if the first
disk is not available then we can't boot.  This is because the only
bootsector and partition table is on the first disk in the set.  (One
can recover it from the parity disk once we've got the degraded array
assembled, but we can't boot unless we can read the bootsector and
assemble the raid array.)

I have proposed the below solution to the linux-raid mailing list as a
solution for booting from software raid levels 4/5/6/10 using grub2.

The first cylinder which needs to be mirrored across all the devices,
would be for the Volume/Master Boot record + Boot Sector Code.
Grub2 bootsector + core.img should fit in here at (or least enough of it
to bring grub up with the appropriate raid drivers required to assemble
the array.)

We could include a dummy partition table with the whole disk in the 1st
partition labeled as something like linux-raid (0xfd) or Non-FS data
(0xda).

The second cylinder has the md superblock and write intent bitmap, and
the raid volume starts at the beginning of the 3rd cylinder, starting
with a normal mbr/partition table for this raid volume.

Let me know what you think of this scheme.

Regards,
-- 
Daniel Reurich

Centurion Computer Technology (2005) Ltd
Ph 021 797 722



