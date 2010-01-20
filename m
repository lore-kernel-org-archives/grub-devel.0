Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXiRe-0001li-QO
	for mharc-grub-devel@gnu.org; Wed, 20 Jan 2010 16:50:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXiRc-0001j7-Ej
	for grub-devel@gnu.org; Wed, 20 Jan 2010 16:50:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXiRb-0001iF-9F
	for grub-devel@gnu.org; Wed, 20 Jan 2010 16:50:31 -0500
Received: from [199.232.76.173] (port=59182 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXiRb-0001i6-5a
	for grub-devel@gnu.org; Wed, 20 Jan 2010 16:50:31 -0500
Received: from stallman.rootnode.net ([89.248.165.10]:48986)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <szymon@janc.net.pl>) id 1NXiRa-00012Z-Mn
	for grub-devel@gnu.org; Wed, 20 Jan 2010 16:50:30 -0500
Received: from athlon.localnet (chello087207144242.chello.pl [87.207.144.242])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by stallman.rootnode.net (Exchange) with ESMTP id 2E9DE5FE28
	for <grub-devel@gnu.org>; Wed, 20 Jan 2010 22:50:07 +0100 (CET)
From: Szymon Janc <szymon@janc.net.pl>
To: grub-devel@gnu.org
Date: Wed, 20 Jan 2010 22:50:25 +0100
User-Agent: KMail/1.12.4 (Linux/2.6.32-trunk-686; KDE/4.3.4; i686; ; )
References: <201001182117.41329.szymon@janc.net.pl>
	<20100118205508.GX5847@riva.ucam.org>
In-Reply-To: <20100118205508.GX5847@riva.ucam.org>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <201001202250.25774.szymon@janc.net.pl>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] make 'sleep --interruptible 0' interruptible
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 20 Jan 2010 21:50:32 -0000


> On the PC architecture, you can't check for Escape without having some
> kind of delay.  Only modifier keys can be checked instantaneously.
> 
> http://bazaar.launchpad.net/~ubuntu-core-dev/ubuntu/lucid/grub2/lucid/annot
> ate/head%3A/debian/patches/951_sleep_shift.diff has an alternative patch
>  which may be helpful, and links to previous discussions.

Hmm now I see that this trivial case is no so trivial at all. Yet it would be 
nice to have unified sollution for GRUB_HIDDEN_TIMEOUT.

Maybe extra command especially for user interactivity? It would combine 
functionality of sleep and keystatus without need to worry about restrictions 
mentioned in previous discussion.
I know that this is somewhat redundant but it looks like it would be very hard 
for 'clean' solution.

-- 
Szymon K. Janc
szymon@janc.net.pl // GG: 1383435


