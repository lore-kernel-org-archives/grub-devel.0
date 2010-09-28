Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0YgL-0007KZ-JG
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 07:49:13 -0400
Received: from [140.186.70.92] (port=44632 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0YgH-0007Ir-My
	for grub-devel@gnu.org; Tue, 28 Sep 2010 07:49:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0YgG-0007mG-Cg
	for grub-devel@gnu.org; Tue, 28 Sep 2010 07:49:09 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:47866)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0YgG-0007lx-79
	for grub-devel@gnu.org; Tue, 28 Sep 2010 07:49:08 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0YgE-0006DG-CG
	for grub-devel@gnu.org; Tue, 28 Sep 2010 11:49:06 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1P0YgD-0007Yk-00; Tue, 28 Sep 2010 12:49:05 +0100
Date: Tue, 28 Sep 2010 12:49:04 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100928114904.GQ21862@riva.ucam.org>
References: <20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>
	<E1Oz8yL-0005zn-29@fencepost.gnu.org>
	<AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>
	<197110.28172.qm@web113213.mail.gq1.yahoo.com>
	<20100928080423.GN21862@riva.ucam.org>
	<897967.51633.qm@web113214.mail.gq1.yahoo.com>
	<20100928094129.GO21862@riva.ucam.org>
	<850483.40307.qm@web113207.mail.gq1.yahoo.com>
	<20100928102556.GP21862@riva.ucam.org>
	<682000.8639.qm@web113214.mail.gq1.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <682000.8639.qm@web113214.mail.gq1.yahoo.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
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
X-List-Received-Date: Tue, 28 Sep 2010 11:49:11 -0000

On Tue, Sep 28, 2010 at 03:40:34AM -0700, Bogdan wrote:
> > Moving partitions in an OS installer as a prerequisite for actually
> > working properly (which is a large part of what I care about given my
> > work on Debian and Ubuntu) is far too unsafe, especially if the size of
> > the partition exceeds half the size of the disk, as it often will.
> 
> Unfortunately, it's the only solution I can think of at the present time. GRUB 
> can't interpret all file systems and having a data base of all applications that 
> mess with the boot track is even worse IMO.

Well, as a developer of an OS installer I can tell you that it's
certainly not workable for us.  Sorry.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

