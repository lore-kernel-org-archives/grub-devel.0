Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CEAZp-0003f7-5H
	for mharc-grub-devel@gnu.org; Sun, 03 Oct 2004 13:55:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CEAZo-0003f2-4l
	for grub-devel@gnu.org; Sun, 03 Oct 2004 13:55:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CEAZn-0003eq-NZ
	for grub-devel@gnu.org; Sun, 03 Oct 2004 13:55:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CEAZn-0003en-Lh
	for grub-devel@gnu.org; Sun, 03 Oct 2004 13:55:15 -0400
Received: from [207.217.120.149] (helo=asmtp-a063f33.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CEATA-00079H-C0
	for grub-devel@gnu.org; Sun, 03 Oct 2004 13:48:24 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by asmtp-a063f33.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1CEAT9-0001Yx-G3
	for grub-devel@gnu.org; Sun, 03 Oct 2004 10:48:23 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87oejkf974.fsf@marco.marco-g.com>
References: <Pine.LNX.4.44.0410012051570.11723-100000@localhost.localdomain>
	<87oejkf974.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <68697116-1564-11D9-8D2A-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 3 Oct 2004 12:48:17 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec794be421109b3b4afc5fdb549e63ab6a6d350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [ppc patch] support SCSI disks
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
X-List-Received-Date: Sun, 03 Oct 2004 17:55:16 -0000

On Oct 3, 2004, at 4:21 AM, Marco Gerards wrote:
>
> Isn't it possible to make this a bit more generic?  So not iterating
> over only scsi but also over `ide' when it is available, for example?
> That way it is more likely the code will work on other machines as
> well.

A given SCSI device could be either a byte-oriented tape or a 
block-oriented disk. However, I do not believe that the ATA protocol 
allows you to read a single byte, so ATA tape drives must implement 
blocking in the hardware. In other words, it is not possible to have 
both block- and byte-oriented device nodes representing an ATA device. 
That is probably why I have never seen an IDE/ATA "tape" node in a 
device tree.

If a system does turn up later in which some additional searching is 
needed, the problem can be resolved then. For now, my preference is not 
to write and maintain code that isn't needed, as unneeded code can only 
cause bugs.

-Hollis



