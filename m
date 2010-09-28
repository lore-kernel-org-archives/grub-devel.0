Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0hWY-0001Dz-EK
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 17:15:42 -0400
Received: from [140.186.70.92] (port=33440 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0hWV-0001Ck-Ke
	for grub-devel@gnu.org; Tue, 28 Sep 2010 17:15:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1P0hWT-0001pR-AW
	for grub-devel@gnu.org; Tue, 28 Sep 2010 17:15:39 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:59084)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1P0hWT-0001pN-5m
	for grub-devel@gnu.org; Tue, 28 Sep 2010 17:15:37 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 1D6B44F520
	for <grub-devel@gnu.org>; Tue, 28 Sep 2010 17:15:36 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 120CF4F50E; Tue, 28 Sep 2010 17:15:36 -0400 (EDT)
Date: Tue, 28 Sep 2010 17:15:36 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100928211536.GW8579@caffeine.csclub.uwaterloo.ca>
References: <20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>
	<E1Oz8yL-0005zn-29@fencepost.gnu.org>
	<AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>
	<197110.28172.qm@web113213.mail.gq1.yahoo.com>
	<20100928080423.GN21862@riva.ucam.org> <4CA23C71.9040601@gmail.com>
	<20100928191538.GU8579@caffeine.csclub.uwaterloo.ca>
	<4CA2455D.2070105@gmail.com>
	<20100928200700.GV8579@caffeine.csclub.uwaterloo.ca>
	<4CA256F7.5040704@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4CA256F7.5040704@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Guidance on conflicts between GNU GRUB and proprietary software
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
X-List-Received-Date: Tue, 28 Sep 2010 21:15:41 -0000

On Tue, Sep 28, 2010 at 10:58:31PM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 09/28/2010 10:07 PM, Lennart Sorensen wrote:
> > On Tue, Sep 28, 2010 at 09:43:25PM +0200, Vladimir '=CF=86-coder/phco=
der' Serbinenko wrote:
> >  =20
> >> GPT has new types.
> >>    =20
> > GPT has an msdos partition type for itself for use in hybrid setups.
> > I know GPT partition tables have new types, but GPT itself has a type
> > reserved in the old dos partition table.
> >  =20
> You probably mean the 0xee type. But it's used only to mark the whole
> space as used. In our case it's a partition which is identified to have
> all the data deleted. Let's just take a famous collision between Solari=
s
> and Linux swap. I doubt that any of them willingly choose the type in
> order to collide with other. If Linux relied solely on the partition
> type to identify its swap it would be a disaster for dual-boot system.
=20
Certainly true. Now there clearly are unused types.  On the other
hand given the lack of partition entries in the first place, needing a
partition isn't very convinient at all.  It might be a nice option to
support though.  Of course I doubt anything prevents the user of a
partition for grub already, given you could use an MBR that just goes
to the active partition (ie: standard DOS/Windows behaviour), and then
have grub be on that active partition, whatever the type may be.

> Destroying the data which is on its rightful place is bad independently
> what you use the place for, how important your usage is or how
> "unimportant" you judge the current occupant.

Well grub should only install where someone tells it to.

> I believe it's possible to have something something much more reliable.
> We could have a tool grub-mkembed (analog of mkswap) which would mark
> the partition as available for GRUB embedding (perhaps in addition of
> checking type). This signature must be written in a way to be
> overwritten when formatted in known filesystems

Not sure you can pick a place and be certain all filesystems will
overwrite it on format.  You can try, but it won't always work.

> >> GRUB has a design principle of being cross-platform installable.
> >> Moreover the same disk can contain multiple grub installation. I
> >> personally regularly move the disk between yeeloong and amd64 laptop=
,
> >> well it has only one GRUB since on yeeloong my GRUB is in flash but =
it
> >> could easily have one on disk too.
> >>    =20
> > If two architectures expect sector 0 to contain boot code, then that
> > can't work.  I certainly would not consider that a worthy design goal
> > compared to lots of other things.
> >
> >  =20
> Some architestures are incompatible because of such reasons but many
> others don't conflict in such ways.
> When you abandon a design goal or give an exception you first have to
> make sure that there is no way to reconcile the given features.

Nice to support if possible, although given how short on partitions you
are already with msdos partitions is really seems futile.

> Just one example: I'm ready to give an exception to multiterm design in
> order to get the features required for ubuntu CDs but first I discussed
> in order to find compromise which would result in less mess on codepath
> intersections and it looks like there is actually one.
> In this case taking PReP partition type would be unfounded.

Well I think using a partition at all in the case of the msdos partition
table is a huge inconvinience to people, and I suspect many won't be
able to.

it has become annoyingly common to see:

System restore partition
Windows System partition
Windows partition

That leaves one primary partition on a typical system these days.  So to
make more than one partition, that one has to be extended.  Now where
can grub go?

If the system maker had been nice, they would have used GPT instead and
those 3 partitions would not have been a problem.  But of course windows
doesn't know how to boot from GPT on a normal BIOS based system (unlike
most other OSs that have no such problem).

If people are dual booting, using the track 0 area may be a bad thing.
Unfortunately people that a dual booting are most likely to have partitio=
n
limitations making it the only option that works.

--=20
Len Sorensen

