Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VPJMG-00077L-9t
	for mharc-grub-devel@gnu.org; Thu, 26 Sep 2013 17:44:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39123)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VPJM9-00076Q-Tn
	for grub-devel@gnu.org; Thu, 26 Sep 2013 17:44:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VPJM4-0004y1-Dx
	for grub-devel@gnu.org; Thu, 26 Sep 2013 17:44:17 -0400
Received: from [50.115.112.57] (port=7550 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VPJM4-0004xb-3v
	for grub-devel@gnu.org; Thu, 26 Sep 2013 17:44:12 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:64534
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VPIWj-0042z0-LX
	for grub-devel@gnu.org; Thu, 26 Sep 2013 14:51:10 -0600
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: [RFC] grub-install C rewrite
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20130926202253.GS13097@csclub.uwaterloo.ca>
Date: Thu, 26 Sep 2013 14:51:05 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <4A8339E2-1CD6-446C-96BC-8733A5C8D552@colorremedies.com>
References: <524431E6.60807@gmail.com>
	<20130926133504.GQ13097@csclub.uwaterloo.ca>
	<52443DA7.1030707@gmail.com>
	<20130926144400.GR13097@csclub.uwaterloo.ca>
	<524481D0.80206@gmail.com>
	<20130926202253.GS13097@csclub.uwaterloo.ca>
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
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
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
X-List-Received-Date: Thu, 26 Sep 2013 21:44:23 -0000


On Sep 26, 2013, at 2:22 PM, Lennart Sorensen =
<lsorense@csclub.uwaterloo.ca> wrote:

> On Thu, Sep 26, 2013 at 08:49:52PM +0200, Vladimir '=CF=86-coder/phcoder=
' Serbinenko wrote:
>> This is interesting testcase which wasn't brought before. This would
>> potentially involve creating several core.img or forcing UUID when =
using
>> multiple devices. Again, pretty easy in C and hairy in bash due to =
list
>> handling.
>=20
> No, one core.img is fine.  The boot disk is the boot disk in each case
> (so on x86 device 0x80).  The same core.img gets inserted too all the
> devices, so that if it happens to be the boot disk, it works.  Since =
the
> partition is raid1, the same UUID is everywhere.  I do not expect
> booting from a raid5 device to be possible as the boot partition =
(althoug
> hperhaps grub is smart enough to read the kernel from an md raid5 =
device
> these days).

It is. Even raid6 is possible. The limitation is the BIOS being able to =
present all member devices to grub for it to assemble the raid in order =
to find /boot. But I don't know if it can work on a degraded array by =
rebuilding parity. If not, I see no point in /boot on raid5/6.

The case of btrfs raid0/1/10 is interesting. It's possible to boot all =
of these with GRUB2, I've tried up to 4 disks for those raid levels, and =
includes support for subvolumes/snapshots. I haven't extensively tried =
to break it with many snapshots, deletions, etc. So I don't know how =
resilient it is. The ability to boot raid1/10 with a missing member is =
useful. And it's actually a more complex setup to incorporate md raid =
and ext4 on those same disks for a separate /boot; or possibly losing =
ability to boot if /boot is on a single disk, which also complicates the =
layout. For such a layout, core.img is needed for each disk.

Open question is if on BIOS hardware, if a 1MB BIOSBoot is preferred =
over the 64KB Btrfs bootloader pad? I don't know off hand if each member =
disk, or subsequently added disks, each have this 64KB pad or just the =
first member.


Chris Murphy=

