Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLKRE-0008KP-Fy
	for mharc-grub-devel@gnu.org; Sat, 02 Feb 2008 10:37:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLKRC-0008KB-3a
	for grub-devel@gnu.org; Sat, 02 Feb 2008 10:37:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLKR8-0008JV-Iv
	for grub-devel@gnu.org; Sat, 02 Feb 2008 10:37:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLKR8-0008JS-GC
	for grub-devel@gnu.org; Sat, 02 Feb 2008 10:37:46 -0500
Received: from smtp-vbr10.xs4all.nl ([194.109.24.30])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JLKR8-0007Zm-3t
	for grub-devel@gnu.org; Sat, 02 Feb 2008 10:37:46 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr10.xs4all.nl (8.13.8/8.13.8) with ESMTP id m12Fbh3V017878
	for <grub-devel@gnu.org>; Sat, 2 Feb 2008 16:37:44 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87prvmm4i2.fsf@xs4all.nl> <87y7a7i4bx.fsf@xs4all.nl>
	<20080130184423.GB32727@thorin> <87prvjhy9p.fsf@xs4all.nl>
	<20080130220155.GA6731@thorin> <87lk67hsaa.fsf@xs4all.nl>
	<20080130222506.GA7679@thorin> <87d4riidid.fsf@xs4all.nl>
	<20080131110553.GB12043@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 02 Feb 2008 16:39:27 +0100
In-Reply-To: <20080131110553.GB12043@thorin> (Robert Millan's message of "Thu, 
	31 Jan 2008 12:05:53 +0100")
Message-ID: <87zlujcqq8.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: PCI support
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
X-List-Received-Date: Sat, 02 Feb 2008 15:37:50 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Thu, Jan 31, 2008 at 09:51:38AM +0100, Marco Gerards wrote:
>> >
>> > grub_uint32_t
>> > grub_inl (grub_uint32_t *addr)
>> > {
>> >   return *addr;
>> > }
>> 
>> Nothing, except the missing volatile I guess.  This just isn't an IO
>> port.  So you can't use IO port 0x60 to access the keyboard or so.
>> But sure, we need an abstraction.
>
> AT keyboard is too arch-specific, but ATA and PCI aren't.  Anyway, I suppose
> it's no big deal as we can always move the code later.

Right.  Committed.

--
Marco



