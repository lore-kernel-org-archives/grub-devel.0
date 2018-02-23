Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1epEUQ-0004a3-HN
	for mharc-grub-devel@gnu.org; Fri, 23 Feb 2018 09:38:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57556)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1epEUO-0004Yx-RY
	for grub-devel@gnu.org; Fri, 23 Feb 2018 09:38:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1epEUK-00052v-SA
	for grub-devel@gnu.org; Fri, 23 Feb 2018 09:38:20 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:49881)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1epEUK-0004xY-F9
	for grub-devel@gnu.org; Fri, 23 Feb 2018 09:38:16 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1828697AbeBWOiM (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 23 Feb 2018 15:38:12 +0100
Date: Fri, 23 Feb 2018 15:38:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Peter Jones <pjones@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 4/7] mkimage: make locate_sections() set up vaddresses
	as well.
Message-ID: <20180223143812.GD29566@router-fw-old.local.net-space.pl>
References: <20180221201833.prjf4yvfldjltptp@redhat.com>
	<20180221202029.31419-1-pjones@redhat.com>
	<20180221202029.31419-4-pjones@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180221202029.31419-4-pjones@redhat.com>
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
X-List-Received-Date: Fri, 23 Feb 2018 14:38:21 -0000

On Wed, Feb 21, 2018 at 03:20:26PM -0500, Peter Jones wrote:
> This puts both kinds of address initialization at the same place, and also lets
> us iterate through the section list one time fewer.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

