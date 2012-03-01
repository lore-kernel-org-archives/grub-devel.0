Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S3Bz3-0003Yh-Mx
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2012 14:48:13 -0500
Received: from eggs.gnu.org ([208.118.235.92]:59788)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3Bz1-0003X8-03
	for grub-devel@gnu.org; Thu, 01 Mar 2012 14:48:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3Byq-0006xL-8A
	for grub-devel@gnu.org; Thu, 01 Mar 2012 14:48:10 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:42372)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3Byq-0006xE-49
	for grub-devel@gnu.org; Thu, 01 Mar 2012 14:48:00 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 7FFA81941; Thu,  1 Mar 2012 14:47:58 -0500 (EST)
Date: Thu, 1 Mar 2012 14:47:58 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: grub-probe seems to be having problems
Message-ID: <20120301194758.GE22241@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Thu, 01 Mar 2012 19:48:12 -0000

root@rceng03new:~# /usr/sbin/grub-probe --device /dev/md1 --target=partmap
/usr/sbin/grub-probe: error: disk `mduuid/dc00bd3a0e9491bb0b66fa8b9246c2e8' not found.

That seems wrong.

So does:

root@rceng03new:~# /usr/sbin/grub-probe --device /dev/md0 --target=partmap
/usr/sbin/grub-probe: error: Couldn't find physical volume `(null)'. Check your device.map.

root@rceng03new:~# cat /proc/mdstat 
Personalities : [raid1] [raid6] [raid5] [raid4] 
md1 : active raid5 sdd3[4] sdc3[3](F) sda3[0] sdb3[1]
      284773376 blocks super 1.2 level 5, 512k chunk, algorithm 2 [3/3] [UUU]
      
md0 : active raid1 sdd2[2] sda2[0] sdb2[1]
      976884 blocks super 1.2 [3/3] [UUU]
      
unused devices: <none>

grub-install never seems to generate a device.map file anymore either,
although --recheck happily deletes it for me.

What is supposed to generate the /boot/grub/device.map these days?

-- 
Len Sorensen

