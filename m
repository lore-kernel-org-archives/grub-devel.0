Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0Wgs-0007YW-IS
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 05:41:38 -0400
Received: from [140.186.70.92] (port=58030 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0Wgo-0007Y4-3F
	for grub-devel@gnu.org; Tue, 28 Sep 2010 05:41:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0Wgm-0006WX-Qy
	for grub-devel@gnu.org; Tue, 28 Sep 2010 05:41:33 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:37580)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0Wgm-0006W4-Ku
	for grub-devel@gnu.org; Tue, 28 Sep 2010 05:41:32 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0Wgk-0005X4-LP
	for grub-devel@gnu.org; Tue, 28 Sep 2010 09:41:30 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1P0Wgj-0006ke-00; Tue, 28 Sep 2010 10:41:29 +0100
Date: Tue, 28 Sep 2010 10:41:29 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100928094129.GO21862@riva.ucam.org>
References: <20100923221923.GA21862@riva.ucam.org>
	<20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>
	<E1Oz8yL-0005zn-29@fencepost.gnu.org>
	<AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>
	<197110.28172.qm@web113213.mail.gq1.yahoo.com>
	<20100928080423.GN21862@riva.ucam.org>
	<897967.51633.qm@web113214.mail.gq1.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <897967.51633.qm@web113214.mail.gq1.yahoo.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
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
X-List-Received-Date: Tue, 28 Sep 2010 09:41:35 -0000

On Tue, Sep 28, 2010 at 02:10:20AM -0700, Bogdan wrote:
> >  * The BIOS can often only read from relatively near the start of the
> >    disk, and core.img must be readable by the BIOS.  If some other
> >    operating system is already installed - the common dual-boot case,
> >    and the case where this problem is overwhelmingly most likely to
> >    matter - it's likely to occupy a large stretch of partitioned space
> >    right after the boot track.
> 
> Are you talking about the conventional INT 13h interface?

Yes, which is the only thing that will fit into the boot sector which
needs to read everything else.

> >  * The MBR format has so many irritating restrictions on primary
> >    partitions that the more partitions an operating system needs to
> >    create by default, the more stress we put on partitioning
> >    algorithms.  (Most people don't notice any of this until they try to
> >    install on a machine whose OEM helpfully created three or four
> >    primary partitions already.)
> 
> Only one of the 4 primary partitions can be active. So, turn whatever is not 
> needed into an extended partition. What tools with this screw over? Or, are we 
> talking about OSes that don't support extended partitions here?

It rather depends on the pattern of free space that's available;
consider for example the case where there's already a logical partition
but there is another primary partition between it and the space you
actually want to use.  The precise details are off-topic for this list,
though.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

