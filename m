Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rvb2G-0005Um-7C
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2012 15:56:08 -0500
Received: from eggs.gnu.org ([140.186.70.92]:41949)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvb2D-0005UI-RL
	for grub-devel@gnu.org; Thu, 09 Feb 2012 15:56:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvb2C-0006VG-Is
	for grub-devel@gnu.org; Thu, 09 Feb 2012 15:56:05 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:56600
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvb2C-0006Ux-GP
	for grub-devel@gnu.org; Thu, 09 Feb 2012 15:56:04 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id E7E46823F; Thu,  9 Feb 2012 15:56:03 -0500 (EST)
Date: Thu, 9 Feb 2012 15:56:03 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120209205603.GZ27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<20120209193301.GX27742@caffeine.csclub.uwaterloo.ca>
	<20120209205045.GY27742@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120209205045.GY27742@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Thu, 09 Feb 2012 20:56:06 -0000

On Thu, Feb 09, 2012 at 03:50:45PM -0500, Lennart Sorensen wrote:
> grub-install also still (as reported about 2 years ago) tries to use
> $grub_device rather than $install_device when getting the partition
> table type.
> 
> However, I did now manage to boot after fixing that.
> 
> So there is a chance I can make a patch to fix grub-install soon so it
> actually works on IBM power systems.  Given I have a production machine
> and a new machine around for a few days I can experiment until it
> is right.

Is this supposed to work:

root@rceng03new:~# /usr/sbin/grub-probe --device /dev/md0 --target=abstraction
diskfilter mdraid1x 
root@rceng03new:~# /usr/sbin/grub-probe --device /dev/md1 --target=abstraction
/usr/sbin/grub-probe: error: Couldn't find PV (null). Check your device.map.

md0 is raid1, md1 is raid5, but with a missing device at the moment.

Does grub-probe not work if the raid5 isn't fully healthy?

-- 
Len Sorensen

