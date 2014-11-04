Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xlijl-0003w0-AS
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2014 13:21:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49921)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xlijd-0003u1-Hv
	for grub-devel@gnu.org; Tue, 04 Nov 2014 13:21:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlijX-0003RM-CA
	for grub-devel@gnu.org; Tue, 04 Nov 2014 13:21:41 -0500
Received: from [50.115.112.57] (port=38288 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlijX-0003RI-40
	for grub-devel@gnu.org; Tue, 04 Nov 2014 13:21:35 -0500
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:52913
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XlijV-003Yiz-MR
	for grub-devel@gnu.org; Tue, 04 Nov 2014 11:21:33 -0700
Content-Type: text/plain; charset=iso-8859-1
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: workaround install boot on btrfs with windows partition scheme
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20141104045030.GC14061@linux-dsax.tai.apac.novell.com>
Date: Tue, 4 Nov 2014 11:21:32 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <E384699E-718F-43B3-B996-ECF9C4B082ED@colorremedies.com>
References: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
	<CAA91j0UzByopA2oimUwba=bcuOcU47XHq1Leb8+CvbYTvWK5Fg@mail.gmail.com>
	<20141103041713.GB7083@linux-dsax.tai.apac.novell.com>
	<5FCF50EB-DB19-4864-A876-718A04131FC2@colorremedies.com>
	<20141104045030.GC14061@linux-dsax.tai.apac.novell.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Tue, 04 Nov 2014 18:21:47 -0000


On Nov 3, 2014, at 9:50 PM, Michael Chang <mchang@suse.com> wrote:

> On Mon, Nov 03, 2014 at 01:04:33PM -0700, Chris Murphy wrote:
>>=20
>> Well, Btrfs raid1 might make sense for some of them but opensuse will =
constrain people from multiple device btrfs. So you can just disallow =
them from /boot on Btrfs by default, and make /boot on ext bigger than =
500MB so it can accumulate more kernels.
>=20
> On the other hand we do not want to maintain the nightmare of =
proposing
> different disk partitioning for different bootloader/filesystem
> combinations. The most significant advantage of grub is it able to
> provide unified setups for as many file systems it supports as well as
> the cpu-firmware architectures.
>=20
> The principle is grub can support booting btrfs directly, then =
separate
> /boot will not be considered. We don't want to revive it because of =
this
> particular case.

Yeah I understand and agree with this. It really needs to work for =
Btrfs.=20

>=20
>>=20
>> When it comes to booting multiple tree OS's, I prefer the design and =
capabilities of OStree, even though it's not particularly Btrfs aware or =
optimized yet. At least it's very aware of both the tree states, and =
totally manages the bootloader configuration when changing trees (e.g. =
rollback) via bootloaderspec drop in scripts.
>=20
> It sounds to me that OSTree is a general way to manage your versioned
> system binaries exported from build server. Out of my curious why it =
has
> anything to do with btrfs? Anyway many thanks for pointing me to this
> cool project. :)

There are now several ways of having snapshottable and bootable =
filesystems. Do we want to maintain the nightmare of proposing different =
ways for booting each of them, or come up with a common scheme?  OSTree =
could be a model for a common scheme, even if it's not a specific =
solution in every case.

I'm convinced though, without agreement, the distros will inevitably =
arrive at totally incompatible schemes far worse than what we've seen up =
to this point. They're not quite openly hostile to each other, but =
they're certainly not friendly when it comes to preserving bootability =
for multiple Linux installations. For example even without considering =
snapshots, Fedora and openSUSE use completely different ondisk layouts =
and fs assembly at boot time, and this necessarily affects how each OS =
is discovered and booted were they to both be on one system at the same =
time sharing one bootloader as on BIOS/MBR.

Meanwhile OSTree is agnostic to the underlying storage technology used, =
while desiring future leveraging of those technologies as optimizations =
(rather than as dependencies). It also now works on BIOS and UEFI =
systems. It uses Bootloaderspec [1] drop in scripts rather than =
modifying grub.cfg. And big bonus (although it's the project's raison =
d'=EAtre) is all software updates are always atomic: the tree being =
modified is not the currently active tree so libraries aren't being =
yanked out from under any process. So as a rather young project it's =
getting a lot of things right. Its philosophy is what I think makes it =
relevant to Btrfs booting even if not the present state of the code.


>>=20
>> OK fine, but this just adds to the already complicated matrix of GRUB =
MBR installations, to have yet another fallback for yet another special =
case. This proves the primary case is broken that so many fallback =
methods are even necessary. Already the ESP and BIOSboot workflows are =
vastly more reliable, and completely consistent regardless of the =
filesystems being used. It's the MBR gap workflow that's busted. If the =
primary use case is fixed, most use cases will inherit the benefit with =
no additional work or testing.
>=20
> We like BIOSboot on GPT, because we know it's value to the bootloader.
> But most people just don't realize it and complain grub will require
> additioanal partition to work, which is not for leagcy-grub.
>=20
> The same thing on msdos could be even worse as there's no spec for it.
> The biggest challenge is even not any technical stuff but people has
> got used to it for years. Not always the good solution will win.

Sadly true. But I still think that change is completely fair game when =
it accommodates and streamlines the most common use cases, while =
permitting the edge cases.

And as for no spec:

a. Let's make one. Bootloaderspec is weak in this area, and is sorta =
begging for clarity.
b. There's no spec for BIOS+GPT either, yet in effect that combination =
requires BIOSboot or grub-install fails.

The reason we can get away without a spec for BIOS+GPT is because the =
constraint essentially requires one workaround where as on MBR it's very =
loosy goosy, there are 10 ways to solve one problem because of the lack =
of constraint. So what it takes to solve this on BIOS+MBR is commitment, =
so I'm perfectly OK with a written spec.


> That is I think BIOSboot for msdos makes sense, but better use it as a
> (yet another) fallback location for mbr gap not a replacement.

It's not a hill I'm willing to die on, but I don't agree. There's =
essentially no downside except some hypothetical vocal complainers. =
Default grub-install command should work on MBR disks with the most =
common layouts and certainly partition 1 beginning at LBA 63 is very =
common, yet it's treated as an exception requiring fallback. Only =
because many distributions use --force by default have users not =
complained a lot more about this. The right way to solve this for Btrfs =
is not a Btrfs exception, and an XFS exception, and an LVM exception. =
All three of those (common or increasingly so) cases are solved =
singularly with BIOSBoot. It's just a matter of committing to a broad =
solution rather than more fallbacks.



Chris Murphy


