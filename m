Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VZACg-0003Zc-4e
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2013 21:59:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59358)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VZACX-0003ZC-HU
	for grub-devel@gnu.org; Wed, 23 Oct 2013 21:59:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VZACQ-0000be-7m
	for grub-devel@gnu.org; Wed, 23 Oct 2013 21:59:05 -0400
Received: from [50.115.112.57] (port=14004 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VZACP-0000bW-VU
	for grub-devel@gnu.org; Wed, 23 Oct 2013 21:58:58 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:60897
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VZACN-001IcH-Bw
	for grub-devel@gnu.org; Wed, 23 Oct 2013 19:58:55 -0600
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: Grub PARTUUID vs UUID
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <52686BB2.2030004@gmail.com>
Date: Wed, 23 Oct 2013 19:58:54 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <6A6B73A8-6CEB-4228-9AE0-9491B84307B1@colorremedies.com>
References: <52686BB2.2030004@gmail.com>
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
X-List-Received-Date: Thu, 24 Oct 2013 01:59:12 -0000


On Oct 23, 2013, at 6:37 PM, FireIcer <f1r31c3r@gmail.com> wrote:

> I am looking at the impact in general with changing the grub-mkconfig
> scan not to pickup and update the grub.cfg with the UUID code but the
> PARTUUID code instead.

grub doesn't require volume UUID, this is something that the kernel =
wants because that's the only reliably present UUID of some kind since =
MBRs don't have UUIDs. So yes, it's probably marginally more reliable to =
use the GPT UniquePartitionGUID: a.) there are two copies, checksummed; =
b.) they're unlikely to change until repartitioning occurs, whereas file =
system UUID changes if the file system is recreated on an existing =
partition.

> I cant understand why UUID's were used rather than PARTUUID's. If the
> code was modified to use PARTUUID's instead, what would be the impact
> on compatibility on a large scale.

If /boot or rootfs are restored using rsync or some file copy, then the =
file system is new and UUID is new which means the system may not boot =
until initramfs is rebuilt, true. So use of UniquePartitionGUID makes =
this slightly more reliable in the cases were the disk is also not being =
replaced or repartitioned, in which case there's a new =
UniquePartitionGUID also.

> I feel it should be encouraged to
> remove the MBR tables as it is old and useless not to mention tied in
> to microsoft products.

This was tried with Fedora around 14 or 15, and backed out because too =
many BIOS firmware puked upon finding only GPT. So for UEFI computers, =
sure GPT. For BIOS, MBR is more reliable short of testing a particular =
system if it won't face plant upon encountering GPT.

>=20
> The point of this post is to raise alarm to the fact UUID's wont work
> without initramfs or initrd as so to read the UUID but the kernel can
> read PARTUUID without the use of initrd. Would that not be far better
> to not rely on init ram filesystem?

Well it assume the user creates a new file system, thereby making UUID =
different and thus root isn't locatable by UUID anymore; and further =
assumes the GPT UniquePartitionGUID is not changed.

I think that combination is possible but probably not really common. I =
think the common case is a drive dies and it's going to get all new =
UUIDs in any case.



Chris Murphy=

