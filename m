Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dzs3L-0002qo-6F
	for mharc-grub-devel@gnu.org; Wed, 04 Oct 2017 18:22:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37441)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paubert@iram.es>) id 1dzobJ-0007m7-A6
	for grub-devel@gnu.org; Wed, 04 Oct 2017 14:40:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paubert@iram.es>) id 1dzobF-00088L-5L
	for grub-devel@gnu.org; Wed, 04 Oct 2017 14:40:57 -0400
Received: from ci-l1mail2-out05a.puc.rediris.es ([2001:720:418:ca02::23]:61610
	helo=cica-lavadora-l1mail2.puc.rediris.es)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <paubert@iram.es>) id 1dzobE-0007pC-Nj
	for grub-devel@gnu.org; Wed, 04 Oct 2017 14:40:53 -0400
X-IPAS-Result: =?us-ascii?q?A2A+AAB5I9VZly0YzoJcGQEBAQEBAQEBAQEBBwEBAQEBhS+?=
	=?us-ascii?q?PNI5+gXaYPgqFOwKEW1cBAgEBAQEBAhMBAQEBAQgWBleFGQECAzo/EAsYCSUPS?=
	=?us-ascii?q?AaKQgGoQos2AQEBAQYBAQEBAQEigy2CAoM7gyiKeAWhMpRYkxaVVIE3AoFlMiE?=
	=?us-ascii?q?IMoVgAxAMgWmKOAEBAQ?=
X-IronPort-AV: E=Sophos;i="5.42,478,1500933600"; d="scan'208";a="121813714"
Received: from mta-out03.sim.rediris.es ([130.206.24.45])
	by smtpout.puc.rediris.es with ESMTP/TLS/DHE-RSA-AES256-GCM-SHA384;
	04 Oct 2017 20:10:47 +0200
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mta-out03.sim.rediris.es (Postfix) with ESMTP id D881699D4D;
	Wed,  4 Oct 2017 20:10:45 +0200 (CEST)
Received: from mta-out03.sim.rediris.es ([127.0.0.1])
	by localhost (mta-out03.sim.rediris.es [127.0.0.1]) (amavisd-new,
	port 10032)
	with ESMTP id Ud75B2ChmJd4; Wed,  4 Oct 2017 20:10:45 +0200 (CEST)
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mta-out03.sim.rediris.es (Postfix) with ESMTP id 9397699D7E;
	Wed,  4 Oct 2017 20:10:45 +0200 (CEST)
X-Virus-Scanned: amavisd-new at 
Received: from mta-out03.sim.rediris.es ([127.0.0.1])
	by localhost (mta-out03.sim.rediris.es [127.0.0.1]) (amavisd-new,
	port 10026)
	with ESMTP id R7y6qbDMY36S; Wed,  4 Oct 2017 20:10:45 +0200 (CEST)
Received: from lt-gp.iram.es (unknown [150.214.224.87])
	by mta-out03.sim.rediris.es (Postfix) with ESMTPA id 22E0D99D4D;
	Wed,  4 Oct 2017 20:10:45 +0200 (CEST)
Date: Wed, 4 Oct 2017 20:10:41 +0200
From: Gabriel Paubert <paubert@iram.es>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>,
	Frank Scheiner <frank.scheiner@web.de>, grub-devel@gnu.org,
	"debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
Subject: Re: Maturity of GRUB on powerpc/ppc64?
Message-ID: <20171004181041.4qhyri7hzlvhri6y@lt-gp.iram.es>
References: <d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
	<7c1e733c-e054-c30b-53de-97de9cf070c8@web.de>
	<b80d282d-ee61-53f7-48b2-4923db201c7e@physik.fu-berlin.de>
	<50dba79c-670a-25fb-3c62-764557384428@web.de>
	<98c75f8c-b825-4c1e-6c3f-012b98186b90@physik.fu-berlin.de>
	<25ebb223-0db4-c8a1-5e2e-3186b2a54338@physik.fu-berlin.de>
	<02fecbaa-bfd4-bd86-3610-5c1506702444@web.de>
	<6ce73d98-33fc-1cb9-e9ff-1d7f3b77a0a7@physik.fu-berlin.de>
	<20171004162315.rkv36tpe46zznaoo@csclub.uwaterloo.ca>
	<5643489a-d5d7-e508-c7a3-5a85deb4dbf1@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5643489a-d5d7-e508-c7a3-5a85deb4dbf1@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2001:720:418:ca02::23
X-Mailman-Approved-At: Wed, 04 Oct 2017 18:22:05 -0400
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
X-List-Received-Date: Wed, 04 Oct 2017 18:40:58 -0000

On Wed, Oct 04, 2017 at 06:36:33PM +0200, John Paul Adrian Glaubitz wrote:
> On 10/04/2017 06:23 PM, Lennart Sorensen wrote:
> > It is not a flag, it is a partition type.  PPC PReP Boot is partition
> > type 0x41.  Similar to how Linux is type 0x83 and Linux swap is type 0x82.
> > 
> > I don't remember if it wants the boot flag set on it or not.
> 
> Are you sure? The parted manual seems to say otherwise:

Of what? That it is partition type 0x41, 100%.

sudo fdisk -l (trimmed) on my machine:


Disk /dev/sdb: 931.5 GiB, 1000204886016 bytes, 1953525168 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: dos
Disk identifier: 0x75609d99

Device     Boot      Start        End    Sectors   Size Id Type
/dev/sdb1  *          2048      18431      16384     8M 41 PPC PReP Boot
/dev/sdb2            18432   40978431   40960000  19.5G fd Linux raid autodetect
/dev/sdb3         40978432 1925138431 1884160000 898.4G fd Linux raid autodetect
/dev/sdb4       1925138432 1953523711   28385280  13.5G 82 Linux swap / Solaris


Disk /dev/sda: 931.5 GiB, 1000204886016 bytes, 1953525168 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: dos
Disk identifier: 0x1aa95e8f

Device     Boot      Start        End    Sectors   Size Id Type
/dev/sda1  *          2048      18431      16384     8M 41 PPC PReP Boot
/dev/sda2            18432   40978431   40960000  19.5G fd Linux raid autodetect
/dev/sda3         40978432 1925138431 1884160000 898.4G fd Linux raid autodetect
/dev/sda4       1925138432 1953523711   28385280  13.5G 82 Linux swap / Solaris

(Both disks are in a RAID1 setup). 

I believe it needs the boot flag, but some firmwares might decide to not
care about it.

	Gabriel

