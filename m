Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ii6E2-00072a-Qv
	for mharc-grub-devel@gnu.org; Wed, 17 Oct 2007 06:34:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ii6E0-0006za-4z
	for grub-devel@gnu.org; Wed, 17 Oct 2007 06:34:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ii6Dw-0006uM-Hi
	for grub-devel@gnu.org; Wed, 17 Oct 2007 06:34:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ii6Dw-0006u9-5S
	for grub-devel@gnu.org; Wed, 17 Oct 2007 06:34:00 -0400
Received: from smtp-vbr3.xs4all.nl ([194.109.24.23])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1Ii6Dv-0007cn-Hh
	for grub-devel@gnu.org; Wed, 17 Oct 2007 06:33:59 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr3.xs4all.nl (8.13.8/8.13.8) with ESMTP id l9HAXvvb006535
	for <grub-devel@gnu.org>; Wed, 17 Oct 2007 12:33:57 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20071016210907.GA10870@thorin> <87k5pmqgyr.fsf@xs4all.nl>
	<20071017085052.GA17346@thorin> <877ilmqcpt.fsf@xs4all.nl>
	<20071017102602.GA21040@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 17 Oct 2007 12:35:03 +0200
In-Reply-To: <20071017102602.GA21040@thorin> (Robert Millan's message of "Wed, 
	17 Oct 2007 12:26:02 +0200")
Message-ID: <87y7e2owq0.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] split realmode and loader routines out of startup.S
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
X-List-Received-Date: Wed, 17 Oct 2007 10:34:05 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Wed, Oct 17, 2007 at 12:04:14PM +0200, Marco Gerards wrote:
>> >
>> > Linking required wrapping a lot of references with EXT_C() macro, so I opted
>> > for #include (note this is done for lzo1x.S already).
>> 
>> Is using EXT_C a problem?  I don't know this code too well,
>> unfortunately :(
>
> No.  Maybe linking bring in other problems, but EXT_C per se isn't a big deal.
> Though do we really want it?  It doesn't seem to be a problem for lzo1x.S.

Including is not a big problem for me.  It should just not become a
common practise.  It's easy to change so I am fine with it.

--
Marco



