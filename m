Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LpU1Z-0004lI-Hq
	for mharc-grub-devel@gnu.org; Thu, 02 Apr 2009 17:00:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LpU1X-0004io-Bx
	for grub-devel@gnu.org; Thu, 02 Apr 2009 17:00:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LpU1S-0004ci-AC
	for grub-devel@gnu.org; Thu, 02 Apr 2009 17:00:30 -0400
Received: from [199.232.76.173] (port=54460 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LpU1S-0004cP-3O
	for grub-devel@gnu.org; Thu, 02 Apr 2009 17:00:26 -0400
Received: from elasmtp-mealy.atl.sa.earthlink.net ([209.86.89.69]:56169)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LpU1Q-0002Yw-Kj
	for grub-devel@gnu.org; Thu, 02 Apr 2009 17:00:24 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-mealy.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LpU1P-0000HF-Gd
	for grub-devel@gnu.org; Thu, 02 Apr 2009 17:00:23 -0400
Message-ID: <49D52767.4050603@earthlink.net>
Date: Thu, 02 Apr 2009 17:00:23 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: Grub2 Development <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd48b505424b64fab55a92e415c21e9e9d13667c3043c0873f7e350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Grub2 svn2059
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
X-List-Received-Date: Thu, 02 Apr 2009 21:00:31 -0000

Hi guys,
Help a Grub2 novice out please.  I try to keep up with most of the 
changes you guys make, but I've either missed something or there is a 
problem with the latest svn release, listed in the subject.

Upon building the package for Zenwalk, installing, then running 
grub-install, I rebooted the machine to test.  I got the "Welcome to 
Grub2" then an error!
error:  the symbol 'grub_command_list not found
Entering Rescue mode...

What happened?  Did I fail to build it correctly?  Is this an actual 
error or failing with Grub2 svn2059?  Do I need to change something in 
the grub.cfg?  I await your instructions.

TIA
Pat

-- 
        ---Zenwalk v6.0--Linux 2.6.28---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




