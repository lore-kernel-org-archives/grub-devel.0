Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ea1sh-0007qG-FW
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2005 21:09:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ea1se-0007nr-Cx
	for grub-devel@gnu.org; Wed, 09 Nov 2005 21:09:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ea1sd-0007mg-9r
	for grub-devel@gnu.org; Wed, 09 Nov 2005 21:09:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ea1sc-0007mF-WF
	for grub-devel@gnu.org; Wed, 09 Nov 2005 21:09:35 -0500
Received: from [209.86.89.70] (helo=smtpauth10.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Ea1sc-0000o5-Qg
	for grub-devel@gnu.org; Wed, 09 Nov 2005 21:09:34 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth10.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1Ea1sc-0006w5-8N
	for grub-devel@gnu.org; Wed, 09 Nov 2005 21:09:34 -0500
Mime-Version: 1.0 (Apple Message framework v623)
Content-Transfer-Encoding: 7bit
Message-Id: <2c3098fb00de9dcc4b26e18fc765fea6@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 9 Nov 2005 20:09:32 -0600
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79a51a4851e020aac4e012465521a0317b350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: clearing the screen with Open Firmware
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
X-List-Received-Date: Thu, 10 Nov 2005 02:09:36 -0000

I realized that grub_ofconsole_cls() wasn't working at all on my G3 
with video console. With a little bit of experimentation on that and 
serial console on the briQ, I've determined that using *both* the ANSI 
escape sequence and a literal ^L seems to work. Please let me know if 
you see odd video artifacts after this (that includes Sparc, since 
Sparc shares this driver).

I've also cleared the screen after resuming GRUB from the "suspend" 
command, since GRUB has no idea what OF might have output, and so no 
idea what the current curson position should be.

-Hollis



