Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oc3Eo-0000YH-08
	for mharc-grub-devel@gnu.org; Thu, 22 Jul 2010 17:23:30 -0400
Received: from [140.186.70.92] (port=59460 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oc3El-0000WR-LQ
	for grub-devel@gnu.org; Thu, 22 Jul 2010 17:23:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Oc3Ek-0005oZ-GF
	for grub-devel@gnu.org; Thu, 22 Jul 2010 17:23:27 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:56415)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Oc3Ek-0005oT-E4
	for grub-devel@gnu.org; Thu, 22 Jul 2010 17:23:26 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 16CD8C2B7
	for <grub-devel@gnu.org>; Thu, 22 Jul 2010 17:23:26 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 089DBC4AC; Thu, 22 Jul 2010 17:23:26 -0400 (EDT)
Date: Thu, 22 Jul 2010 17:23:26 -0400
To: grub-devel@gnu.org
Message-ID: <20100722212326.GJ2632@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: grub2 on power6 box.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 22 Jul 2010 21:23:28 -0000

I am trying to use grub2 to boot an IBM p520 power6 box.  I know yaboot
can do the job, but it doesn't deal with software raid, ext4, LVM or
anything else useful.

I have managed to get as far as booting to a grub prompt from disk.
Unfortunately it doesn't appear to be seeing any disks at that point.

The way I got it this far was to create an 8MB (smallest cfdisk would
make) PReP boot partition, and then run grub-mkimage -n -o /tmp/grub -O
powerpc-ieee1275 *.mod in the ieee1275 grub directory.  I then dd'd
/tmp/grub to /dev/sda1 (the PReP boot partition).

At boot, the firmware loads the partition and runs it and after a few
seconds I get a grub prompt.

I know I don't need all the modules, but starting with all of them
seemed simpler.

So is this supposed to work, or is there still some ofpath handling
or other things that have to be fixed before grub2 can detect disks on
this machine?  If so, I will try to do it, but some hints would be handy.
It certainly looks very close to working.

Thanks.

-- 
Len Sorensen

