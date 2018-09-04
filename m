Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fx93K-0004Zf-0e
	for mharc-grub-devel@gnu.org; Tue, 04 Sep 2018 06:59:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47795)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fx93G-0004YV-6Q
	for grub-devel@gnu.org; Tue, 04 Sep 2018 06:59:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fx93C-0006zE-Qp
	for grub-devel@gnu.org; Tue, 04 Sep 2018 06:59:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42926)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fx93C-0006yX-DT
	for grub-devel@gnu.org; Tue, 04 Sep 2018 06:59:14 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1864878AbeIDK6e (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 4 Sep 2018 12:58:34 +0200
Date: Tue, 4 Sep 2018 12:58:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Elliott Mitchell <ehem+grub@drgnwing.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-probe: Sort lists of enums and targets
Message-ID: <20180904105834.GE3271@router-fw-old.i.net-space.pl>
References: <20180831171520.na7jmu5a3e5wtesl@drgnwing.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180831171520.na7jmu5a3e5wtesl@drgnwing.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Tue, 04 Sep 2018 10:59:18 -0000

On Fri, Aug 31, 2018 at 10:15:20AM -0700, Elliott Mitchell wrote:
> This makes it distinctly easier to find things in these tables.  Both for
> humans trying to add entries, and for computers trying to find entries.

This patch does more then commit message says. So, please improve the
commit message and/or split the patch into logical parts.

Daniel

