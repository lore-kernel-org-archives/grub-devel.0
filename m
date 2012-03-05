Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S4h3N-0006wC-9z
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2012 18:10:53 -0500
Received: from eggs.gnu.org ([208.118.235.92]:41596)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S4h3K-0006uj-1y
	for grub-devel@gnu.org; Mon, 05 Mar 2012 18:10:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S4h3H-0005lY-Qq
	for grub-devel@gnu.org; Mon, 05 Mar 2012 18:10:49 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:59061)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S4h3H-0005lS-Lw
	for grub-devel@gnu.org; Mon, 05 Mar 2012 18:10:47 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 045811EF; Mon,  5 Mar 2012 18:10:45 -0500 (EST)
Date: Mon, 5 Mar 2012 18:10:45 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120305231045.GF14853@caffeine.csclub.uwaterloo.ca>
References: <20120301194758.GE22241@caffeine.csclub.uwaterloo.ca>
	<4F52947C.3010500@gmail.com>
	<20120305200729.GE14853@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120305200729.GE14853@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Mon, 05 Mar 2012 23:10:51 -0000

On Mon, Mar 05, 2012 at 03:07:29PM -0500, Lennart Sorensen wrote:
> No improvement that I can see.
> 
> Is it possible there is endianess bugs in the code?
> 
> 1.x format is ALWAYS little endian, but I am on a big endian machine.
> 0.9 format is host endianess.

Does this give any hints:

root@rceng03new:~/grub2-1.99+20120305/build/grub-ieee1275# ./grub-probe --target=fs --device /dev/md1  
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sda'...
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sda'...
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sda
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sda
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sda
grub-core/disk/diskfilter.c:791: Found array md/0
grub-core/disk/diskfilter.c:988: Inserting hostdisk//dev/sda into md/0 (mdraid1x)
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sda'...
grub-core/kern/disk.c:230: Opening `md/0'...
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk md/0
grub-core/kern/disk.c:326: Closing `md/0'.
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sda
grub-core/disk/diskfilter.c:791: Found array md/1
grub-core/disk/diskfilter.c:988: Inserting hostdisk//dev/sda into md/1 (mdraid1x)
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sda'...
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sda'.
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sda'.
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sdb'...
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sdb'...
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdb
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdb
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdb
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdb
grub-core/disk/diskfilter.c:988: Inserting hostdisk//dev/sdb into md/1 (mdraid1x)
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sdb'.
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sdb'.
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sdd'...
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sdd'...
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdd
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdd
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdd
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdd
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sdd'.
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sdd'.
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sda'...
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sda'...
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sda
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sda
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sda
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sda
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sda'.
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sda'.
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sdb'...
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sdb'...
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdb
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdb
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdb
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdb
grub-core/disk/diskfilter.c:988: Inserting hostdisk//dev/sdb into md/1 (mdraid1x)
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sdb'.
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sdb'.
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sdd'...
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sdd'...
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdd
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdd
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdd
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdd
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sdd'.
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sdd'.
grub-core/kern/disk.c:230: Opening `mduuid/dc00bd3a0e9491bb0b66fa8b9246c2e8'...
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sda'...
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sda
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sda
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sda
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sda
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sda'.
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sdb'...
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdb
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdb
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdb
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdb
grub-core/disk/diskfilter.c:988: Inserting hostdisk//dev/sdb into md/1 (mdraid1x)
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sdb'.
grub-core/kern/disk.c:230: Opening `hostdisk//dev/sdd'...
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdd
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdd
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdd
grub-core/disk/diskfilter.c:127: Scanning for DISKFILTER devices on disk hostdisk//dev/sdd
grub-core/kern/disk.c:326: Closing `hostdisk//dev/sdd'.
grub-core/kern/disk.c:312: Opening `mduuid/dc00bd3a0e9491bb0b66fa8b9246c2e8' failed.
grub-core/kern/disk.c:326: Closing `mduuid/dc00bd3a0e9491bb0b66fa8b9246c2e8'.
./grub-probe: error: disk `mduuid/dc00bd3a0e9491bb0b66fa8b9246c2e8' not found.

not sure why it says:
Inserting hostdisk//dev/sdb into md/1 (mdraid1x)

md/1 uses sda3, sdb3 and sdd3, not sdb raw.

-- 
Len Sorensen

