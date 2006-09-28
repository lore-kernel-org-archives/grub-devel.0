Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GSwlD-00048y-Ie
	for mharc-grub-devel@gnu.org; Thu, 28 Sep 2006 10:21:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GSwlB-00047s-K1
	for grub-devel@gnu.org; Thu, 28 Sep 2006 10:21:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GSwlA-00047D-6M
	for grub-devel@gnu.org; Thu, 28 Sep 2006 10:21:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GSwlA-000479-2V
	for grub-devel@gnu.org; Thu, 28 Sep 2006 10:21:08 -0400
Received: from [194.109.24.32] (helo=smtp-vbr12.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GSwqG-0002JX-4K
	for grub-devel@gnu.org; Thu, 28 Sep 2006 10:26:24 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id k8SEL6pR052287
	for <grub-devel@gnu.org>; Thu, 28 Sep 2006 16:21:07 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1159443706.451bb4fad4e1a@imp6-g19.free.fr>
	<87zmck15gp.fsf@xs4all.nl> <1159451113.451bd1e94a4d9@imp1-g19.free.fr>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 28 Sep 2006 16:29:00 +0200
In-Reply-To: <1159451113.451bd1e94a4d9@imp1-g19.free.fr> (tgingold@free.fr's
	message of "Thu, 28 Sep 2006 15:45:13 +0200")
Message-ID: <87ac4k12vn.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Grub for ia64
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
X-List-Received-Date: Thu, 28 Sep 2006 14:21:09 -0000

tgingold@free.fr writes:

>> Can you please explain why you want this in detail?  I know there are
>> issues with EFI to determine the prefix.  My guess is that is why you
>> want to change this.
> Yes.

Please elaborate.

>>  But I am afraid this might not be a generic
>> solution so I hope we can discuss the problem first.
> I suppose you can't use mixed case filename currently for FAT fs.  This
> patch fixes that.

Well, I am afraid the same problem will show up when using HFS+, ext2
or whatever.  So that is why I would like a detailed description of
this problem (I just know there is a problem, but never received a
detailed report).

>> > [I think most 64 bits issues have already been reported recently and
>> > independently by the mail grub2 64bit system compatible]
>>
>> Cool.  I assume these patches are in CVS now?
> AFAIK not yet integrated.

Ok.  Your patch relies on that?  so would those have to go in first?

>> > * the current common code can't work on ia64 (on ia64 a function
>> > pointer is a descriptor and not the address of the first function
>> > instruction).
>>
>> Can you give some examples by using code?  Certainly we would have to
>> aim for module loading at some point in time. :)
> Yes, cf kern/dl.c:
>
> 	  if (grub_strcmp (name, "grub_mod_init") == 0)
> 	    mod->init = (void (*) (grub_dl_t)) sym->st_value;
>
> This won't work on ia64 AFAIK.

Why not?  In the internal working of filesystems there are also
function pointer being used.  Same for almost every other part of
GRUB 2.  So I am wondering what makes this different.

>> > * grub-emu doesn't have dynamic modules and could reuse this work to remove
>> > most of #ifdef/#endif GRUB_UTIL
>>
>> *Please* do not mess around too much with grub-emu.  I can perfectly
>> understand why people want all kind of things changed in grub-emu and
>> I would certainly like to have module support there (IIRC there were
>> patches sent in, some of which I still have to review, etc :-/).
>>
>> It's important to know why I wrote grub-emu.  It is mainly a debugging
>> tool.  For example you don't want to implement a filesystem or work on
>> the commandline interface without such tool.  Having module loading
>> only is just annoying so GRUB_UTIL can't and won't be removed.

From my point of view, GRUB_UTIL could be removed without adding
>modules to grub-emu.  This would be slightly cleaner.

Well, it's use can certainly be brought back or changed.  But adding a
module loader is not the way to go.  If it bothers a lot of people I
could change functions like grub_dl_ref into a macro which does the
#ifdef.

>> Actually, it is technically almost impossible to do modules loading in
>> every case on every processor.  For example take the PPC, some
>> relocations are almost impossible or very hard to implement in
>> userspace.
> Looks strange.  How does ld.so works on these systems ?

For the PPC I once wrote a module loader (userspace).  Some
relocations expect the symbols you point to from the relocated code,
to be within 4MB.  The dynamic loader on the PPC perhaps has no
problems with that because it can load code about everywhere and
perhaps those relocations are normally not used, but I can be wrong.

--
Marco



