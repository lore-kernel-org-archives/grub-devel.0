Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1essZ1-0002Q8-Nn
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2018 11:02:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49103)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1essYz-0002Os-Te
	for grub-devel@gnu.org; Mon, 05 Mar 2018 11:02:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1essYu-0003UE-HR
	for grub-devel@gnu.org; Mon, 05 Mar 2018 11:02:09 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:38585)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1essYu-0003Qm-33
	for grub-devel@gnu.org; Mon, 05 Mar 2018 11:02:04 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1830211AbeCEQB5 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 5 Mar 2018 17:01:57 +0100
Date: Mon, 5 Mar 2018 17:01:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: dann.frazier@canonical.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Revert "Keep the native terminal active when enabling
	gfxterm"
Message-ID: <20180305160157.GA27749@router-fw-old.local.net-space.pl>
References: <20180302170219.GA12793@xps13.dannf>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180302170219.GA12793@xps13.dannf>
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
X-List-Received-Date: Mon, 05 Mar 2018 16:02:10 -0000

On Fri, Mar 02, 2018 at 10:02:19AM -0700, dann frazier wrote:
> This can cause an issue where GRUB is trying to display both a text and
> graphical menu on the display at the same time, resulting in a flickering
> effect when e.g. scrolling quickly through a menu (LP: #1752767).
>
> Revert for now while we look for a better solution for the original issue.
>
> This reverts commit 52ef7b23f528ce844716661d586497a177e80d5b.

Reverted. Please CC me next time.

Daniel

