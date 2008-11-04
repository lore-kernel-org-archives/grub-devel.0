Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxO7Z-0006fd-8l
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2008 10:47:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxO7X-0006eT-2u
	for grub-devel@gnu.org; Tue, 04 Nov 2008 10:47:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxO7V-0006d2-JH
	for grub-devel@gnu.org; Tue, 04 Nov 2008 10:47:06 -0500
Received: from [199.232.76.173] (port=40935 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxO7V-0006cz-F3
	for grub-devel@gnu.org; Tue, 04 Nov 2008 10:47:05 -0500
Received: from smtp-vbr13.xs4all.nl ([194.109.24.33]:4039)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KxO7T-0002xq-RA
	for grub-devel@gnu.org; Tue, 04 Nov 2008 10:47:05 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr13.xs4all.nl (8.13.8/8.13.8) with ESMTP id mA4FjHYA038101;
	Tue, 4 Nov 2008 16:45:21 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: Robert Millan <rmh@aybabtu.com>
References: <275075.22310.qm@web31604.mail.mud.yahoo.com>
	<1225812099.3975.3.camel@fz.local> <20081104153713.GA8894@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 04 Nov 2008 16:46:27 +0100
In-Reply-To: <20081104153713.GA8894@thorin> (Robert Millan's message of "Tue, 
	4 Nov 2008 16:37:13 +0100")
Message-ID: <87k5bja3zg.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 4.6-4.9
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: USB support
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
X-List-Received-Date: Tue, 04 Nov 2008 15:47:07 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Tue, Nov 04, 2008 at 04:21:39PM +0100, Felix Zielcke wrote:
>> Am Dienstag, den 04.11.2008, 06:17 -0800 schrieb Viswesh S:
>> > Hi,
>> > 
>> > Is the USB support for grub2 completed or still in progress ?
>> > 
>> > Is it possible to know,if incomplete, till what level we have reached ?
>> 
>> Hello,
>> 
>> Only UHCI controllers are supported, OHCI not.
>
> OHCI is supported, although not as mature as UHCI (it's listed in the wiki).
>
> One of the blockers for USB support was the terminal split.  Now that I
> implemented it (see my last patch about this), I think integration can
> proceed.

Also, feedback and testing is welcomed.  I will commit the core USB
code when I found the time to review my USB code and fix the
endianesses in all code.

--
Marco




