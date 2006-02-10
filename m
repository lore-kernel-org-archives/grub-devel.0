Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F7XJr-0008Ga-5f
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2006 07:24:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F7XJo-0008Fv-M4
	for grub-devel@gnu.org; Fri, 10 Feb 2006 07:24:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F7XJl-0008Eb-Gq
	for grub-devel@gnu.org; Fri, 10 Feb 2006 07:24:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F7X8h-0006QJ-VW
	for grub-devel@gnu.org; Fri, 10 Feb 2006 07:12:40 -0500
Received: from [66.111.4.28] (helo=out4.smtp.messagingengine.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F7XCT-00020o-Bs
	for grub-devel@gnu.org; Fri, 10 Feb 2006 07:16:33 -0500
Received: from frontend1.internal (mysql-sessions.internal [10.202.2.149])
	by frontend1.messagingengine.com (Postfix) with ESMTP id 6305FD33E7C;
	Fri, 10 Feb 2006 07:12:38 -0500 (EST)
Received: from web2.messagingengine.com ([10.202.2.211])
	by frontend1.internal (MEProxy); Fri, 10 Feb 2006 07:12:38 -0500
Received: by web2.messagingengine.com (Postfix, from userid 99)
	id DCACB3045; Fri, 10 Feb 2006 07:12:34 -0500 (EST)
Message-Id: <1139573554.15059.254051191@webmail.messagingengine.com>
X-Sasl-Enc: rMrqIj3CafYWj3hGP05aI9Aaha2ElPQ2B5tk+zViibHI 1139573554
From: "Hollis Blanchard" <hollis@penguinppc.org>
To: "Finn Thain" <fthain@telegraphics.com.au>
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="ISO-8859-1"
MIME-Version: 1.0
X-Mailer: MIME::Lite 5022  (F2.73; T1.15; A1.64; B3.05; Q3.03)
References: <Pine.LNX.4.64.0602101710430.14714@loopy.telegraphics.com.au>
In-Reply-To: <Pine.LNX.4.64.0602101710430.14714@loopy.telegraphics.com.au>
Date: Fri, 10 Feb 2006 06:12:34 -0600
Cc: grub-devel@gnu.org
Subject: Re: oldworld powermac boot loader?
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
X-List-Received-Date: Fri, 10 Feb 2006 12:24:09 -0000

On Fri, 10 Feb 2006 17:18:56 +1100 (EST), "Finn Thain"
<fthain@telegraphics.com.au> said:
> 
> I just Googled up some of your work on grub 2, and wanted to ask a couple 
> of questions. You see, I ran into that bug in the biege g3 firmware that 
> prevents booting an OS not installed in the first 8 GB. So my question
> is, 
> does grub 2 work on oldworld machines? If so, can it boot OS 9, OS X and 
> Linux? Should I create a partition for a future grub 2 stage?

Hi Finn, I hope you don't mind if I CC the grub-devel mailing list (and
sorry for the mail resend issues).

GRUB2 does not currently work on Old World PowerMacs. It will require
some effort to change that; in particular we will need to write a stage1
loader of our own, similar to quik's stage1. That code needs to fit in
512 bytes, so will have to be done in assembly.

Actually, I started Old World support by just using quik's stage1.
Unfortunately that is limited to loading only 64KB of stage2, and grub2
is over 200KB the last time I looked.

This on my TODO list, but pretty low on my list. I would be more than
happy to help anybody interested in the problem.

-Hollis


