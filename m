Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeWRt-0002N3-7n
	for mharc-grub-devel@gnu.org; Thu, 29 Jul 2010 12:59:13 -0400
Received: from [140.186.70.92] (port=43380 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeWRq-0002GK-F7
	for grub-devel@gnu.org; Thu, 29 Jul 2010 12:59:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OeWRo-0007Ir-HI
	for grub-devel@gnu.org; Thu, 29 Jul 2010 12:59:09 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:34733)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OeWRo-0007Ig-Du
	for grub-devel@gnu.org; Thu, 29 Jul 2010 12:59:08 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 1A941C4AD;
	Thu, 29 Jul 2010 12:59:08 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 0E28CCB97; Thu, 29 Jul 2010 12:59:08 -0400 (EDT)
Date: Thu, 29 Jul 2010 12:59:08 -0400
To: David Miller <davem@davemloft.net>
Message-ID: <20100729165908.GR2632@caffeine.csclub.uwaterloo.ca>
References: <4C511DF0.3080306@gmail.com>
	<20100729153641.GO2632@caffeine.csclub.uwaterloo.ca>
	<4C51A4FE.9000902@gmail.com>
	<20100729.095218.193708627.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100729.095218.193708627.davem@davemloft.net>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org, lsorense@csclub.uwaterloo.ca, nazard.michi@gmail.com
Subject: Re: Fallback to scanning OF tree if no devaliases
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
X-List-Received-Date: Thu, 29 Jul 2010 16:59:11 -0000

On Thu, Jul 29, 2010 at 09:52:18AM -0700, David Miller wrote:
> From: Doug Nazar <nazard.michi@gmail.com>
> Date: Thu, 29 Jul 2010 11:57:50 -0400
> 
> > How common is it not to have nvalias's? Is that usual operating
> > procedure?
> 
> FWIW, I've never seen this on a sparc64 system, ever.

So the sparc does not have devaliases by default and people don't
normally use them, or the sparc (like the powermac) automatically
creates useful devalises?

-- 
Len Sorensen

