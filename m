Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CNLsd-0000I8-LG
	for mharc-grub-devel@gnu.org; Thu, 28 Oct 2004 21:48:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CNLsc-0000Hx-MP
	for grub-devel@gnu.org; Thu, 28 Oct 2004 21:48:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CNLsb-0000HY-Ud
	for grub-devel@gnu.org; Thu, 28 Oct 2004 21:48:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CNLsb-0000HV-Rv
	for grub-devel@gnu.org; Thu, 28 Oct 2004 21:48:37 -0400
Received: from [207.217.120.254] (helo=invasion.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CNLka-0006Pt-J2
	for grub-devel@gnu.org; Thu, 28 Oct 2004 21:40:20 -0400
Received: from [63.246.184.92] (helo=[10.0.0.2])
	by invasion.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1CNLkZ-0000JF-06
	for grub-devel@gnu.org; Thu, 28 Oct 2004 18:40:19 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87bremvf7g.fsf@marco.marco-g.com>
References: <BA753978-223D-11D9-AB55-000A95A0560C@penguinppc.org>
	<1098283465.417679c90a494@webmail.han.nl>
	<D7B7CD2C-22AB-11D9-AB55-000A95A0560C@penguinppc.org>
	<200410211253.10450.okuji@enbug.org>
	<1F8CE95E-2371-11D9-A336-000A95A0560C@penguinppc.org>
	<87bremvf7g.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <7BBC08D9-294B-11D9-AA4E-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 28 Oct 2004 20:40:15 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79fc1f0e5c15407051fe26a886791154e2350badd9bab72f9c350badd9bab72f9c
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
X-List-Received-Date: Fri, 29 Oct 2004 01:48:38 -0000

On Oct 28, 2004, at 2:02 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>>> devalias foo "/pci@FF500000/isa@6/ide@i1f0/disk@0,0"
>>> multiboot (foo,0)/boot/kernel
>>
>> I suspect it will be a point of confusion that a user can directly use
>> "hda" (a real/OF devalias) for their first disk, but if they want to
>> use their second disk they must add a devalias command to their
>> menu.lst file (or in OF itself).
>
> Why do they have to add it to the menu.lst?  You can add additional OF
> devaliases using the OF command line interface.  But there is no
> problem to make a temporary one either.

There should be no need.

> What Okuji described is exactly what I had in mind when I initially
> started working on the PPC port.  You can use devaliases in any case,
> although it would be nice if it is possible to use a full path, which
> is what your patch made possible.  But if the full path conflicts with
> the GRUB syntax, it just shouldn't be used...

I'm afraid I don't agree. GRUB should not be limited to the least 
common denominator of all the architectures it may be ported to. The 
GRUB device syntax was written solely with x86 PCs in mind; surely we 
can agree that all similar limitations have already been outgrown even 
on PCs themselves?

In fact, to extend the original PC BIOS -> "hd0" numbering scheme, we 
*could* enumerate every block device found in the Open Firmware device 
tree, and name them all "hd0" through "hd47". The user confusion that 
already exists on PCs would be multiplied greatly. That is not a good 
idea.

devaliases are fine and are convenient, but full device paths are 
important and should be equally usable (and not by going through extra 
steps to pretend that "/pci@FF500000/isa@6/ide@i1f0/disk@0,0" is really 
"hd0" just because there's a comma in there).

People who focus on PCs and Macintosh understandably might not consider 
this important, but on servers this is a very real issue.

-Hollis



