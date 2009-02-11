Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LXMaG-00025w-SN
	for mharc-grub-devel@gnu.org; Wed, 11 Feb 2009 16:25:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LXMaF-00023m-Eb
	for grub-devel@gnu.org; Wed, 11 Feb 2009 16:25:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LXMaB-0001uv-Ad
	for grub-devel@gnu.org; Wed, 11 Feb 2009 16:25:26 -0500
Received: from [199.232.76.173] (port=51515 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LXMaB-0001uZ-58
	for grub-devel@gnu.org; Wed, 11 Feb 2009 16:25:23 -0500
Received: from elasmtp-spurfowl.atl.sa.earthlink.net ([209.86.89.66]:57419)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LXMaA-0006Ed-QS
	for grub-devel@gnu.org; Wed, 11 Feb 2009 16:25:22 -0500
Received: from [24.148.247.139] (helo=[192.168.0.199])
	by elasmtp-spurfowl.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LXMa9-0005zg-Ui
	for grub-devel@gnu.org; Wed, 11 Feb 2009 16:25:22 -0500
Message-ID: <49934352.5070003@earthlink.net>
Date: Wed, 11 Feb 2009 16:29:54 -0500
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.19 (X11/20081209)
MIME-Version: 1.0
To: Grub2 Development <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd4858e22fcf5683acf11387bbd93db8c2f780a966c17e7b0748350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.139
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Install scripts?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 11 Feb 2009 21:25:27 -0000

I'm hoping maybe one of you guys have written or know of something 
written from a ncurses point of view.  A script that is interactive when 
installing a Linux distro with Grub2?  Something that queries the user 
which is the boot partition or where to install Grub2 to the MBR, etc. 
Hopefully, I'm making myself clear.

I think I may have the lead dev for Zenwalk convinced Grub2 is ready to 
replace LILO!  Here is an excerpt from his email.
quote:
Before this package can be moved to extra, and probably to ISO for
Zenwalk 6.2, here's the task list :

- add a script that does everything automatic (for the setup) , with
a choice (dialog) for the location of the boot loader (/dev/sda...).
With this script, the user only have to provide the target for the
boot loader, nothing else
- Add the Zenwalk theme (nothing has to be done by the user about
this)

Any thoughts or suggestions where someone is already using something 
like that?

Thanks!
Pat


-- 
        ---Zenwalk v6.0--Linux 2.6.28---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




