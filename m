Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1edxGK-0006Kd-L2
	for mharc-grub-devel@gnu.org; Tue, 23 Jan 2018 07:01:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57598)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1edxGC-0006I0-Us
	for grub-devel@gnu.org; Tue, 23 Jan 2018 07:01:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1edxG7-0007PG-BE
	for grub-devel@gnu.org; Tue, 23 Jan 2018 07:01:05 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:41638)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1edxG7-0007OS-00
	for grub-devel@gnu.org; Tue, 23 Jan 2018 07:00:59 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1824251AbeAWMA4 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 23 Jan 2018 13:00:56 +0100
Date: Tue, 23 Jan 2018 13:00:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Fritsch <sf@sfritsch.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>, daniel.kiper@oracle.com
Subject: Re: [PATCH] ahci: Improve error handling
Message-ID: <20180123120056.GB6684@router-fw-old.local.net-space.pl>
References: <alpine.DEB.2.11.1801191411230.3232@manul.sfritsch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <alpine.DEB.2.11.1801191411230.3232@manul.sfritsch.de>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Tue, 23 Jan 2018 12:01:10 -0000

On Fri, Jan 19, 2018 at 02:13:29PM +0100, Stefan Fritsch wrote:
> From: Stefan Fritsch <fritsch@genua.de>
>
> Check the error bits in the interrupt status register. According to the
> AHCI 1.2 spec, "Interrupt sources that are disabled (?0?) are still
> reflected in the status registers.", so this should work even though
> grub uses polling
>
> This fixes the following problem on a Fujitsu E744 laptop:
>
> Sometimes there is a very long delay (up to several minutes) when
> booting from hard disk. It seems accessing the DVD drive (which has no
> disk inserted) sometimes fails with some errors, which leads to each
> access being stalled until the 20s timeout triggers. This seems to
> happen when grub is trying to read filesystem/partition data.
>
> The problem is that the command_issue bit that is checked in the loop is
> only reset if the "HBA receives a FIS which clears the BSY, DRQ, and ERR
> bits for the command", but the ERR bit is never cleared. Therefore
> command_issue is never reset and grub waits for the timeout.
>
> The relevant bit in our case is the Task File Error Status (TFES), which
> is equivalent to the ERR bit 0 in tfd. But this patch also checks
> the other error bits except for the "Interface non-fatal error status"
> bit.
>
> Signed-off-by: Stefan Fritsch <fritsch@genua.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will apply this by the end of this week.

Daniel

