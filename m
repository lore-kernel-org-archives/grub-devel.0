Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEkm5-0008Of-RN
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 07:20:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEkm4-0008OL-5V
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:20:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEkm2-0008O8-Pw
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:20:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEkm2-0008O5-J4
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:20:10 -0500
Received: from smtp-vbr5.xs4all.nl ([194.109.24.25])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JEkm2-0000Pn-6L
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:20:10 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr5.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0FCK8bp071442
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 13:20:09 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980801090921x7403159fjd40f89f4e272574d@mail.gmail.com>
	<ca0f59980801090956r42856cfbjdc657d1cc4521d84@mail.gmail.com>
	<47852F7C.6030407@nic.fi>
	<ca0f59980801100212w1de85abap7886d925e1998f41@mail.gmail.com>
	<ca0f59980801120051k33abcf07wc7c387dde7dfa718@mail.gmail.com>
	<ca0f59980801130049w7f3ab6f9rfe17821510424d6e@mail.gmail.com>
	<874pdhh920.fsf@xs4all.nl>
	<ca0f59980801140836m429c1db6r9026b49dfb936a51@mail.gmail.com>
	<87abn74ajo.fsf@xs4all.nl> <20080115115237.GB31275@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 15 Jan 2008 13:21:04 +0100
In-Reply-To: <20080115115237.GB31275@thorin> (Robert Millan's message of "Tue, 
	15 Jan 2008 12:52:37 +0100")
Message-ID: <87y7ar1dqn.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] jpeg image reader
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
X-List-Received-Date: Tue, 15 Jan 2008 12:20:12 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Tue, Jan 15, 2008 at 12:01:47PM +0100, Marco Gerards wrote:
>> Bean <bean123ch@gmail.com> writes:
>> 
>> > On Jan 14, 2008 2:31 AM, Marco Gerards <mgerards@xs4all.nl> wrote:
>> >> > /*
>> >> >  *  GRUB  --  GRand Unified Bootloader
>> >> >  *  Copyright (C) 2008  Free Software Foundation, Inc.
>> >>
>> >> Did you write all the code yourself?
>> >
>> > yes, but i take some code segment from Independent JPEG Group's
>> > implementation, such as idct transformation and ycrcb -> rgb
>> > conversion.
>> 
>> I do not think these algorithms can be copyrighted and are in the
>> public domain?  Can you check this?
>
> Only actual code can be copyrighted.  Algorithms can only be patented.
>
> Copyright expires into public domain, but this is only theoretical since
> they reform copyright law every 20 years to extend it.
>
> I think only patents actually expire in practice.

What I meant was, that the code Bean used is public domain already.
AFAIK that's not uncommon for reference implementations.

OTOH, color space convertion is trivial, IMO.  In these cases you
cannot claim copyright, I think?  I just do not know the official
definition of trivial and if this is true in any case?

--
Marco



