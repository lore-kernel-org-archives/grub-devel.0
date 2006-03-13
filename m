Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FIenk-0001vY-4b
	for mharc-grub-devel@gnu.org; Sun, 12 Mar 2006 23:37:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FIeni-0001ui-Nx
	for grub-devel@gnu.org; Sun, 12 Mar 2006 23:36:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FIeng-0001t7-4D
	for grub-devel@gnu.org; Sun, 12 Mar 2006 23:36:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FIenf-0001t4-W3
	for grub-devel@gnu.org; Sun, 12 Mar 2006 23:36:56 -0500
Received: from [149.171.97.18] (helo=smtp-dist.unsw.edu.au)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FIerY-0008CX-VV
	for grub-devel@gnu.org; Sun, 12 Mar 2006 23:40:57 -0500
Received: from localhost (avspam-04.services.comms.unsw.edu.au
	[149.171.100.19])
	by smtp-dist.unsw.edu.au (8.13.1/8.13.1) with ESMTP id k2D4ak67010118
	for <grub-devel@gnu.org>; Mon, 13 Mar 2006 15:36:46 +1100 (EST)
Received: from smtp.unsw.edu.au ([127.0.0.1])
	by localhost (swoop [127.0.0.1]) (amavisd-new, port 10025) with ESMTP
	id 16766-62 for <grub-devel@gnu.org>;
	Mon, 13 Mar 2006 15:36:46 +1100 (EST)
Received: from [149.171.234.243] ([149.171.234.243])
	by smtp.unsw.edu.au (8.13.1/8.13.1) with ESMTP id k2D4ajEu010572
	for <grub-devel@gnu.org>; Mon, 13 Mar 2006 15:36:45 +1100 (EST)
Message-ID: <4414F79D.9030204@student.unsw.edu.au>
Date: Mon, 13 Mar 2006 15:39:57 +1100
From: John Pye <john.pye@student.unsw.edu.au>
User-Agent: Thunderbird 1.5 (Windows/20051201)
MIME-Version: 1.0
To: grub-devel@gnu.org
X-Enigmail-Version: 0.94.0.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Booting off USB, error 16 at stage 1.5?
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
X-List-Received-Date: Mon, 13 Mar 2006 04:36:59 -0000

Hi all,

I've just joined this mailing list, I note that it's a 'devel' list and
not a 'users' list so please let me know if I should be posting elsewhere.

I have a problem with installing Ubuntu 5.10 on a USB hard drive. I
followed the instructions at
http://ubuntuforums.org/showthread.php?t=80811

but have now reached the point where those guys perhaps don't know how
to help me. After following those instructions, I had a fully
operational installation of Ubuntu that worked on some newer computers
but not older ones. On older computers (~3yo) -- USB-boot capable,
according to their BIOS -- I plug in the USB drive and the USB drive
starts up but GRUB gives an "Error 16" at "stage 1.5" error. The exact
same steps with the same USB HDD on a newer computer results in
perfectly successful booting of the OS.

Can you suggest where I look in order to track this error down further?
If the error is at stage 1.5, does that mean that I maybe just don't
have the right kernel modules loaded, or does this mean that GRUB isn't
even getting as far as trying to load those?

Would appreciate your advice,

Cheers
JP

-- 
John Pye
School of Mechanical and Manufacturing Engineering
The University of New South Wales
Sydney  NSW 2052  Australia
t +61 2 9385 5127
f +61 2 9663 1222
mailto:john.pye_AT_student_DOT_unsw.edu.au
http://pye.dyndns.org/



