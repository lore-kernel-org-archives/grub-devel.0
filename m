Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dv4Iw-0006cf-5t
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2017 12:26:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56891)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dv4It-0006Zu-C7
	for grub-devel@gnu.org; Thu, 21 Sep 2017 12:26:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dv4Io-0008J5-WA
	for grub-devel@gnu.org; Thu, 21 Sep 2017 12:26:19 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:46961)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1dv4Io-0008In-Oy
	for grub-devel@gnu.org; Thu, 21 Sep 2017 12:26:14 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dv4Il-002Anw-M9>; Thu, 21 Sep 2017 18:26:11 +0200
Received: from p57a9bbac.dip0.t-ipconnect.de ([87.169.187.172]
	helo=[192.168.178.65]) by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dv4Il-003GPn-EX>; Thu, 21 Sep 2017 18:26:11 +0200
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>,
	Frank Scheiner <frank.scheiner@web.de>
Cc: Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
	Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
	<20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <75c02437-dba0-8a99-e1dd-d2409fea9caa@physik.fu-berlin.de>
Date: Thu, 21 Sep 2017 18:26:10 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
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
X-List-Received-Date: Thu, 21 Sep 2017 16:26:20 -0000

On 09/21/2017 04:32 PM, Lennart Sorensen wrote:
> Well in the case of IBM power systems, you use a DOS MBR partition scheme
> and you create a Prep boot partition, which should be 1MB or so in size,
> and grub is installed there as a raw image.  Has been working fine for
> a while as far as I have been able to tell.

Ok, good to know. What about GPT partition tables? On ppc64el, i.e. POWER8
and newer, the default labels are all GPT. Any idea which is the earliest
POWER5+ machine which supports GPT or should we just assume MS-DOS
partition tabels for all POWER machines?

> The grub modules stay in whatever /boot is on, and the grub image
> generated contains enough of grub to read filesystems and is loaded
> by the firmware from the prep boot partition (it litterally reads that
> partition into ram as raw data, and executes it). 

Interesting. Do you know whether the mechanism is the same? My worries
are that users on older PowerPC hardware, especially Apple Macintosh
would have to go through extra lengths to get this working.

It seems that openSUSE for ppc and ppc64 always seems to default to
GRUB.

Could someone with both 32-bit and 64-bit Macs maybe perform test
installations of openSUSE on their machines?

> http://download.opensuse.org/ports/ppc/tumbleweed/iso/

The latest release for 32-bit powerpc seems to be 11.1:

> http://mirrors.vbi.vt.edu/linux/opensuse/discontinued/distribution/11.1/iso/

You can also test other distributions like Fedora, for example. Latest
version with ppc32 support seems to be 12:

> https://archives.fedoraproject.org/pub/archive/fedora/linux/releases/12/Fedora/ppc/iso/

The more test results we have, the better. If it turns out that GRUB will
even work properly on 32-bit PowerPC machines, I think it would be the
best option to make GRUB default for "powerpc" as well.

Of course, we can still keep yaboot on the FTP archives. It will not
be a potential source of issues anymore, however.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

