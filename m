Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1daiyJ-0004RH-1m
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2017 09:36:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44189)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1daiyG-0004PO-WD
	for grub-devel@gnu.org; Thu, 27 Jul 2017 09:36:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1daiyD-0007vS-0F
	for grub-devel@gnu.org; Thu, 27 Jul 2017 09:36:57 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:45094)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1daiyC-0007ro-JB
	for grub-devel@gnu.org; Thu, 27 Jul 2017 09:36:52 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1799298AbdG0Nga (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 27 Jul 2017 15:36:30 +0200
Date: Thu, 27 Jul 2017 15:36:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org, hschweizer@gmx.net
Subject: Re: [PATCH] workaround for multi-device probing in grub-mkconfig
Message-ID: <20170727133630.GA25491@router-fw-old.local.net-space.pl>
References: <CAOfGOYyxP-DFP=R7siCqc69fE0c4+UuSD2x5P0pwA-iP3+_LUA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOfGOYyxP-DFP=R7siCqc69fE0c4+UuSD2x5P0pwA-iP3+_LUA@mail.gmail.com>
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
X-List-Received-Date: Thu, 27 Jul 2017 13:36:58 -0000

On Sun, Jul 09, 2017 at 05:29:26PM +0200, Hannes Schweizer wrote:
> upstream bug: https://savannah.gnu.org/bugs/?48228
> Gentoo bug: https://bugs.gentoo.org/show_bug.cgi?id=581904

Thanks for providing the patch and listing bug ids. Though I would like to
ask you to add full issue and fix description in the commit message.

Daniel

