Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0Wq5-0002U7-2g
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 05:51:09 -0400
Received: from [140.186.70.92] (port=41475 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0Wq0-0002TA-Se
	for grub-devel@gnu.org; Tue, 28 Sep 2010 05:51:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1P0Wpz-00086X-53
	for grub-devel@gnu.org; Tue, 28 Sep 2010 05:51:04 -0400
Received: from web113207.mail.gq1.yahoo.com ([98.136.164.160]:25500)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1P0Wpy-00086P-Rt
	for grub-devel@gnu.org; Tue, 28 Sep 2010 05:51:03 -0400
Received: (qmail 41091 invoked by uid 60001); 28 Sep 2010 09:51:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1285667461; bh=FgWvB+OiALiTfe52pmRGSo/MJBYg+I5rV9J09ZoFsgM=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=3w3zrEugsvbk8p4FEMWsXpm9HzbB4TzdOZyEG9ifiljYvxkxNK0o4bdsbyo6XH6tQaPV9ngq7gsgKSQG7GQF/BRpv/JV+emez3GGf+UC/KsX+NeI1PwLKlQGhnRZOZof/kHbvx+GBGL54cRTOz00ZqI10TdQPAiW4jFsy3wz+zk=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=Q2MvgVFoOG55vLgHwMT7i+SQl2b1NhP1HbuPes9BzifXYq2Tfjjxsd9G4Mu+XCXSPgPm7TVsEp2aj6nz71OkVmvSqM4paUYNte3IMrcvA/NwxoVfp2O+hipUyYQnMV2EFNqEgz4/iQs90QsatjoZOEfBqBVFKeBVA9UxuOZZ+CE=;
Message-ID: <850483.40307.qm@web113207.mail.gq1.yahoo.com>
X-YMail-OSG: uiGYJckVM1m.WanjBjCwbIHVOGGQDeYDy51ao3GDvPAG1pQ
	zkqug_umHa7mNap12CMD_pP2uhI03hvxQo8JQftJs0gLc1S_Q3_5.HDHQMH7
	ofDhkLeRj8DLuDHnkwGV0243YN0eWxOAEsfJ3FnIxL3XKXd7uemOo3oickwu
	uUzjrcVzCrxhqWtIPgfVjuOimX3cQQq2JfrEV5ScC2EczW1a0Xh.LMHnwxLL
	Rp9qtkmpK7rf8Yg1l01PAyLxGJFcvl.A-
Received: from [86.123.128.64] by web113207.mail.gq1.yahoo.com via HTTP;
	Tue, 28 Sep 2010 02:51:01 PDT
X-Mailer: YahooMailRC/497 YahooMailWebService/0.8.105.279950
References: <20100923221923.GA21862@riva.ucam.org>
	<20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>
	<E1Oz8yL-0005zn-29@fencepost.gnu.org>
	<AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>
	<197110.28172.qm@web113213.mail.gq1.yahoo.com>
	<20100928080423.GN21862@riva.ucam.org>
	<897967.51633.qm@web113214.mail.gq1.yahoo.com>
	<20100928094129.GO21862@riva.ucam.org>
Date: Tue, 28 Sep 2010 02:51:01 -0700 (PDT)
From: Bogdan <love4boobies@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100928094129.GO21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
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
X-List-Received-Date: Tue, 28 Sep 2010 09:51:06 -0000

> On Tue, Sep 28, 2010 at 02:10:20AM -0700, Bogdan wrote:

> > >  * The BIOS can often only read from relatively near the start of the
> > >    disk, and core.img must be readable by the BIOS.  If some other
> > >    operating system is already installed - the common dual-boot case,
> > >    and the case where this problem is overwhelmingly most likely to
> > >    matter - it's likely to occupy a large stretch of partitioned space
> > >    right after the boot track.
> > 
> > Are you talking about the conventional INT 13h interface?
>
> Yes, which is the only thing that will fit into the boot sector which
> needs to read everything else.

I disagree. You have more than enough space for both EDD and conventional INT 
13h. If you're thinking about something like ATA/ATAPI, sure, that's just crazy. 
Then, you chainload the boot sector of the GRUB partition and that does all the 
work that's necessary. If, for whatever reason, EDD is not available, the only 
sane thing to do is to move all partitions to the end of the disk and have the 
GRUB partition first (yes, I'm aware that's slow but at least it's sane).

> > >  * The MBR format has so many irritating restrictions on primary
> > >    partitions that the more partitions an operating system needs to
> > >    create by default, the more stress we put on partitioning
> > >    algorithms.  (Most people don't notice any of this until they try to
> > >    install on a machine whose OEM helpfully created three or four
> > >    primary partitions already.)
> > 
> > Only one of the 4 primary partitions can be active. So, turn whatever is not 

> > needed into an extended partition. What tools with this screw over? Or, are 
>we 
>
> > talking about OSes that don't support extended partitions here?
>
> It rather depends on the pattern of free space that's available;
> consider for example the case where there's already a logical partition
> but there is another primary partition between it and the space you
> actually want to use.  The precise details are off-topic for this list,
> though.

Here too, you can just move partitions around a bit (the same comment as above 
applies).

I can't see why not since the precise details influence the design of GRUB. 
However, if there's a better place for this, I will happily talk about this 
there.

Cheers,
Bogdan



      

