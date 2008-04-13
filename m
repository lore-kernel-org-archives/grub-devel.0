Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JlAAI-0003no-5b
	for mharc-grub-devel@gnu.org; Sun, 13 Apr 2008 17:55:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JlAAG-0003mq-8T
	for grub-devel@gnu.org; Sun, 13 Apr 2008 17:55:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JlAAE-0003l4-KX
	for grub-devel@gnu.org; Sun, 13 Apr 2008 17:55:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JlAAE-0003ku-Eq
	for grub-devel@gnu.org; Sun, 13 Apr 2008 17:55:06 -0400
Received: from [96.56.121.228] (helo=orac.ofobscurity.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Chris.Knadle@coredump.us>)
	id 1JlAAE-0004bj-F1
	for grub-devel@gnu.org; Sun, 13 Apr 2008 17:55:06 -0400
Received: from user-160u3fb.cable.mindspring.com ([76.15.13.235]
	helo=anon7.local) by orac.ofobscurity.com with esmtp (Exim 4.63)
	(envelope-from <Chris.Knadle@coredump.us>) id 1Jl9qm-0004WL-Nz
	for grub-devel@gnu.org; Sun, 13 Apr 2008 17:35:00 -0400
From: Chris Knadle <Chris.Knadle@coredump.us>
Organization: CoreDump.us
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 13 Apr 2008 17:34:50 -0400
User-Agent: KMail/1.9.9
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200804131734.50447.Chris.Knadle@coredump.us>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
X-Greylist: delayed 1210 seconds by postgrey-1.27 at monty-python;
	Sun, 13 Apr 2008 17:55:00 EDT
Subject: grub-probe fails to find PC partition due to Apple disklabel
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
X-List-Received-Date: Sun, 13 Apr 2008 21:55:08 -0000

Greetings.

   I've run into an interesting problem on a PC running Debian Sid (Linux) 
where grub-probe fails to find partitions on the first hard disk because it 
finds an Apple disklabel, causing the 'update-grub' program to fail and thus 
not allow installing a new Linux kernel.  [The drive may at one time been in 
an Apple or in an external drive enclosure used by both Apple and PC's 
running Linux.]  The latest grub on Debian Sid now uses grub2 code for the 
grub-common package, so even though the bug report is for grub 0.97-36, it's 
using grub2 code.

      http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=475718

   As far as I can tell, (and forgive me if my terminology is slightly off), 
this boils down to the question of how to handle the situation where a disk 
has multiple disklabels / partition maps from different architectures but 
only has allocated partitions in one of the partition maps.

   Is there, or can we think of, a good way of handling this?

   -- Chris

-- 

Chris Knadle
Chris.Knadle@coredump.us


