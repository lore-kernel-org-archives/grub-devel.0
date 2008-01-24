Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JI6RY-0001r0-Bf
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 13:04:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JI6RW-0001pe-L9
	for grub-devel@gnu.org; Thu, 24 Jan 2008 13:04:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JI6RU-0001pF-8e
	for grub-devel@gnu.org; Thu, 24 Jan 2008 13:04:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JI6RU-0001pC-2V
	for grub-devel@gnu.org; Thu, 24 Jan 2008 13:04:48 -0500
Received: from smtp-vbr3.xs4all.nl ([194.109.24.23])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JI6RT-0006Y5-GK
	for grub-devel@gnu.org; Thu, 24 Jan 2008 13:04:47 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr3.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0OI4kxT083331
	for <grub-devel@gnu.org>; Thu, 24 Jan 2008 19:04:46 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980801231124u3f01c4fbv9eaf53f11cf4b358@mail.gmail.com>
	<20080123201534.GA25534@thorin>
	<ca0f59980801231304q41a25f54q4db1bafa20a2ceab@mail.gmail.com>
	<20080123211506.GA27338@thorin>
	<ca0f59980801231940t114abdd9kbee2beb603c04e2b@mail.gmail.com>
	<20080124113244.GA2249@thorin>
	<ca0f59980801240349k355e08f7w214c6d7cc2bcf303@mail.gmail.com>
	<20080124142551.GA8248@thorin> <20080124165555.GA13105@thorin>
	<ca0f59980801240904j3ce8ff1aw86377fb9762cfba1@mail.gmail.com>
	<20080124172130.GA19812@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 24 Jan 2008 19:06:06 +0100
In-Reply-To: <20080124172130.GA19812@thorin> (Robert Millan's message of "Thu, 
	24 Jan 2008 18:21:30 +0100")
Message-ID: <87ir1j3xpt.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] memdisk plus lnxboot extension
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
X-List-Received-Date: Thu, 24 Jan 2008 18:04:50 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Fri, Jan 25, 2008 at 01:04:34AM +0800, Bean wrote:
>> On Jan 25, 2008 12:55 AM, Robert Millan <rmh@aybabtu.com> wrote:
>> > On Thu, Jan 24, 2008 at 03:25:51PM +0100, Robert Millan wrote:
>> > >
>> > > You want to add a feature that only works when you have the ability to load
>> > > images of an arbitrary size.  However, if we had this ability we wouldn't have
>> > > to compress core.img, or make it small in the first place.  We would then
>> > > just create core.img of an arbitrary size, and include a memdisk of an
>> > > arbitrary size in it.  But then we wouldn't need a feature to work around the
>> > > size restriction in memdisk!
>> >
>> > Just discussed it with Marco on IRC, and he said we could load core.img in high
>> > memory, like in 0x100000 right away.  This solves the size limit in memdisk
>> > which I think is the source of the problem.
>> >
>> > Of course, this collides with the OS load area, so we'd also need to add
>> > relocation in loader, as described in the "grub_dl_unload_all()" thread.  I
>> > do even have unfinished code for this, although it may take a while to get it
>> > done properly (maybe we need to add features to memory manager or so).  Does
>> > this work for you?
>> 
>> i think this is great, we don't have to worry about memdisk size, and
>> no need for the initrd hack anymore.
>
> Ok.  I'll send my patch to the list later (not as a proposal for commit, but to
> start a discussion on what is the right way to do it).

Great!  This will solve many issues at once :-)

Thanks to both of you! :-)

--
Marco



