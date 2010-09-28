Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0VB1-0008Ut-EM
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 04:04:39 -0400
Received: from [140.186.70.92] (port=33221 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0VAy-0008Uj-MS
	for grub-devel@gnu.org; Tue, 28 Sep 2010 04:04:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0VAx-0001Sh-6f
	for grub-devel@gnu.org; Tue, 28 Sep 2010 04:04:36 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:51592)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0VAx-0001SS-14
	for grub-devel@gnu.org; Tue, 28 Sep 2010 04:04:35 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0VAv-0000ku-2H
	for grub-devel@gnu.org; Tue, 28 Sep 2010 08:04:33 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1P0VAm-0005zV-00; Tue, 28 Sep 2010 09:04:24 +0100
Date: Tue, 28 Sep 2010 09:04:23 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100928080423.GN21862@riva.ucam.org>
References: <20100923221923.GA21862@riva.ucam.org>
	<20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>
	<E1Oz8yL-0005zn-29@fencepost.gnu.org>
	<AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>
	<197110.28172.qm@web113213.mail.gq1.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <197110.28172.qm@web113213.mail.gq1.yahoo.com>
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
X-List-Received-Date: Tue, 28 Sep 2010 08:04:37 -0000

On Mon, Sep 27, 2010 at 09:55:17PM -0700, Bogdan wrote:
> Another potential solution that I have not seen proposed - GRUB could create its 
> own partition in order to reserve space.

We do this - well, we expect that the user or the OS installer does this
- on GPT, as it's obviously the right and proper thing to do there.  On
MBR, it's unfortunately mostly impractical for a couple of reasons (the
first is the most important, though the second does come back to bite
you):

  * The BIOS can often only read from relatively near the start of the
    disk, and core.img must be readable by the BIOS.  If some other
    operating system is already installed - the common dual-boot case,
    and the case where this problem is overwhelmingly most likely to
    matter - it's likely to occupy a large stretch of partitioned space
    right after the boot track.

  * The MBR format has so many irritating restrictions on primary
    partitions that the more partitions an operating system needs to
    create by default, the more stress we put on partitioning
    algorithms.  (Most people don't notice any of this until they try to
    install on a machine whose OEM helpfully created three or four
    primary partitions already.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

