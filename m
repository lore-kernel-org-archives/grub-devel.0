Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BP5Bu-0002j3-QZ
	for mharc-grub-devel@gnu.org; Sat, 15 May 2004 15:51:26 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BP5Bs-0002h2-6L
	for grub-devel@gnu.org; Sat, 15 May 2004 15:51:24 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BP5BL-0002Pp-7W
	for grub-devel@gnu.org; Sat, 15 May 2004 15:51:23 -0400
Received: from [61.1.128.45] (helo=bgl1mr1-a-fixed.sancharnet.in)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BP5BK-0002Ot-Au
	for grub-devel@gnu.org; Sat, 15 May 2004 15:50:51 -0400
Received: from conversion-daemon.bgl1mr1-a-fixed.sancharnet.in by
	bgl1mr1-a-fixed.sancharnet.in
	(iPlanet Messaging Server 5.2 HotFix 1.17 (built Jun 23 2003))
	id <0HXR00H01SNFJ8@bgl1mr1-a-fixed.sancharnet.in> for
	grub-devel@gnu.org; Sun, 16 May 2004 01:20:20 +0530 (IST)
Received: from 61.1.74.252 ([61.1.74.252]) by bgl1mr1-a-fixed.sancharnet.in
	(iPlanet Messaging Server 5.2 HotFix 1.17 (built Jun 23 2003))
	with ESMTPA id <0HXR00FX6TQE7H@bgl1mr1-a-fixed.sancharnet.in> for
	grub-devel@gnu.org; Sun, 16 May 2004 01:20:20 +0530 (IST)
Date: Sun, 16 May 2004 01:19:10 +0530
From: Shivram Khandeparker <shivramk@sancharnet.in>
Sender: shivramk@sancharnet.in
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <200405160119.11048.shivramk@sancharnet.in>
MIME-version: 1.0
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7BIT
Content-disposition: inline
User-Agent: KMail/1.5
Subject: Issues in implementing VESA support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 15 May 2004 19:51:25 -0000

hi

Here are some issues i encountered in implementing a VESA console
for grub2

1. What happened to get_vbe_controller_info and get_vbe_mode_info?
  They dont seem to be there in grub2. Which means il have to rewrite them.
  Which should be just a copy paste from grub legacy.. right?
  If i do write them then where do i put theses functions. In my own files
  or in say startup.s (like vga does) ?

2. In my pacth i was using custom a font which was compiled into grub.
   Since the new grub has a font manager i would like to use that instead.
   Could somebody please provide me more info on using this font manager,
   like the kind of font file it uses, does it use bitmap fonts . And how do
   i access the font data once the font file is loaded.

3. If i have more than one file then should i put them in a separate
   driectory? If yes where (under term ) ?


regards
Shivram
   


