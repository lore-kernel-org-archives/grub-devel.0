Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CKeSl-0002SO-IL
	for mharc-grub-devel@gnu.org; Thu, 21 Oct 2004 11:02:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CKeSj-0002S3-Mx
	for grub-devel@gnu.org; Thu, 21 Oct 2004 11:02:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CKeSj-0002Rr-9e
	for grub-devel@gnu.org; Thu, 21 Oct 2004 11:02:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CKeSj-0002Rn-74
	for grub-devel@gnu.org; Thu, 21 Oct 2004 11:02:45 -0400
Received: from [207.217.120.149] (helo=asmtp-a063f33.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CKeL3-0005F2-Q9
	for grub-devel@gnu.org; Thu, 21 Oct 2004 10:54:50 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by asmtp-a063f33.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1CKeKs-000655-3L
	for grub-devel@gnu.org; Thu, 21 Oct 2004 07:54:38 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <200410211253.10450.okuji@enbug.org>
References: <BA753978-223D-11D9-AB55-000A95A0560C@penguinppc.org>
	<1098283465.417679c90a494@webmail.han.nl>
	<D7B7CD2C-22AB-11D9-AB55-000A95A0560C@penguinppc.org>
	<200410211253.10450.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <1F8CE95E-2371-11D9-A336-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 21 Oct 2004 09:54:35 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79b96ba365883c56a7ff8cb1b7252a7afc350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: device syntax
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
X-List-Received-Date: Thu, 21 Oct 2004 15:02:45 -0000

On Oct 21, 2004, at 5:53 AM, Yoshinori K. Okuji wrote:
>
> IMO, we should not assume that the user knows technical details. If we
> write an installer for Open Firmware-based machines, the user may not
> know anything about Open Firmware.

Fair point.

> I think the important goal for GRUB is to provide an easy way for
> ordinary users and a complicated but still useful features for experts.
> So I propose always using simple aliases for drives. If you want to use
> a device name provided by your firmware explicitly, you could use this
> kind of syntax:
>
> devalias foo "/pci@FF500000/isa@6/ide@i1f0/disk@0,0"
> multiboot (foo,0)/boot/kernel

I suspect it will be a point of confusion that a user can directly use 
"hda" (a real/OF devalias) for their first disk, but if they want to 
use their second disk they must add a devalias command to their 
menu.lst file (or in OF itself).

Also, when booting without a menu.lst, now we need to enter two 
commands. Not difficult, just a little more awkward than it could be.

But on the whole this solution sounds pretty reasonable to me.

-Hollis



