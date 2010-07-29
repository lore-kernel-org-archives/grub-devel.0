Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeWRf-0002K0-Fe
	for mharc-grub-devel@gnu.org; Thu, 29 Jul 2010 12:58:59 -0400
Received: from [140.186.70.92] (port=43380 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeWRP-0002GK-2Y
	for grub-devel@gnu.org; Thu, 29 Jul 2010 12:58:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OeWRD-0007CT-Kj
	for grub-devel@gnu.org; Thu, 29 Jul 2010 12:58:32 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:41536)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OeWRD-000713-Ia
	for grub-devel@gnu.org; Thu, 29 Jul 2010 12:58:31 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 16AA6C4AD;
	Thu, 29 Jul 2010 12:57:24 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 086C9C9B1; Thu, 29 Jul 2010 12:57:24 -0400 (EDT)
Date: Thu, 29 Jul 2010 12:57:24 -0400
To: Doug Nazar <nazard.michi@gmail.com>
Message-ID: <20100729165724.GQ2632@caffeine.csclub.uwaterloo.ca>
References: <4C511DF0.3080306@gmail.com>
	<20100729153641.GO2632@caffeine.csclub.uwaterloo.ca>
	<4C51A4FE.9000902@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C51A4FE.9000902@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org, Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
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
X-List-Received-Date: Thu, 29 Jul 2010 16:58:58 -0000

On Thu, Jul 29, 2010 at 11:57:50AM -0400, Doug Nazar wrote:
> I'm guessing the ',' throws everything for a loop. Grub is probably  
> interpreting it as a partition. Interesting little quirk. Have to think  
> about how to handle that. Escaping is probably too intrusive. I guess  
> substitution or abandon the idea.
>
> How common is it not to have nvalias's? Is that usual operating procedure?

As far as I can tell, on an IBM it is not normally done, although you can.

I am personally fine having to do it to get the box working, which it
now does.  Everything else currently works (well except grub-install
which is currently clueless about IBM machines, but I filled a bug with
details on that).

-- 
Len Sorensen

