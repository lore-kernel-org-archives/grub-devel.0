Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fO1Ty-0001ia-Cm
	for mharc-grub-devel@gnu.org; Wed, 30 May 2018 09:49:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53949)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fO1Tr-0001g7-Tb
	for grub-devel@gnu.org; Wed, 30 May 2018 09:49:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fO1Tn-0000Zj-27
	for grub-devel@gnu.org; Wed, 30 May 2018 09:49:35 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:43225)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fO1Tm-0000VV-Mu
	for grub-devel@gnu.org; Wed, 30 May 2018 09:49:30 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1841792AbeE3Nt2 (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 30 May 2018 15:49:28 +0200
Date: Wed, 30 May 2018 15:49:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: mrmazda@stanis.net
Cc: grub-devel@gnu.org
Subject: Re: online doc currency?
Message-ID: <20180530134928.GJ27874@router-fw-old.local.net-space.pl>
References: <fb4798cf-aa4d-9538-b84b-da1cf4e76791@stanis.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fb4798cf-aa4d-9538-b84b-da1cf4e76791@stanis.net>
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
X-List-Received-Date: Wed, 30 May 2018 13:49:40 -0000

On Mon, May 21, 2018 at 01:26:25AM -0400, Felix Miata wrote:
> https://www.gnu.org/software/grub/manual/grub/html_node/Command_002dline-and-menu-entry-commands.html
> shows only a small fraction of what I see at a grub> prompt, where there are 19
> items starting with the string "net_" alone. Is there a more up-to-date list
> online somewhere else?
>
> The reason I ask, is because at a grub> prompt, only a small fraction of
> commands listed by the help command can be seen, starting with net_add_route and
> ending with zfskey. Is there a way at a grub> prompt to get at the rest of the
> help listing?

I think that "pager=1" at GRUB prompt should help.

Daniel

