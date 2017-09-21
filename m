Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dv8EN-0008FJ-QL
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2017 16:37:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48173)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dv8EL-0008DZ-0v
	for grub-devel@gnu.org; Thu, 21 Sep 2017 16:37:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dv8EH-000118-Tz
	for grub-devel@gnu.org; Thu, 21 Sep 2017 16:37:53 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:59784)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1dv8EH-0000xj-Mi
	for grub-devel@gnu.org; Thu, 21 Sep 2017 16:37:49 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dv8EC-003D7h-DV>; Thu, 21 Sep 2017 22:37:44 +0200
Received: from p57a9bbac.dip0.t-ipconnect.de ([87.169.187.172]
	helo=[192.168.178.65]) by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dv8EC-003cht-5l>; Thu, 21 Sep 2017 22:37:44 +0200
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Cc: Frank Scheiner <frank.scheiner@web.de>,
	Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
	Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
	<20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
	<75c02437-dba0-8a99-e1dd-d2409fea9caa@physik.fu-berlin.de>
	<20170921170224.2zzguz5o2ktcz4u5@csclub.uwaterloo.ca>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <462ce670-a0df-279d-5db1-eee75feca2da@physik.fu-berlin.de>
Date: Thu, 21 Sep 2017 22:37:43 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <20170921170224.2zzguz5o2ktcz4u5@csclub.uwaterloo.ca>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 87.169.187.172
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 130.133.4.66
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
X-List-Received-Date: Thu, 21 Sep 2017 20:37:54 -0000

On 09/21/2017 07:02 PM, Lennart Sorensen wrote:
> On Thu, Sep 21, 2017 at 06:26:10PM +0200, John Paul Adrian Glaubitz wrote:
>> Ok, good to know. What about GPT partition tables? On ppc64el, i.e. POWER8
>> and newer, the default labels are all GPT. Any idea which is the earliest
>> POWER5+ machine which supports GPT or should we just assume MS-DOS
>> partition tabels for all POWER machines?
> 
> I unfortunately never tried GPT on any IBM power machines and I no longer
> have access to them.

I have one POWER7 machine that has been provided to me by IBM for testing
purposes and to host one of our buildds. I have performed a test installation
of openSUSE Tumbleweed on it.

Here's the partitioning scheme that is being used:

(parted) p
Model: Virtio Block Device (virtblk)
Disk /dev/vda: 42.9GB
Sector size (logical/physical): 512B/512B
Partition Table: msdos
Disk Flags:

Number  Start   End     Size    Type     File system     Flags
 1      1049kB  2097kB  1049kB  primary                  boot, prep, type=41
 2      2097kB  2163MB  2161MB  primary  linux-swap(v1)  type=82
 3      2163MB  18.9GB  16.7GB  primary  btrfs           type=83
 4      18.9GB  42.9GB  24.0GB  primary  xfs             type=83

(parted)

Interestingly, /boot is part of the btrfs filesystem:

linux-mfl2:~ # mount | grep boot
/dev/vda3 on /boot/grub2/powerpc-ieee1275 type btrfs (rw,relatime,space_cache,subvolid=261,subvol=/@/boot/grub2/powerpc-ieee1275)
linux-mfl2:~ #

> I found this:
> 
> http://download.boulder.ibm.com/ibmdl/pub/software/server/firmware/AH-Firmware-Hist.html
> 
> So it claims that on power7 the firmware upgrade in 2013 added support
> for booting from a GPT disk.  So to me that means a lot of power7 systems
> out there won't be able to (since not everyone has updated the firmware).
> It doesn't say what you have to create as a boot partition when using
> GPT though, so no idea how one would use it.  It might support FAT32
> filesystem and accessing the grub file the way UEFI systems do, and
> similar to what I think PowerMac machines do.
> 
> I can't find anything to suggest any power6 or power5 system ever had
> an update to allow it.

Ok, so I guess we can basically rule out GPT for the default label even
on POWER systems. I would therefore then vote for using MS-DOS partition
tables on POWER systems, i.e. what is already used now.

> I would expect all power8 machines had GPT support from the start,
> and hence defaulting to that makes sense.

I agree.

>>> The grub modules stay in whatever /boot is on, and the grub image
>>> generated contains enough of grub to read filesystems and is loaded
>>> by the firmware from the prep boot partition (it litterally reads that
>>> partition into ram as raw data, and executes it). 
>>
>> Interesting. Do you know whether the mechanism is the same? My worries
>> are that users on older PowerPC hardware, especially Apple Macintosh
>> would have to go through extra lengths to get this working.
> 
> On a powermac is is certainly different.  You would have an apple
> partition table instead, along with whatever else a mac requires boot wise
> (which I don't know off hand).

So, MS-DOS partition tables will not work at all on a Mac, correct?

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

