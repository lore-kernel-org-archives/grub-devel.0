Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DY5T2-0000d0-UE
	for mharc-grub-devel@gnu.org; Tue, 17 May 2005 13:02:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DY5Sp-0000XM-Tj
	for grub-devel@gnu.org; Tue, 17 May 2005 13:02:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DY5NU-0006lp-6x
	for grub-devel@gnu.org; Tue, 17 May 2005 12:57:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DXras-00073r-Up
	for grub-devel@gnu.org; Mon, 16 May 2005 22:14:03 -0400
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DXrgq-0006BJ-R9
	for grub-devel@gnu.org; Mon, 16 May 2005 22:20:12 -0400
Received: from [63.246.184.80] (helo=[192.168.0.103])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DXrZ9-0007t4-Oc
	for grub-devel@gnu.org; Mon, 16 May 2005 22:12:15 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <428540C3.8090408@bxwa.com>
References: <428540C3.8090408@bxwa.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <2d091050a84f4224f910d46898aa2442@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 16 May 2005 21:11:59 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec793e49affcd558631bdbc7d1f68f0ad01c350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: Debugging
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
X-List-Received-Date: Tue, 17 May 2005 17:02:44 -0000

On May 13, 2005, at 7:05 PM, Scott Becker wrote:

> On the two servers I've installed RHEL 4 on, I've had trouble with 
> grub. It's the combination of grub and the new I2O_block driver. I 
> suspect the grub patch to support I2O is lacking.

Are you referring to a particular patch?

> I was wondering if Grub 0.95 or 2.0 has a facility to trace the 
> changes being made when grub-install is being ran. After an install or 
> an update I had to run grub-install to get it to boot again. In 
> theory, this shouldn't be neccessary. Since it was, I thought it would 
> be useful to be able to compare the areas of the disk written to 
> during grub-install with what was written there before so that I could 
> trace down the problem.

I don't see anything like that in GRUB2's grub-setup.c, but it is a 
good idea.

I also don't see anything like that in GRUB Legacy's "grub". You could 
always strace...

-Hollis



