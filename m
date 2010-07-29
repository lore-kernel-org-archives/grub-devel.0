Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeaDv-0007lN-Jh
	for mharc-grub-devel@gnu.org; Thu, 29 Jul 2010 17:01:03 -0400
Received: from [140.186.70.92] (port=36228 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeaDr-0007jj-LP
	for grub-devel@gnu.org; Thu, 29 Jul 2010 17:01:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <carles@pina.cat>) id 1OeaDq-00063i-3g
	for grub-devel@gnu.org; Thu, 29 Jul 2010 17:00:59 -0400
Received: from relay2-v.mail.gandi.net ([217.70.178.76]:36907
	helo=mrelay2-v.mgt.gandi.net) by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <carles@pina.cat>) id 1OeaDp-00063Q-SQ
	for grub-devel@gnu.org; Thu, 29 Jul 2010 17:00:58 -0400
X-Originating-IP: 217.70.178.38
Received: from mfilter4-v.gandi.net (mfilter4-v.gandi.net [217.70.178.38])
	by mrelay2-v.mgt.gandi.net (Postfix) with ESMTP id 21D26135E0
	for <grub-devel@gnu.org>; Thu, 29 Jul 2010 23:00:56 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at mfilter4-v.gandi.net
Received: from mrelay2-v.mgt.gandi.net ([217.70.178.76])
	by mfilter4-v.gandi.net (mfilter4-v.gandi.net [217.70.178.38])
	(amavisd-new, port 10024)
	with ESMTP id JVkNcpYubYg6 for <grub-devel@gnu.org>;
	Thu, 29 Jul 2010 23:00:54 +0200 (CEST)
X-Originating-IP: 80.32.81.197
Received: from mail.pina.cat (197.Red-80-32-81.staticIP.rima-tde.net
	[80.32.81.197]) (Authenticated sender: pina@pina.cat)
	by mrelay2-v.mgt.gandi.net (Postfix) with ESMTPSA id 08217135D8
	for <grub-devel@gnu.org>; Thu, 29 Jul 2010 23:00:54 +0200 (CEST)
Received: from pinux (cpc2-hari6-0-0-cust86.hari.cable.virginmedia.com
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id 927EB288F3004
	for <grub-devel@gnu.org>; Thu, 29 Jul 2010 23:00:52 +0200 (CEST)
Received: from pinux (localhost.localdomain [127.0.0.1])
	by pinux (Postfix) with ESMTP id B2E2D894F9B
	for <grub-devel@gnu.org>; Thu, 29 Jul 2010 22:00:51 +0100 (BST)
Received: by pinux (Postfix, from userid 1000)
	id 7798E894F9A; Thu, 29 Jul 2010 21:59:51 +0100 (BST)
Date: Thu, 29 Jul 2010 21:59:51 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100729205951.GC9780@pina.cat>
References: <20100723215344.GA11614@pina.cat> <20100723215958.GA12105@pina.cat>
	<4C504115.30104@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C504115.30104@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gnulib argp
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
X-List-Received-Date: Thu, 29 Jul 2010 21:01:01 -0000


Hi,

On Jul/28/2010, Vladimir '??-coder/phcoder' Serbinenko wrote:
> On 07/24/2010 12:59 AM, Carles Pina i Estany wrote:
> > Hello,
> >
> > Some time ago we talked about importing argp (to make it easier to add
> > gettext support for the --help strings):
> >
> > http://lists.gnu.org/archive/html/grub-devel/2010-03/msg00100.html
> >
> > I see that Vladimir imported gnulib argp module in revno 2282, so should
> > be ready to use in Grub.
> >
> > Colin showed an example:
> > http://lists.gnu.org/archive/html/grub-devel/2010-03/msg00109.html
> >
> > http://bazaar.launchpad.net/~cjwatson/man-db/trunk/annotate/head%3A/src/lexgrog_test.c
> >
> > Any other thoughts about that? I can implement it in some Grub utility
> > to see how it goes. Actually I thought that Vladimir did but I cannot
> > find it.
> >
> > Cheers,
> >
> >   
> http://lists.gnu.org/archive/html/grub-devel/2010-04/msg00025.html

ah yes, I saw that mail.

Does someone know about argp? I haven't used before, so I don't consider
myself with "familiar with argp".

-- 
Carles Pina i Estany
	http://pinux.info

