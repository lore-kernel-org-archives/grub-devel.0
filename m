Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EKoHe-0005OJ-1A
	for mharc-grub-devel@gnu.org; Wed, 28 Sep 2005 22:36:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EKoG0-00050Y-K9
	for grub-devel@gnu.org; Wed, 28 Sep 2005 22:34:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EKoFj-0004u6-AC
	for grub-devel@gnu.org; Wed, 28 Sep 2005 22:34:34 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EKoFi-0004jV-NS
	for grub-devel@gnu.org; Wed, 28 Sep 2005 22:34:30 -0400
Received: from [209.86.89.61] (helo=smtpauth01.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EKnzt-0002WN-9T
	for grub-devel@gnu.org; Wed, 28 Sep 2005 22:18:09 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth01.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EKnzs-00068S-5c
	for grub-devel@gnu.org; Wed, 28 Sep 2005 22:18:08 -0400
Mime-Version: 1.0 (Apple Message framework v623)
Content-Transfer-Encoding: 7bit
Message-Id: <aad0a544d864122a77a0effe2e2dd610@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 28 Sep 2005 21:18:06 -0500
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79733c7d1c8c8bb0c5904978f769862bcd350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: [bug] curses required for grub-emu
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
X-List-Received-Date: Thu, 29 Sep 2005 02:36:28 -0000

If the system has neither curses nor ncurses, the build scripts attempt 
to build grub-emu anyways and fail. If the library and headers are 
missing, I think either configure should fail or grub-emu should not be 
built. Would anybody like to mess with the autoconf?

-Hollis



