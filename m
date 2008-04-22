Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JoNRg-0000rL-Pw
	for mharc-grub-devel@gnu.org; Tue, 22 Apr 2008 14:42:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JoNRf-0000r7-Tl
	for grub-devel@gnu.org; Tue, 22 Apr 2008 14:42:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JoNRd-0000qd-UW
	for grub-devel@gnu.org; Tue, 22 Apr 2008 14:42:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JoNRd-0000qY-S9
	for grub-devel@gnu.org; Tue, 22 Apr 2008 14:42:21 -0400
Received: from mail.gmx.net ([213.165.64.20])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <Dominik.Epple@gmx.de>) id 1JoNRd-0004Zd-Az
	for grub-devel@gnu.org; Tue, 22 Apr 2008 14:42:21 -0400
Received: (qmail 23228 invoked by uid 0); 22 Apr 2008 18:42:19 -0000
Received: from 85.216.75.242 by www109.gmx.net with HTTP;
	Tue, 22 Apr 2008 20:42:18 +0200 (CEST)
Content-Type: text/plain; charset="us-ascii"
Date: Tue, 22 Apr 2008 20:42:19 +0200
From: "Dominik Epple" <Dominik.Epple@gmx.de>
Message-ID: <20080422184219.44620@gmx.net>
MIME-Version: 1.0
To: grub-devel@gnu.org
X-Authenticated: #6279403
X-Flags: 0001
X-Mailer: WWW-Mail 6100 (Global Message Exchange)
X-Priority: 3
X-Provags-ID: V01U2FsdGVkX1/QPfM9cYbQNWUUR5Av8kYb9aKQaksZV/BXQdiPdE
	ZCCxJEjhF2GIogERFEQ4doQg5FIJRdndW/DQ== 
Content-Transfer-Encoding: 7bit
X-GMX-UID: vwM3cFgkYW0tco+jPmZp/Up8amthc9v2
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: First keystroke works, more do not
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
X-List-Received-Date: Tue, 22 Apr 2008 18:42:24 -0000

Hi,

using grub-pc 1.96 from debian testing, booting with grub works fine. If one does not touch the keyboard. If I touch any key, the following things happen:

1. The keytroke has the expected result, e.g. selecting the next boot image, or going into the command editor when pressing 'e', etc.
2. The count down for automatic booting stops
3. Further keystrokes do not work
4. The combination of 2. and 3. means that the system will not boot, and I need to reset the machine.

Well... this is on a Mac Pro (early 2008) with its standard USB keyboard. Grub is invoked after rEFIt has done the first stage of booting. Grub is installed into the MBR of the linux partition. The disk is partitioned like bootcamp does it (using a GPT Partition Table, and mirroring the partion layout into the MBR partition (that should be the protective MBR partition...)), with four partitions (standard bootcamp partitioning includes three partitions).

I did read a lot of stuff about "USB keyboard not working", but none of them seem to show the behavior that a single first keystroke is working. However, the large number of search results prevent me from finding anything related to my problem.

And please apologize if this list is inappropriate for this question. I know this is not really a "grub-devel" question, more a "grub-users" question, but there is no such list as "grub-users"?

What can I do to get this working? Can I do some testing, provide you with any kind of information?

Regards,

Dominik
-- 
Ist Ihr Browser Vista-kompatibel? Jetzt die neuesten 
Browser-Versionen downloaden: http://www.gmx.net/de/go/browser


