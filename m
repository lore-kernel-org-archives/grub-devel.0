Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvsoR-0004BZ-Gy
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 10:55:03 -0500
Received: from eggs.gnu.org ([140.186.70.92]:50852)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvsoJ-00048P-Jf
	for grub-devel@gnu.org; Fri, 10 Feb 2012 10:55:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvsoF-00067p-3J
	for grub-devel@gnu.org; Fri, 10 Feb 2012 10:54:55 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:46059
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvsoE-00067d-UD
	for grub-devel@gnu.org; Fri, 10 Feb 2012 10:54:51 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 4B34CC018; Fri, 10 Feb 2012 10:54:50 -0500 (EST)
Date: Fri, 10 Feb 2012 10:54:50 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120210155450.GB27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<20120209193301.GX27742@caffeine.csclub.uwaterloo.ca>
	<20120209205045.GY27742@caffeine.csclub.uwaterloo.ca>
	<20120209205603.GZ27742@caffeine.csclub.uwaterloo.ca>
	<4F34509C.5050005@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F34509C.5050005@gmail.com>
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
X-List-Received-Date: Fri, 10 Feb 2012 15:55:01 -0000

On Fri, Feb 10, 2012 at 12:02:52AM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 09.02.2012 21:56, Lennart Sorensen wrote:
> >On Thu, Feb 09, 2012 at 03:50:45PM -0500, Lennart Sorensen wrote:
> >>grub-install also still (as reported about 2 years ago) tries to use
> >>$grub_device rather than $install_device when getting the partition
> >>table type.
> >>
> >>However, I did now manage to boot after fixing that.
> >>
> >>So there is a chance I can make a patch to fix grub-install soon so i=
t
> >>actually works on IBM power systems.  Given I have a production machi=
ne
> >>and a new machine around for a few days I can experiment until it
> >>is right.
> >Is this supposed to work:
> >
> >root@rceng03new:~# /usr/sbin/grub-probe --device /dev/md0 --target=3Da=
bstraction
> >diskfilter mdraid1x
> >root@rceng03new:~# /usr/sbin/grub-probe --device /dev/md1 --target=3Da=
bstraction
> >/usr/sbin/grub-probe: error: Couldn't find PV (null). Check your devic=
e.map.
> >
> >md0 is raid1, md1 is raid5, but with a missing device at the moment.
> >
> >Does grub-probe not work if the raid5 isn't fully healthy?
> >
> The problem is how to figure out which partmap module is used on the
> missing disk (which isn't necessarily the same as on the other
> disks). Do you have any ideas?

Hmm, good question.  So not working in this case is expected then at
this time.  However, is not returning the partition table of the devices
you can find better than returning the partition map of what is found?

By the way, does grub-probe have any way to return the underlying device
of an md device?

It seems that if you are running raid, then you have to find the raw
device in order to find the PReP partition there to install grub to
(since that is the only place you can use on an IBM powerpc machine).

So in my current setup I have:

sda1: 8MB PReP boot (type 0x41) partition
sdb1: same
sdc1: will be the same as soon as sdc arives from IBM (just ordered it).
sda2/sdb2: raid1 1GB ext3 mounted as /boot.  Will have sdc2 join it later=
.
sda3/sdb3/sdc3 (when present): raid5 ext4 mounted as /

So what grub-install should preferably do is figure out that / is md1,
/boot is md0 which is raid1 on sda2 and sdb2, and that hence the boot
partition to install to should be on sda and sdb.  It already has code
to detect the type 0x41 partition, but it seems to only work when there
is no raid involved.

What I did so far is change a few places using $grub_device to
$install_device in grub-install, and then run grub-install /dev/sda1,
and that actually does the right thing now since that allows it to get
the partion table type of sda1 and include part_msdos.

It also sets the nvram to boot from whatever sda is called in ofpathname.

Of course I want it to set nvram to both sda and sdb (and eventually sdc)
so that the system can still boot in case of disk failure, and I want
grub installed to the boot partition of all three drives.  If I could pas=
s
/dev/sda1 /dev/sdb1 /dev/sdc1 to grub-install and have it install to all
three, and add all three disks to the nvram, that would be exactly right.

For now I did grub-install /dev/sda1;grub-install /dev/sdb1; and then
manually updated the nvram to have both disks as boot devices.

--=20
Len Sorensen

