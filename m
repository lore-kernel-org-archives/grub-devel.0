Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeWuK-0006lj-VS
	for mharc-grub-devel@gnu.org; Thu, 29 Jul 2010 13:28:37 -0400
Received: from [140.186.70.92] (port=38852 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeWuI-0006k3-95
	for grub-devel@gnu.org; Thu, 29 Jul 2010 13:28:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <davem@davemloft.net>) id 1OeWuC-0004Ce-OB
	for grub-devel@gnu.org; Thu, 29 Jul 2010 13:28:34 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:41970 helo=sunset.davemloft.net)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <davem@davemloft.net>) id 1OeWuC-0004CU-Io
	for grub-devel@gnu.org; Thu, 29 Jul 2010 13:28:28 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 2B8A724C08E;
	Thu, 29 Jul 2010 10:28:46 -0700 (PDT)
Date: Thu, 29 Jul 2010 10:28:45 -0700 (PDT)
Message-Id: <20100729.102845.226775320.davem@davemloft.net>
To: lsorense@csclub.uwaterloo.ca
From: David Miller <davem@davemloft.net>
In-Reply-To: <20100729165908.GR2632@caffeine.csclub.uwaterloo.ca>
References: <4C51A4FE.9000902@gmail.com>
	<20100729.095218.193708627.davem@davemloft.net>
	<20100729165908.GR2632@caffeine.csclub.uwaterloo.ca>
X-Mailer: Mew version 6.3 on Emacs 23.1 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org, nazard.michi@gmail.com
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
X-List-Received-Date: Thu, 29 Jul 2010 17:28:35 -0000

From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Date: Thu, 29 Jul 2010 12:59:08 -0400

> On Thu, Jul 29, 2010 at 09:52:18AM -0700, David Miller wrote:
>> From: Doug Nazar <nazard.michi@gmail.com>
>> Date: Thu, 29 Jul 2010 11:57:50 -0400
>> 
>> > How common is it not to have nvalias's? Is that usual operating
>> > procedure?
>> 
>> FWIW, I've never seen this on a sparc64 system, ever.
> 
> So the sparc does not have devaliases by default and people don't
> normally use them, or the sparc (like the powermac) automatically
> creates useful devalises?

Sparc64 always has useful aliases.

