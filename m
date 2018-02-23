Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1epE8V-000207-LQ
	for mharc-grub-devel@gnu.org; Fri, 23 Feb 2018 09:15:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50930)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1epE8T-0001zr-Bx
	for grub-devel@gnu.org; Fri, 23 Feb 2018 09:15:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1epE8O-00032j-Mc
	for grub-devel@gnu.org; Fri, 23 Feb 2018 09:15:41 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:49804)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1epE8O-00030y-9q
	for grub-devel@gnu.org; Fri, 23 Feb 2018 09:15:36 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1828669AbeBWOPd (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 23 Feb 2018 15:15:33 +0100
Date: Fri, 23 Feb 2018 15:15:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Peter Jones <pjones@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 1/7] aout.h: Fix missing include.
Message-ID: <20180223141533.GA29566@router-fw-old.local.net-space.pl>
References: <20180221201833.prjf4yvfldjltptp@redhat.com>
	<20180221202029.31419-1-pjones@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180221202029.31419-1-pjones@redhat.com>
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
X-List-Received-Date: Fri, 23 Feb 2018 14:15:42 -0000

On Wed, Feb 21, 2018 at 03:20:23PM -0500, Peter Jones wrote:
> grub_aout_load() has a grub_file_t parameter, and depending on what order
> includes land in, it's sometimes not defined.  This patch explicitly adds
> file.h to aout.h so that it will always be defined.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

