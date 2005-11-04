Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EXtnF-00047U-Lc
	for mharc-grub-devel@gnu.org; Fri, 04 Nov 2005 00:07:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EXtnD-00047P-UJ
	for grub-devel@gnu.org; Fri, 04 Nov 2005 00:07:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EXtnC-00047D-CX
	for grub-devel@gnu.org; Fri, 04 Nov 2005 00:07:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EXtnC-00047A-64
	for grub-devel@gnu.org; Fri, 04 Nov 2005 00:07:10 -0500
Received: from [209.86.89.62] (helo=smtpauth02.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EXtnC-0007Zk-3r
	for grub-devel@gnu.org; Fri, 04 Nov 2005 00:07:10 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth02.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EXtnB-0004pu-2c
	for grub-devel@gnu.org; Fri, 04 Nov 2005 00:07:09 -0500
Mime-Version: 1.0 (Apple Message framework v623)
Content-Transfer-Encoding: 7bit
Message-Id: <fe7013124bbeaa379633085dcd7e968e@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 3 Nov 2005 23:07:03 -0600
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7967238f3836d4a8ac662168a28d4ddbac350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: PPC: bugs fixed and status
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
X-List-Received-Date: Fri, 04 Nov 2005 05:07:12 -0000

I just fixed a couple bugs: one where prefix was being misdetected if 
the boot device didn't match a devalias, and the long-standing "timeout 
doesn't work" problem. I'm very happy about that one.

I think the next major problem is the nasty console corruption on PPC. 
Once that is done I think we will have something basically usable. :)

Marco, I'm seeing some slightly scary "quirks" in the Linux HFS driver, 
and I think the HFS+ driver is a bit more reliable. So if you were 
thinking about an HFS+ driver, now might be a good time... :) I also 
need to investigate the state of FAT12 support in PowerMac OF. Rumor 
has it that it works... if so, it might be a better idea to use that 
filesystem.

-Hollis



