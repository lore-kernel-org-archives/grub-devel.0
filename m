Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1ClIVv-0000au-CF
	for mharc-grub-devel@gnu.org; Sun, 02 Jan 2005 22:04:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1ClIVk-0000ZG-Us
	for grub-devel@gnu.org; Sun, 02 Jan 2005 22:04:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1ClIVj-0000Ym-QB
	for grub-devel@gnu.org; Sun, 02 Jan 2005 22:03:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1ClIVj-0000Y9-La
	for grub-devel@gnu.org; Sun, 02 Jan 2005 22:03:59 -0500
Received: from [209.86.89.61] (helo=smtpauth01.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ClIHU-0006Ur-G3
	for grub-devel@gnu.org; Sun, 02 Jan 2005 21:49:16 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth01.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1ClIHU-00035J-6Y
	for grub-devel@gnu.org; Sun, 02 Jan 2005 21:49:16 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87acrrqwka.fsf@marco.marco-g.com>
References: <20050102190204.GA27325@miracle> <87ekh3r17y.fsf@marco.marco-g.com>
	<F584CEB0-5D0C-11D9-96F9-000A95A0560C@penguinppc.org>
	<87acrrqwka.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <11631365-5D32-11D9-96F9-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 2 Jan 2005 20:49:20 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79375b10f56c0aa68d9dd5f30e8015f328350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: Re: Pentium II boot failure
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
X-List-Received-Date: Mon, 03 Jan 2005 03:04:01 -0000

On Jan 2, 2005, at 4:45 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> I suggested the same thing. But I'd really rather have someone who
>> understands the PC side to make such changes. I don't have the
>> equipment or the interest to rework the PC code. This patch has almost
>> no impact on the PC side; sharing the code will be more invasive.
>
> Ok. I can do that, no problem.  In that case, please don't move the
> function out of kern/main.c but just write the PPC parts.  In that
> case breaking the PC port is not a problem because I will immediately
> start fixing.  I can apply the patches short after each other so there
> will not be any problem.

I pulled a Pentium II out of the closet for testing, but unfortunately 
even stock CVS failed to boot to the GRUB prompt. I did a build, then
	./grub-mkimage -d . -o image *.mod
	dd if=image of=/dev/fd0
	reboot
That should work, right? This system just hangs with nothing on the 
screen except for the last BIOS messages, and the floppy light goes 
off. The same thing happens when I use kernel.img without adding 
modules.

At least I could compile-test... I hope to send the updated patch out 
in a few minutes.

-Hollis



