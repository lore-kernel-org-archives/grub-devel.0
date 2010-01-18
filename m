Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NWf9V-0004fK-MU
	for mharc-grub-devel@gnu.org; Sun, 17 Jan 2010 19:07:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NWf9T-0004eP-Aw
	for grub-devel@gnu.org; Sun, 17 Jan 2010 19:07:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NWf9O-0004ci-A5
	for grub-devel@gnu.org; Sun, 17 Jan 2010 19:07:27 -0500
Received: from [199.232.76.173] (port=41590 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NWf9O-0004cb-1K
	for grub-devel@gnu.org; Sun, 17 Jan 2010 19:07:22 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:35892)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NWf9N-0005TB-K5
	for grub-devel@gnu.org; Sun, 17 Jan 2010 19:07:21 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NWf9J-00062A-1p
	for grub-devel@gnu.org; Mon, 18 Jan 2010 00:07:17 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NWf9I-00086v-00; Mon, 18 Jan 2010 00:07:16 +0000
Date: Mon, 18 Jan 2010 00:07:16 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100118000715.GT5847@riva.ucam.org>
References: <000001ca9756$fae87380$f0b95a80$@com>
	<4B532073.2000706@isaac.cedarswampstudios.org>
	<000701ca97b5$f39bcff0$dad36fd0$@com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <000701ca97b5$f39bcff0$dad36fd0$@com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Trouble booting from a large USB hard drive
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Jan 2010 00:07:27 -0000

On Sun, Jan 17, 2010 at 03:45:06PM -0500, Daniel Richard G. wrote:
> Isaac Dupree wrote:
> > I accidentally have an out-of-order partition table and I was
> > surprised that such a thing is possible (vs. that everything gets
> > automatically numbered in order).  Nevertheless, it is a useful
> > feature, though not obvious how to control with 'gparted' and the
> > like.  "extended partitions" probably add a bit of complication too.
> 
> Yes, I used fdisk(8) to get the effect, but with most "user-friendly" 
> partitioning tools I'd have been SOL. I'm thinking about the implications for 
> something like the Ubuntu installer/partitioner, which has to be dead simple 
> for the user, and yet producing an out-of-order table would be a helpful 
> measure of interoperability with Windows systems.

The Ubuntu installer's partitioner (essentially due to how libparted
works, so I expect any libparted-based partitioner is similar) will
produce out-of-order partition tables when it's convenient for itself to
do so: it avoids renumbering partitions since that tends to break
existing operating systems relying on those partitions, so when you
resize a partition to make some space and then create new partitions in
that space you'll typically get an out-of-order partition table.

Unfortunately, I rather suspect that the very problem being addressed
there means that we won't be able to implement your idea automatically.
Artificially renumbering the partitions of an existing operating system
while installing Ubuntu would be likely to break that operating system
in many cases (as a convenient simple example, consider a Unix-based
system referring to that partition in /etc/fstab using traditional
device names rather than UUIDs), and we have no way I can imagine to
tell whether that's going to be the case or not.  There are many
different possible BIOS limitations (see
http://tldp.org/HOWTO/Large-Disk-HOWTO-4.html) and I doubt that we can
sensibly warn about all of them or even necessarily evaluate accurately
which is the most likely.

GRUB might be able to avoid the problem you describe by using ata.mod,
provided that its core.img is embedded just before the first partition,
as recommended, rather than being installed in a partition boot record
past the BIOS barrier.


For all kinds of reasons, I would love to have a way to detect these
kinds of BIOS limitation in software, but I've never found a sensible
way to do it.  The best suggestion I've heard is to read the BIOS
software version using DMI or similar and then check it against some
kind of giant database, but I don't have the resources (time or
expertise, really) to build up such a database, and I don't even know
whether BIOS version numbering is reliable enough to make it practical.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


