Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S61uf-0004JV-9i
	for mharc-grub-devel@gnu.org; Fri, 09 Mar 2012 10:39:25 -0500
Received: from eggs.gnu.org ([208.118.235.92]:52916)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S61uX-0004JD-FZ
	for grub-devel@gnu.org; Fri, 09 Mar 2012 10:39:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S61uQ-0005wX-2E
	for grub-devel@gnu.org; Fri, 09 Mar 2012 10:39:17 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:52961)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S61uP-0005ud-SZ
	for grub-devel@gnu.org; Fri, 09 Mar 2012 10:39:09 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 0025B214; Fri,  9 Mar 2012 10:39:07 -0500 (EST)
Date: Fri, 9 Mar 2012 10:39:07 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120309153907.GX14853@caffeine.csclub.uwaterloo.ca>
References: <20120301194758.GE22241@caffeine.csclub.uwaterloo.ca>
	<4F52947C.3010500@gmail.com>
	<20120305200729.GE14853@caffeine.csclub.uwaterloo.ca>
	<4F58F082.1090504@gmail.com>
	<20120308190102.GT14853@caffeine.csclub.uwaterloo.ca>
	<4F590500.3040101@gmail.com>
	<20120308201506.GU14853@caffeine.csclub.uwaterloo.ca>
	<4F594A95.9060103@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F594A95.9060103@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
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
X-List-Received-Date: Fri, 09 Mar 2012 15:39:24 -0000

On Fri, Mar 09, 2012 at 01:11:01AM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 08.03.2012 21:15, Lennart Sorensen wrote:
> >/usr/sbin/grub-probe --device-map=3D --target=3Dabstraction --device /=
dev/md0
> >still fails.
> Do you have a verbose log?

I think this would count as one:

# /usr/sbin/grub-probe --device-map=3D --target=3Dabstraction --device /d=
ev/md0 --verbose
/usr/sbin/grub-probe: info: no device.map.
/usr/sbin/grub-probe: info: changing current directory to /dev.
/usr/sbin/grub-probe: info: changing current directory to net.
/usr/sbin/grub-probe: info: changing current directory to shm.
/usr/sbin/grub-probe: info: changing current directory to md.
/usr/sbin/grub-probe: info: changing current directory to disk.
/usr/sbin/grub-probe: info: changing current directory to by-label.
/usr/sbin/grub-probe: info: changing current directory to by-uuid.
/usr/sbin/grub-probe: info: changing current directory to by-id.
/usr/sbin/grub-probe: info: changing current directory to by-path.
/usr/sbin/grub-probe: info: changing current directory to block.
/usr/sbin/grub-probe: info: changing current directory to /dev.
/usr/sbin/grub-probe: info: changing current directory to net.
/usr/sbin/grub-probe: info: changing current directory to shm.
/usr/sbin/grub-probe: info: changing current directory to md.
/usr/sbin/grub-probe: info: changing current directory to disk.
/usr/sbin/grub-probe: info: changing current directory to by-label.
/usr/sbin/grub-probe: info: changing current directory to by-uuid.
/usr/sbin/grub-probe: info: changing current directory to by-id.
/usr/sbin/grub-probe: info: changing current directory to by-path.
/usr/sbin/grub-probe: info: changing current directory to block.
/usr/sbin/grub-probe: info: changing current directory to /dev.
/usr/sbin/grub-probe: info: Looking for /dev/sda2.
/usr/sbin/grub-probe: info: /dev/sda2 starts from 16384.
/usr/sbin/grub-probe: info: opening the device hostdisk//dev/sda.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sda is 286748000.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sda is 286748000.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sda.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sda for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sda.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sda for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sda.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: Found array md/0.
/usr/sbin/grub-probe: info: Inserting hostdisk//dev/sda into md/0 (mdraid=
1x)
.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sda is 286748000.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk md/0.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning md/0 for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sda.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: Found array md/1.
/usr/sbin/grub-probe: info: Inserting hostdisk//dev/sda into md/1 (mdraid=
1x)
.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sda is 286748000.
/usr/sbin/grub-probe: info: Partition 0 starts from 2048.
/usr/sbin/grub-probe: info: Partition 1 starts from 16384.
/usr/sbin/grub-probe: info: Looking for /dev/sdb2.
/usr/sbin/grub-probe: info: /dev/sdb2 starts from 16384.
/usr/sbin/grub-probe: info: opening the device hostdisk//dev/sdb.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sdb is 286748000.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sdb is 286748000.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdb.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdb for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdb.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdb for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdb.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: Inserting hostdisk//dev/sdb into md/0 (mdraid=
1x)
.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sdb is 286748000.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdb.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: Inserting hostdisk//dev/sdb into md/1 (mdraid=
1x)
.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sdb is 286748000.
/usr/sbin/grub-probe: info: Partition 0 starts from 2048.
/usr/sbin/grub-probe: info: Partition 1 starts from 16384.
/usr/sbin/grub-probe: info: Looking for /dev/sdd2.
/usr/sbin/grub-probe: info: /dev/sdd2 starts from 16384.
/usr/sbin/grub-probe: info: opening the device hostdisk//dev/sdd.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sdd is 286748000.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sdd is 286748000.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdd.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdd.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdd.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdd.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Partition 0 starts from 2048.
/usr/sbin/grub-probe: info: Partition 1 starts from 16384.
/usr/sbin/grub-probe: info: changing current directory to /dev.
/usr/sbin/grub-probe: info: changing current directory to net.
/usr/sbin/grub-probe: info: changing current directory to shm.
/usr/sbin/grub-probe: info: changing current directory to md.
/usr/sbin/grub-probe: info: changing current directory to disk.
/usr/sbin/grub-probe: info: changing current directory to by-label.
/usr/sbin/grub-probe: info: changing current directory to by-uuid.
/usr/sbin/grub-probe: info: changing current directory to by-id.
/usr/sbin/grub-probe: info: changing current directory to by-path.
/usr/sbin/grub-probe: info: changing current directory to block.
/usr/sbin/grub-probe: info: changing current directory to /dev.
/usr/sbin/grub-probe: info: changing current directory to net.
/usr/sbin/grub-probe: info: changing current directory to shm.
/usr/sbin/grub-probe: info: changing current directory to md.
/usr/sbin/grub-probe: info: changing current directory to disk.
/usr/sbin/grub-probe: info: changing current directory to by-label.
/usr/sbin/grub-probe: info: changing current directory to by-uuid.
/usr/sbin/grub-probe: info: changing current directory to by-id.
/usr/sbin/grub-probe: info: changing current directory to by-path.
/usr/sbin/grub-probe: info: changing current directory to block.
/usr/sbin/grub-probe: info: changing current directory to /dev.
/usr/sbin/grub-probe: info: Looking for /dev/sda2.
/usr/sbin/grub-probe: info: /dev/sda2 starts from 16384.
/usr/sbin/grub-probe: info: opening the device hostdisk//dev/sda.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sda is 286748000.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sda is 286748000.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sda.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sda for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sda.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sda for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sda.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sda.
/usr/sbin/grub-probe: info: Partition 0 starts from 2048.
/usr/sbin/grub-probe: info: Partition 1 starts from 16384.
/usr/sbin/grub-probe: info: Looking for /dev/sdb2.
/usr/sbin/grub-probe: info: /dev/sdb2 starts from 16384.
/usr/sbin/grub-probe: info: opening the device hostdisk//dev/sdb.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sdb is 286748000.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sdb is 286748000.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdb.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdb for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdb.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdb for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdb.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdb.
/usr/sbin/grub-probe: info: Partition 0 starts from 2048.
/usr/sbin/grub-probe: info: Partition 1 starts from 16384.
/usr/sbin/grub-probe: info: Looking for /dev/sdd2.
/usr/sbin/grub-probe: info: /dev/sdd2 starts from 16384.
/usr/sbin/grub-probe: info: opening the device hostdisk//dev/sdd.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sdd is 286748000.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sdd is 286748000.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdd.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdd.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdd.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdd.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Partition 0 starts from 2048.
/usr/sbin/grub-probe: info: Partition 1 starts from 16384.
/usr/sbin/grub-probe: info: opening mduuid/88d43dc82888fece34c1486f49caa3=
98.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sda is 286748000.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sda.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sda for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sda.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sda for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sda.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sda.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sdb is 286748000.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdb.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdb for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdb.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdb for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdb.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdb.
/usr/sbin/grub-probe: info: the size of hostdisk//dev/sdd is 286748000.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdd.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdd.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdd.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk hostd=
isk//dev/sdd.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk md/1.
/usr/sbin/grub-probe: info: no LVM signature found.
/usr/sbin/grub-probe: info: scanning md/1 for LDM.
/usr/sbin/grub-probe: info: no LDM signature found.
/usr/sbin/grub-probe: error: Couldn't find physical volume `(null)'. Chec=
k your device.map.

