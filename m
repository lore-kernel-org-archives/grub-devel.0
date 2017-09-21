Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dv4s2-00050L-B3
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2017 13:02:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39160)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dv4ru-0004ru-K7
	for grub-devel@gnu.org; Thu, 21 Sep 2017 13:02:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dv4rq-0001XW-K0
	for grub-devel@gnu.org; Thu, 21 Sep 2017 13:02:30 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:58475)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1dv4rq-0001Wv-EM
	for grub-devel@gnu.org; Thu, 21 Sep 2017 13:02:26 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 50805C1578; Thu, 21 Sep 2017 13:02:24 -0400 (EDT)
Date: Thu, 21 Sep 2017 13:02:24 -0400
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Frank Scheiner <frank.scheiner@web.de>,
	Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
	Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
Message-ID: <20170921170224.2zzguz5o2ktcz4u5@csclub.uwaterloo.ca>
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
	<20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
	<75c02437-dba0-8a99-e1dd-d2409fea9caa@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <75c02437-dba0-8a99-e1dd-d2409fea9caa@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 129.97.134.17
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 Sep 2017 17:02:36 -0000

On Thu, Sep 21, 2017 at 06:26:10PM +0200, John Paul Adrian Glaubitz wrote:
> Ok, good to know. What about GPT partition tables? On ppc64el, i.e. POWER8
> and newer, the default labels are all GPT. Any idea which is the earliest
> POWER5+ machine which supports GPT or should we just assume MS-DOS
> partition tabels for all POWER machines?

I unfortunately never tried GPT on any IBM power machines and I no longer
have access to them.

I found this:

http://download.boulder.ibm.com/ibmdl/pub/software/server/firmware/AH-Firmware-Hist.html

So it claims that on power7 the firmware upgrade in 2013 added support
for booting from a GPT disk.  So to me that means a lot of power7 systems
out there won't be able to (since not everyone has updated the firmware).
It doesn't say what you have to create as a boot partition when using
GPT though, so no idea how one would use it.  It might support FAT32
filesystem and accessing the grub file the way UEFI systems do, and
similar to what I think PowerMac machines do.

I can't find anything to suggest any power6 or power5 system ever had
an update to allow it.

I would expect all power8 machines had GPT support from the start,
and hence defaulting to that makes sense.

> > The grub modules stay in whatever /boot is on, and the grub image
> > generated contains enough of grub to read filesystems and is loaded
> > by the firmware from the prep boot partition (it litterally reads that
> > partition into ram as raw data, and executes it). 
> 
> Interesting. Do you know whether the mechanism is the same? My worries
> are that users on older PowerPC hardware, especially Apple Macintosh
> would have to go through extra lengths to get this working.

On a powermac is is certainly different.  You would have an apple
partition table instead, along with whatever else a mac requires boot wise
(which I don't know off hand).

> It seems that openSUSE for ppc and ppc64 always seems to default to
> GRUB.

Makes sense, since it is a nice boot loader.

> Could someone with both 32-bit and 64-bit Macs maybe perform test
> installations of openSUSE on their machines?
> 
> > http://download.opensuse.org/ports/ppc/tumbleweed/iso/
> 
> The latest release for 32-bit powerpc seems to be 11.1:
> 
> > http://mirrors.vbi.vt.edu/linux/opensuse/discontinued/distribution/11.1/iso/
> 
> You can also test other distributions like Fedora, for example. Latest
> version with ppc32 support seems to be 12:
> 
> > https://archives.fedoraproject.org/pub/archive/fedora/linux/releases/12/Fedora/ppc/iso/
> 
> The more test results we have, the better. If it turns out that GRUB will
> even work properly on 32-bit PowerPC machines, I think it would be the
> best option to make GRUB default for "powerpc" as well.
> 
> Of course, we can still keep yaboot on the FTP archives. It will not
> be a potential source of issues anymore, however.

i386 offered lilo as an alternative to grub for quite a while in the
installer.

-- 
Len Sorensen

