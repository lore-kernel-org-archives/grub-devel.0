Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0csz-00046v-Os
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 12:18:33 -0400
Received: from [140.186.70.92] (port=51340 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0csw-00042t-DF
	for grub-devel@gnu.org; Tue, 28 Sep 2010 12:18:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0csg-0000zN-CR
	for grub-devel@gnu.org; Tue, 28 Sep 2010 12:18:30 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:37443)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0csg-0000yx-6i
	for grub-devel@gnu.org; Tue, 28 Sep 2010 12:18:14 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1P0cse-0004JU-B7; Tue, 28 Sep 2010 16:18:12 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1P0csd-0001fO-00; Tue, 28 Sep 2010 17:18:11 +0100
Date: Tue, 28 Sep 2010 17:18:11 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: Phillip Susi <psusi@cfl.rr.com>
Message-ID: <20100928161811.GU21862@riva.ucam.org>
References: <20100923221923.GA21862@riva.ucam.org>
	<20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>
	<E1Oz8yL-0005zn-29@fencepost.gnu.org>
	<AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>
	<197110.28172.qm@web113213.mail.gq1.yahoo.com>
	<20100928080423.GN21862@riva.ucam.org>
	<4CA20C5D.1080302@cfl.rr.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4CA20C5D.1080302@cfl.rr.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 28 Sep 2010 16:18:32 -0000

On Tue, Sep 28, 2010 at 11:40:13AM -0400, Phillip Susi wrote:
> On 9/28/2010 4:04 AM, Colin Watson wrote:
> >   * The BIOS can often only read from relatively near the start of the
> >     disk, and core.img must be readable by the BIOS.  If some other
> >     operating system is already installed - the common dual-boot case,
> >     and the case where this problem is overwhelmingly most likely to
> >     matter - it's likely to occupy a large stretch of partitioned space
> >     right after the boot track.
> 
> If int13 can't access the whole disk then it does not really matter
> where the grub core image is since it still has to use int13 to load the
> kernel.

This is not true.  GRUB has an ata module which can be built into
core.img if necessary to read data from parts of the disk the BIOS can't
read.  It's not really solid enough to use by default, but people do
occasionally report success with it.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

