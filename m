Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E9wI6-0006zG-TX
	for mharc-grub-devel@gnu.org; Mon, 29 Aug 2005 22:56:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E9wI4-0006yj-GO
	for grub-devel@gnu.org; Mon, 29 Aug 2005 22:56:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E9wI1-0006yF-Me
	for grub-devel@gnu.org; Mon, 29 Aug 2005 22:56:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E9wHQ-0006hQ-Qu
	for grub-devel@gnu.org; Mon, 29 Aug 2005 22:55:20 -0400
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E9vxr-0005y0-Ao
	for grub-devel@gnu.org; Mon, 29 Aug 2005 22:35:07 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1E9vvX-000191-NC
	for grub-devel@gnu.org; Mon, 29 Aug 2005 22:32:43 -0400
Mime-Version: 1.0 (Apple Message framework v622)
Content-Transfer-Encoding: 7bit
Message-Id: <0be140c7461e4d4ba744e16bcc42476b@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 29 Aug 2005 21:32:48 -0500
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79333bac6190f66052ecfdc19025d1b392350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: configs that make my Mac crash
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
X-List-Received-Date: Tue, 30 Aug 2005 02:56:00 -0000

Steps to reproduce:

1. cat > small.cfg << EOF
linux (hd,2)/vmlinuz-2.6.12-1.1447_FC4 root=/dev/VolGroup00/LogVol00
initrd (hd,2)/initrd-2.6.12-1.1447_FC4.img
EOF

2. cat > title.cfg << EOF
title linux
         linux (hd,2)/vmlinuz-2.6.12-1.1447_FC4 
root=/dev/VolGroup00/LogVol00
         initrd (hd,2)/initrd-2.6.12-1.1447_FC4.img
EOF

3. start GRUB in rescue mode (i.e. no accessible grub.cfg)
4. run 'configfile <dev>/small.cfg' and then 'boot'
	Crash OF.
5. run 'configfile <dev>/title.cfg'.
	Worse crash, overwriting my screen with OF garbage. Marco, if you can 
reproduce on Pegasos perhaps you will be able to capture the full log 
(try with 'set debug=all').

I've been messing with these for a couple hours and getting nowhere.

I've just recorded a video clip with a digital camera, and it appears 
the the crash is occuring after the config file has been completely 
loaded. I see "GNU GRUB version 1.90" redrawn on the screen, then the 
crash.

-Hollis



