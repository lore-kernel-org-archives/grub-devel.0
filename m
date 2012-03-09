Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S66Zg-00034r-P3
	for mharc-grub-devel@gnu.org; Fri, 09 Mar 2012 15:38:04 -0500
Received: from eggs.gnu.org ([208.118.235.92]:58159)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S66Ze-00034l-53
	for grub-devel@gnu.org; Fri, 09 Mar 2012 15:38:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S66Zb-00011S-Pk
	for grub-devel@gnu.org; Fri, 09 Mar 2012 15:38:01 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:34796)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S66Zb-000119-MI
	for grub-devel@gnu.org; Fri, 09 Mar 2012 15:37:59 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id BBBD8116BA; Fri,  9 Mar 2012 15:37:57 -0500 (EST)
Date: Fri, 9 Mar 2012 15:37:57 -0500
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120309203757.GC14853@caffeine.csclub.uwaterloo.ca>
References: <20120308190102.GT14853@caffeine.csclub.uwaterloo.ca>
	<4F590500.3040101@gmail.com>
	<20120308201506.GU14853@caffeine.csclub.uwaterloo.ca>
	<4F594A95.9060103@gmail.com>
	<20120309153907.GX14853@caffeine.csclub.uwaterloo.ca>
	<20120309154342.GY14853@caffeine.csclub.uwaterloo.ca>
	<4F5A2667.1000908@gmail.com>
	<20120309160538.GA14853@caffeine.csclub.uwaterloo.ca>
	<4F5A48CF.50607@gmail.com>
	<20120309183946.GB14853@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120309183946.GB14853@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, Marco d'Itri <md@Linux.IT>,
	The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 09 Mar 2012 20:38:03 -0000

On Fri, Mar 09, 2012 at 01:39:46PM -0500, Lennart Sorensen wrote:
> No.  I did 'dd if=/dev/sda of=/dev/sdd bs=512 count=1' to copy the
> partition table, then I did 'hdparm -z /dev/sdd' to reread the partition
> table.  I then did 'mdadm --add /dev/md1 /dev/sdd3' to add the final
> device to md1 so that it could get raid running fully (I created it with
> 2/3 devices in degraded mode).  For md0 I added a third raid1 device
> just to have all 3 disks able to serve as root even if a disk fails,
> and to ensure I could boot no matter what disk failed.
> 
> For completeness sake I did actually add /dev/sdc which was an external
> USB drive to the raid5 (/dev/md1) first, just to keep the raid safe
> until the final internal drive arived.  I then added /dev/sdd3, which
> became a hot spare, and then marked sdc3 as faulty, which got the raid
> to resync onto the new drive.

Interestingly after poking at reading all the disks and poking mdadm
--examine and --detail, now grub-prob likes md1, but still dislikes md0.

root@rceng03new:/tmp# /usr/sbin/grub-probe --device-map= --target=abstraction --device /dev/md1 
diskfilter mdraid1x raid5rec 
root@rceng03new:/tmp# /usr/sbin/grub-probe --device-map= --target=abstraction --device /dev/md0 
/usr/sbin/grub-probe: error: Couldn't find physical volume `(null)'. Check your device.map.

md1 was failing before with the same grub code.

I don't get it.  I wonder if there is any known issues in 2.6.32 kernel
and/or mdadm - v3.1.4 - 31st August 2010

-- 
Len Sorensen

