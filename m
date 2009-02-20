Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Laaze-00031l-Lg
	for mharc-grub-devel@gnu.org; Fri, 20 Feb 2009 14:25:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Laazc-00031g-Hz
	for grub-devel@gnu.org; Fri, 20 Feb 2009 14:25:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Laaza-00031U-Cz
	for grub-devel@gnu.org; Fri, 20 Feb 2009 14:24:59 -0500
Received: from [199.232.76.173] (port=37110 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Laaza-00031R-9e
	for grub-devel@gnu.org; Fri, 20 Feb 2009 14:24:58 -0500
Received: from elasmtp-masked.atl.sa.earthlink.net ([209.86.89.68]:44371)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LaazZ-0004zP-W6
	for grub-devel@gnu.org; Fri, 20 Feb 2009 14:24:58 -0500
Received: from [24.148.247.139] (helo=[192.168.0.199])
	by elasmtp-masked.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LaazZ-0001T1-1i
	for grub-devel@gnu.org; Fri, 20 Feb 2009 14:24:57 -0500
Message-ID: <499F04F2.7040302@earthlink.net>
Date: Fri, 20 Feb 2009 14:30:58 -0500
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.19 (X11/20081209)
MIME-Version: 1.0
To: Grub2 Development <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd48af607fb6fc3bd539d354243d7ab111ab93caf27dac41a8fd350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.139
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Writing to superblock?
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
X-List-Received-Date: Fri, 20 Feb 2009 19:25:00 -0000

Quickly getting the devs of Zenwalk convinced to move over to Grub2 it 
seems.  They are now busy working on a script that will help the user 
set up Grub2 when installing Zenwalk!  Let me just say I'm very pleased 
with their enthusiasm over converting from Lilo to Grub2.

Anyway, the writer of the script ask me a question I have not been able 
to find anything about, so I thought I would come straight to you guys! 
  I already know that Grub2 will work with XFS and will write to the 
MBR, but he is asking about Superblocks also when using XFS.  Will it? 
Any special instructions needed to do that?  I hope I am asking the 
right question.  Just let me know if you need more clarification.

TIA,
Pat


-- 
        ---Zenwalk v6.0--Linux 2.6.28---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




