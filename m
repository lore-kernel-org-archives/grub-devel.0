Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OdRa7-00070p-Jh
	for mharc-grub-devel@gnu.org; Mon, 26 Jul 2010 13:35:15 -0400
Received: from [140.186.70.92] (port=50416 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OdRa1-0006sF-1H
	for grub-devel@gnu.org; Mon, 26 Jul 2010 13:35:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OdRLv-0005kL-FK
	for grub-devel@gnu.org; Mon, 26 Jul 2010 13:20:36 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:55534)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OdRLv-0005k7-D5
	for grub-devel@gnu.org; Mon, 26 Jul 2010 13:20:35 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 5E1A625AC;
	Mon, 26 Jul 2010 13:20:34 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 50390B3F2; Mon, 26 Jul 2010 13:20:34 -0400 (EDT)
Date: Mon, 26 Jul 2010 13:20:34 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100726172034.GV2632@caffeine.csclub.uwaterloo.ca>
References: <4C4ABECA.2030008@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C4ABECA.2030008@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Peter Henn <peter.henn@web.de>, Felix Zielcke <fzielcke@z-51.de>,
	Colin Watson <cjwatson@ubuntu.com>
Subject: Re: Couple more fixes for Linux raid metadata 1.x support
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
X-List-Received-Date: Mon, 26 Jul 2010 17:35:10 -0000

On Sat, Jul 24, 2010 at 06:22:02AM -0400, Doug Nazar wrote:
>  While doing some in-depth testing came across a few more issues. The  
> second one really threw me for a loop. The LVM wouldn't come up because  
> it couldn't find some of the raid arrays but when I hexdumped the raid  
> arrays it showed the correct uuid. Applies on top of previous patch.
>
> - Ignore spare and faulty drives
> - Set a dynamic array->number. It's used for the disk->id and is important
>   for the cache subsystem that it be unique.

I just tried this patch with a fresh checkout.  I still can't get grub
to read my 1.x raids (That I just created using the debian installer
daily build).

If I use 0.9 raid, it seems to work fine.

I keep getting errors like:

Welcome to GRUB!                                                                                                                                                                                                                                                               
                                                                                                                                                                                                                                                                               
error: read error on block: 18446744073709551360.                                                                                                                                                                                                                              
error: no such disk.                                                                                                                                                                                                                                                           
Entering rescue mode...                                                                                                                                                                                                                                                        
grub rescue>

Now this is on a powerpc64 system, so it is big endian.  That number by
the way is FFFFFFFFFFFFFF00.

I wonder if some part of the 1.x raid handling code has an endianess bug.

Got any guesses I can try before I just go convert back to 0.9 raids?
I really hate giving up on things that ought to work and loose the
debugging opportunity.

-- 
Len Sorensen

