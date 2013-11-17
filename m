Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vi8hB-0005pC-Pf
	for mharc-grub-devel@gnu.org; Sun, 17 Nov 2013 15:11:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46979)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Vi8h4-0005ox-0D
	for grub-devel@gnu.org; Sun, 17 Nov 2013 15:11:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Vi8gv-00043w-FT
	for grub-devel@gnu.org; Sun, 17 Nov 2013 15:11:41 -0500
Received: from [50.115.112.57] (port=58594 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Vi8gv-00043I-5t
	for grub-devel@gnu.org; Sun, 17 Nov 2013 15:11:33 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:54468
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1Vi8gr-002kCH-ND
	for grub-devel@gnu.org; Sun, 17 Nov 2013 13:11:30 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: Grub PARTUUID vs UUID
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <6A6B73A8-6CEB-4228-9AE0-9491B84307B1@colorremedies.com>
Date: Sun, 17 Nov 2013 13:11:28 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <CEC3F119-7746-4565-8E89-C2CF0F70E133@colorremedies.com>
References: <52686BB2.2030004@gmail.com>
	<6A6B73A8-6CEB-4228-9AE0-9491B84307B1@colorremedies.com>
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
X-List-Received-Date: Sun, 17 Nov 2013 20:11:48 -0000


On Oct 23, 2013, at 7:58 PM, Chris Murphy <lists@colorremedies.com> =
wrote:

>=20
> On Oct 23, 2013, at 6:37 PM, FireIcer <f1r31c3r@gmail.com> wrote:
>=20
>> I am looking at the impact in general with changing the grub-mkconfig
>> scan not to pickup and update the grub.cfg with the UUID code but the
>> PARTUUID code instead.
>=20
> grub doesn't require volume UUID, this is something that the kernel =
wants because that's the only reliably present UUID of some kind since =
MBRs don't have UUIDs. So yes, it's probably marginally more reliable to =
use the GPT UniquePartitionGUID: a.) there are two copies, checksummed; =
b.) they're unlikely to change until repartitioning occurs, whereas file =
system UUID changes if the file system is recreated on an existing =
partition.

FWIW, the volume UUID is probably more reliable than partition UUID. =
Here's an example. I just resized a file system, and after that, I have =
to change the partition size also. But the tools don't seem to allow =
changing only the end sector value, I have to delete the partition entry =
then create a new one. When I create the new partition entry, I've =
created a new partition UUID. So if I were depending on partition UUID =
to be stable, and used that instead of volume ID, I'd likely have an =
unbootable system.


Chris Murphy


