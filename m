Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqWJh-0001FV-OB
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 15:16:21 -0400
Received: from [140.186.70.92] (port=34942 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqWJe-0001FL-Tx
	for grub-devel@gnu.org; Tue, 31 Aug 2010 15:16:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OqWJd-0005so-Mp
	for grub-devel@gnu.org; Tue, 31 Aug 2010 15:16:18 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:53429)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OqWJd-0005sV-KZ
	for grub-devel@gnu.org; Tue, 31 Aug 2010 15:16:17 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 54183AC4A
	for <grub-devel@gnu.org>; Tue, 31 Aug 2010 15:16:16 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 485F4AC73; Tue, 31 Aug 2010 15:16:16 -0400 (EDT)
Date: Tue, 31 Aug 2010 15:16:16 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100831191616.GE2632@caffeine.csclub.uwaterloo.ca>
References: <COL116-W35B5396B6E6649360C79C4A38A0@phx.gbl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <COL116-W35B5396B6E6649360C79C4A38A0@phx.gbl>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: status of grub netboot in GRUB2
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
X-List-Received-Date: Tue, 31 Aug 2010 19:16:20 -0000

On Tue, Aug 31, 2010 at 03:05:43PM -0400, John Lumby wrote:
> Anyone know if any work is being done on implementing a netboot function into GRUB2 similar to what is available in GRUB1?    I.e.,   
>    .   supports current network hardware with self-contained drivers
>    .  does not require PXE hardware
>    .  does not require any other software

What is the point of having a bootloader that needs to sit on a disk on
a box, when then network boots?  With PXE and the like you don't need
any disk and means you are really net booting.

Of course I am just a user, so what do I know.  I just don't see the use.

> I see this article in this forum talking about some plans 
> http://lists.gnu.org/archive/html/grub-devel/2006-05/msg00058.html
> 
> and this one more recently
> http://lists.gnu.org/archive/html/grub-devel/2008-01/msg00640.html
> 
>  -  but they are all years ago ...
> 
> Or -  is there any kind of netboot functionality in GRUB2 or being worked on by anyone?

Pretty sure it supports PXE, which is useful.  Most modern PCs support
PXE.

-- 
Len Sorensen

