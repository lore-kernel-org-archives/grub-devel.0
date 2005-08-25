Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E8OIi-0004Rj-U5
	for mharc-grub-devel@gnu.org; Thu, 25 Aug 2005 16:26:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E8OIe-0004PR-UD
	for grub-devel@gnu.org; Thu, 25 Aug 2005 16:26:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E8OIc-0004O2-DR
	for grub-devel@gnu.org; Thu, 25 Aug 2005 16:26:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E8OIb-0004DQ-BJ
	for grub-devel@gnu.org; Thu, 25 Aug 2005 16:26:09 -0400
Received: from [209.225.28.173] (helo=mxsf41.cluster1.charter.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E8OBQ-0007mB-LQ
	for grub-devel@gnu.org; Thu, 25 Aug 2005 16:18:44 -0400
Received: from mxip18a.cluster1.charter.net (mxip18a.cluster1.charter.net
	[209.225.28.148])
	by mxsf41.cluster1.charter.net (8.12.11/8.12.11) with ESMTP id
	j7PKHKYm013797
	for <grub-devel@gnu.org>; Thu, 25 Aug 2005 16:17:20 -0400
Received: from 24-180-186-195.dhcp.mdsn.wi.charter.com (HELO [192.168.2.103])
	(24.180.186.195)
	by mxip18a.cluster1.charter.net with ESMTP; 25 Aug 2005 16:17:20 -0400
X-IronPort-AV: i="3.96,141,1122868800"; 
	d="scan'208"; a="1487457939:sNHT15516834"
Mime-Version: 1.0 (Apple Message framework v734)
Content-Transfer-Encoding: 7bit
Message-Id: <C0AF5979-96CD-4B46-B88E-5B78EB9D9839@charter.net>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
To: grub-devel@gnu.org
From: Cheryl Homiak <chomiak@charter.net>
Date: Thu, 25 Aug 2005 15:17:16 -0500
X-Mailer: Apple Mail (2.734)
Subject: Creating serial output without losing keyboard control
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
X-List-Received-Date: Thu, 25 Aug 2005 20:26:14 -0000

I'm not sure whether or not this list is the appropriate place for  
broaching this subject or not, but it was the most logical choice I  
could find.

I am blind and using grub in debian; I also have used grub in fedora  
and gentoo. I have predominantly used grub legacy but am starting to  
attempt to use grub2. My only problems with grub are that I can not  
tell for sure when grub has loaded when booting and I can not read  
the menu. I use speech and braille devices connected to serial ports,  
but their screen-reading programs do not start until after grub has  
booted the kernel.

When I used lilo, I could use the serial command in the configuration  
to allow me to at least see when the boot occurred and to add ctrl-G  
to a message file so I also got an auditory beep. I can do this in  
grub with the pause command, but if I do that I can never allow the  
computer to boot unattended say, after a power failure, because it  
will wait for a keypress before continuing. It just occurs to me as I  
write this that maybe there is a way to use a timeout variable to  
avoid this problem, but I haven't checked that.

Also, I can hear some of the menu if I use the "serial" and  
"terminal" commands. However, there does not appear to be a way to  
use the "serial" command to see the output through a serial device  
without also invoking the "terminal" command. This means that  
although I can now hear the output I have no way to make selections  
because I can not make responses via the keyboard. I also tried using  
"terminal serial console" but with a zero timeout this simply takes  
output and input both to the serial port and without a zero timeout  
it waits for a keypress; if I press a key on my keyboard control of  
course returns to the console but I also am back to not being able to  
read the output via the serial port.

Is there any possibility of providing an option to separate the  
output from the input. I need to be able to receive the output via my  
braille or speech equipment through the serial port but maintain  
input control at the keyboard so I can respond to that output. Of  
course to some extent I can estimate when loading of grub takes place  
and to some extent I can just memorize my kernel choices and arrow  
down with no feedback, but there are times when these really aren't  
the best practices to have to follow.

Since it's my understanding that grub legacy is not being actively  
developed, it made more sense to me to request this feature in grub2.


Thank you for any suggestions or any development that might be able  
to address this issue.

-- 
Cheryl
"Where your treasure is,
there will your heart be also".




