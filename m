Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dvdm0-0000tB-9p
	for mharc-grub-devel@gnu.org; Sat, 23 Sep 2017 02:18:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43321)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dvdly-0000t3-NN
	for grub-devel@gnu.org; Sat, 23 Sep 2017 02:18:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dvdlv-0005I0-Ik
	for grub-devel@gnu.org; Sat, 23 Sep 2017 02:18:42 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:58292)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1dvdlv-0005HV-BU
	for grub-devel@gnu.org; Sat, 23 Sep 2017 02:18:39 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dvdlr-002viG-Pn>; Sat, 23 Sep 2017 08:18:35 +0200
Received: from p57a9bbac.dip0.t-ipconnect.de ([87.169.187.172]
	helo=[192.168.178.65]) by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dvdlr-002t9R-ID>; Sat, 23 Sep 2017 08:18:35 +0200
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
	<462ce670-a0df-279d-5db1-eee75feca2da@physik.fu-berlin.de>
	<20170921211448.e4m7txg4ye2c4g5t@csclub.uwaterloo.ca>
	<a0ea63ba-fd01-ae27-e610-898e57324d07@physik.fu-berlin.de>
	<20170922184146.ytyjcqohy43p7w3f@csclub.uwaterloo.ca>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <5b45f0cd-3cce-afba-90ee-5190941814a3@physik.fu-berlin.de>
Date: Sat, 23 Sep 2017 08:18:35 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <20170922184146.ytyjcqohy43p7w3f@csclub.uwaterloo.ca>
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
X-List-Received-Date: Sat, 23 Sep 2017 06:18:43 -0000

On 09/22/2017 08:41 PM, Lennart Sorensen wrote:
> On Fri, Sep 22, 2017 at 11:49:38AM +0200, John Paul Adrian Glaubitz wrote:
>> I was just wondering whether it makes sense for GRUB to use MS-DOS partition
>> on a Mac, thinking it may be better than Mac partition tables, I was
>> basically just thinking aloud. If it's not necessary for GRUB to work
>> properly, then we can stick with the current partition scheme, of course.
> 
> Well it doesn't sound better, and would certainly be unfriendly do dual
> booting with MacOS.

As I said, I was thinking aloud, that's all.

>> FWIW, I made this change [1] to partman-partitioning now which will result
>> to debian-installer using the same disk labels on ppc64 for the various
>> sub-architectures as on powerpc. There are, of course, no 64-Bit OldWorld
>> Macs, Cell CPUs and so on, but I guess my change is more elegant than duplicating
>> the case statement for ppc64 and removing all the unsupported subarchitectures.
> 
> I would have thought the firmware on the mac would insist on an apple
> partition table to boot.

And I already made the change above to use Mac partitions on Apple hardware.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

