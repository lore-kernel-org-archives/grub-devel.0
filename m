Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bIsJQ-0000Pe-5F
	for mharc-grub-devel@gnu.org; Fri, 01 Jul 2016 02:52:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59981)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1bIsJO-0000Ns-As
	for grub-devel@gnu.org; Fri, 01 Jul 2016 02:52:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1bIsJJ-0006wj-Ap
	for grub-devel@gnu.org; Fri, 01 Jul 2016 02:52:26 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:38972)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1bIsJI-0006vg-Vf
	for grub-devel@gnu.org; Fri, 01 Jul 2016 02:52:21 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1548528AbcGAGwL (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 1 Jul 2016 08:52:11 +0200
Date: Fri, 1 Jul 2016 08:52:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Eric Snowberg <eric.snowberg@oracle.com>, daniel.kiper@oracle.com
Subject: Re: [PATCH 00/15] Add missing SPARC support
Message-ID: <20160701065211.GA920@router-fw-old.local.net-space.pl>
References: <cover.1467232724.git.eric.snowberg@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1467232724.git.eric.snowberg@oracle.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Fri, 01 Jul 2016 06:52:27 -0000

On Wed, Jun 29, 2016 at 02:43:13PM -0700, Eric Snowberg wrote:
> First set of patches to add sun4v SPARC support to grub.
>
> Major additions include:
>
> * Properly scan for both SAS and SCSI disks
> * Increasing boot performance
> * GPT support
> * NVMe support
> * Various bug fixes
>
> Before this patch, there isn???t a single SAS HBA that was enumerated correctly
> on SPARC. I went back 10 years and believe I have added every HBA with OF
> support.
>
> Without these patches, on larger systems, it took 15+ minutes to get
> to the grub menu.  Now it takes about a second.
>
> This code has been tested on T1, T2, T4, T5, and T7 hardware.

I will take a look at it in week or two.

Next time please CC me directly too.

Daniel

